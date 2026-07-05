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

if [[ "$1" == "--play" ]]; then
    if [[ -f "$STATE_FILE" ]]; then
        read -r language text < "$STATE_FILE"
        if [[ -n "$text" ]]; then
            #Generate a hash
            current_hash=$(echo -n "$language:$text" | md5sum | cut -d' ' -f1)
            # Read the last hash
            cached_hash=""
            [[ -f "${AUDIO_CACHE}.hash" ]] && cached_hash=$(cat "$AUDIO_CACHE.hash")
            
            # Check if the text is the same and if exist the audio
            if [[ "$current_hash" == "$cached_hash" && -f "$AUDIO_CACHE" ]]; then
                mpv --no-video "$AUDIO_CACHE" > /dev/null 2>&1
            else
                if [[ "$language" == "en" ]]; then
                    trans -brief -speak -player "mpv" -download-audio-as "$AUDIO_CACHE" "$text" > /dev/null 2>&1
                else 
                    trans -brief -play -player "mpv" -download-audio-as "$AUDIO_CACHE" "$text" > /dev/null 2>&1
                fi
                # Save the hash
                echo "$current_hash" > "${AUDIO_CACHE}.hash"
            fi
        fi
    fi
    exit 0
fi

# Función interna que procesa y dibuja la traducción
hypr_trans_handle_clipboard() {
    local current_text="$1"
    local detected_language
    local word_count
    local normalized_text

    # Evitar procesar si el texto está vacío o son solo espacios
    if [[ -z "${current_text// }" ]]; then
        return
    fi

    # Limpiar la ventana para el nuevo contenido
    clear

    normalized_text=$(
        printf '%s' "$current_text" |
        tr '_' ' '
    )
    
    word_count=$(
        printf '%s' "$current_text" |
        tr '_-' '  ' |
        wc -w
    )
    echo -e "cantidad de palabras: ${word_count}"
    
    detected_language=$(
        trans -no-ansi -identify "$current_text" |
        awk '/^Code/ {print tolower($2)}' |
        cut -d'-' -f1
    )

    # Cabecera estética
    echo -e "${HYPR_TRANS_BLUE}✨ hypr-translate (Modo Reactivo) ✨${ENDCOLOR}"
    echo -e "${HYPR_TRANS_GRAY}Selecciona cualquier texto para traducir en tiempo real...${ENDCOLOR}"
    echo -e "${HYPR_TRANS_GRAY}--------------------------------------------------${ENDCOLOR}\n"

    # Si el texto es largo no mostramos el texto original solo la traducción
    if ((word_count < LONG_TRANSLATION_THRESHOLD)); then
        # Mostrar Texto Original
        echo -e "${HYPR_TRANS_BLUE}📝 Original:${ENDCOLOR}"
        echo -e "$current_text"
    fi

    translation=$(translate_text "$normalized_text" "$detected_language" "$word_count")
    echo "$detected_language $normalized_text" > "$STATE_FILE"

    # Mostrar Traducción
    echo -e "${HYPR_TRANS_GREEN}🌐 Traducción (Español):${ENDCOLOR}"       
    echo "$translation"
    echo ""
    
    # echo "-------- Debug -------"
    # echo "texto: ${translation}"
    # echo "${trans_args[@]}"
    # echo "limite palabras ${DETAILED_TRANSLATION_THRESHOLD}"
    if ((word_count > DETAILED_TRANSLATION_THRESHOLD)); then 
        send_event "$current_text" "$word_count"  "$translation"
    else 
        clean_translation=$(echo "$translation" | sed 's/\x1b\[[0-9;]*m//g' | sed 's/\x1b\[[0-9;]*24m//g' | head -n 1)
        send_event_word "$current_text" "$clean_translation"
    fi
}

send_event() {
    text="$1"
    word_count="$2"
    translation="$3"
    
    local json

    json=$(
        jq -n \
            --arg original_text "$text" \
            --arg translation "$translation" \
            --argjson       "$word_count" \
        '{
            original_text: $original_text,
            translation: $translation,
            word_count: $word_count,
        }'
    )


 curl \
        --silent \
        --show-error \
        --fail \
        -X POST \
        "$EXPRESSIONS_API_URL" \
        -H "Content-Type: application/json" \
        -d "$json"
}

send_event_word() {
    text="$1"
    translation="$2"
    
    local json

    json=$(
        jq -n \
            --arg word "$text" \
            --arg translation "$translation" \
        '{
            word: $word,
            translation: $translation,
        }'
    )


 curl \
        --silent \
        --show-error \
        --fail \
        -X POST \
        "$WORDS_API_URL" \
        -H "Content-Type: application/json" \
        -d "$json"
}

translate_text() {
    local text="$1"
    local language="$2"
    local word_count="$3"

    local source_target
    local trans_args=()

    if [[ "$language" == "en" ]]; then
        source_target="en:es"
    else
        # Si detecta inglés (en), traducimos estrictamente a español (:es)
        source_target="es:en"
    fi

    if ((word_count > DETAILED_TRANSLATION_THRESHOLD)); then
        trans_args+=("-brief")
    else 
        trans_args+=("-show-languages" "n" "-show-original" "n")
    fi
    
    trans "${trans_args[@]}" "$source_target" "$text"

}

# --- BUCLE DE ESCUCHA a (WAYLAND) ---
rm -f "$STATE_FILE"
# Limpieza inicial de la pantalla
clear
echo -e "${HYPR_TRANS_BLUE}🚀 Iniciando escucha del portapapeles...${ENDCOLOR}"
echo -e "${HYPR_TRANS_GRAY}Selecciona o copia algún texto para empezar.${ENDCOLOR}"

export -f hypr_trans_handle_clipboard send_event send_event_word
export HYPR_TRANS_BLUE HYPR_TRANS_GREEN HYPR_TRANS_GRAY ENDCOLOR
export -f translate_text
export LONG_TRANSLATION_THRESHOLD
export DETAILED_TRANSLATION_THRESHOLD
export STATE_FILE

# wl-paste --watch ejecuta una función cada vez que el portapapeles cambia.
# Escuchar el portapapeles y procesarlo
wl-paste --type text/plain --watch bash -c '
    clipboard_text=$(cat)
    hypr_trans_handle_clipboard "$clipboard_text"
'