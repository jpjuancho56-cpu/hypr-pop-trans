#!/usr/bin/env bash
# Colores para la interfaz en la terminal
HYPR_TRANS_BLUE="\e[1;34m"
HYPR_TRANS_GREEN="\e[1;32m"
HYPR_TRANS_GRAY="\e[2m"
ENDCOLOR="\e[0m"
export LONG_TRANSLATION_THRESHOLD=50
export DETAILED_TRANSLATION_THRESHOLD=4
export EXPRESSIONS_API_URL="http://localhost:3000/api/expressions"
export WORDS_API_URL="http://localhost:3000/api/words"
STATE_FILE="/tmp/hypr_trans_state.txt"
export AUDIO_CACHE="/tmp/hypr_trans_voice.mp3"

# --- LÓGICA DE AUDIO (--play) ---
if [[ "$1" == "--play" ]]; then
    if [[ -f "$STATE_FILE" ]]; then
        read -r language text < "$STATE_FILE"
        if [[ -n "$text" ]]; then
            current_hash=$(echo -n "$language:$text" | md5sum | cut -d' ' -f1)
            cached_hash=""
            [[ -f "${AUDIO_CACHE}.hash" ]] && cached_hash=$(cat "$AUDIO_CACHE.hash")
            if [[ "$current_hash" == "$cached_hash" && -f "$AUDIO_CACHE" ]]; then
                mpv --no-video "$AUDIO_CACHE" > /dev/null 2>&1
            else
                if [[ "$language" == "en" ]]; then
                    trans -brief -speak -player "mpv" -download-audio-as "$AUDIO_CACHE" "$text" > /dev/null 2>&1
                else
                    trans -brief -play -player "mpv" -download-audio-as "$AUDIO_CACHE" "$text" > /dev/null 2>&1
                fi
                echo "$current_hash" > "${AUDIO_CACHE}.hash"
            fi
        fi
    fi
    exit 0
fi

# --- FUNCIONES DE PROCESAMIENTO ---
hypr_trans_handle_clipboard() {
    local current_text="$1"
    local detected_language
    local word_count
    local normalized_text

    if [[ -z "${current_text// }" ]]; then
        return
    fi

    clear
    normalized_text=$(printf '%s' "$current_text" | tr '_' ' ')
    word_count=$(printf '%s' "$current_text" | tr '_-' '  ' | wc -w)
    
    echo -e "cantidad de palabras: ${word_count}"
    detected_language=$(trans -no-ansi -identify "$current_text" | awk '/^Code/ {print tolower($2)}' | cut -d'-' -f1)

    echo -e "${HYPR_TRANS_BLUE}✨ hypr-translate (Modo Persistente) ✨${ENDCOLOR}"
    echo -e "${HYPR_TRANS_GRAY}Traducción actualizada con atajo de teclado${ENDCOLOR}"
    echo -e "${HYPR_TRANS_GRAY}--------------------------------------------------${ENDCOLOR}"
    echo ""

    if ((word_count < LONG_TRANSLATION_THRESHOLD)); then
        echo -e "${HYPR_TRANS_BLUE}📝 Original:${ENDCOLOR}"
        echo -e "$current_text"
    fi

    translation=$(translate_text "$normalized_text" "$detected_language" "$word_count")
    echo "$detected_language $normalized_text" > "$STATE_FILE"

    echo -e "${HYPR_TRANS_GREEN}🌐 Traducción (Español):${ENDCOLOR}"
    echo "$translation"
    echo ""

    if ((word_count > DETAILED_TRANSLATION_THRESHOLD)); then
        send_event "$current_text" "$word_count" "$translation"
    else
        clean_translation=$(echo "$translation" | sed 's/\x1b\[[0-9;]*m//g' | sed 's/\x1b\[[0-9;]*24m//g' | head -n 1)
        send_event_word "$current_text" "$clean_translation"
    fi
}

send_event() {
    local text="$1" word_count="$2" translation="$3"
    local json
    json=$(jq -n \
        --arg original_text "$text" \
        --arg translation "$translation" \
        --argjson word_count "$word_count" \
        '{ original_text: $original_text, translation: $translation, word_count: $word_count }')
    
    curl --silent --show-error --fail -X POST "$EXPRESSIONS_API_URL" -H "Content-Type: application/json" -d "$json"
}

send_event_word() {
    local text="$1" translation="$2"
    local json
    json=$(jq -n \
        --arg word "$text" \
        --arg translation "$translation" \
        '{ word: $word, translation: $translation }')
    
    curl --silent --show-error --fail -X POST "$WORDS_API_URL" -H "Content-Type: application/json" -d "$json"
}

translate_text() {
    local text="$1" language="$2" word_count="$3"
    local source_target
    local trans_args=()

    if [[ "$language" == "en" ]]; then
        source_target="en:es"
    else
        source_target="es:en"
    fi

    if ((word_count > DETAILED_TRANSLATION_THRESHOLD)); then
        trans_args+=("-brief")
    else
        trans_args+=("-show-languages" "n" "-show-original" "n")
    fi

    trans "${trans_args[@]}" "$source_target" "$text"
}

# --- BUCLE DE ESCUCHA PERSISTENTE ---
rm -f "$STATE_FILE"
rm -f /tmp/hypr_trans_input.txt
rm -f /tmp/hypr_trans_trigger

clear
echo -e "${HYPR_TRANS_BLUE}✨ hypr-translate (Modo Persistente) ✨${ENDCOLOR}"
echo -e "${HYPR_TRANS_GRAY}Esperando selección...${ENDCOLOR}"
echo -e "${HYPR_TRANS_GRAY}Presiona tu atajo de envío para traducir.${ENDCOLOR}"
echo -e "${HYPR_TRANS_GRAY}--------------------------------------------------${ENDCOLOR}"

while true; do
    if [[ -f /tmp/hypr_trans_trigger ]]; then
        # 1. Eliminar el trigger inmediatamente para evitar lecturas dobles
        rm -f /tmp/hypr_trans_trigger
        
        # 2. Leer el texto
        selected_text=""
        if [[ -f /tmp/hypr_trans_input.txt ]]; then
            selected_text=$(cat /tmp/hypr_trans_input.txt)
            rm -f /tmp/hypr_trans_input.txt
        fi
        
        # 3. Procesar
        if [[ -n "${selected_text// }" ]]; then
            hypr_trans_handle_clipboard "$selected_text"
        else
            clear
            echo -e "${HYPR_TRANS_BLUE}✨ hypr-translate ✨${ENDCOLOR}"
            echo -e "${HYPR_TRANS_GRAY}No hay texto seleccionado.${ENDCOLOR}"
            echo -e "${HYPR_TRANS_GRAY}--------------------------------------------------${ENDCOLOR}"
        fi
    fi
    sleep 0.5 # Pausa mínima para no consumir CPU
done