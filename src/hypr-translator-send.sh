#!/usr/bin/env bash
# 1. Capturar la selección primaria (mouse/teclado)
selected_text=$(wl-paste --primary 2>/dev/null)

# 2. Si está vacío, no hacemos nada
if [[ -z "${selected_text// }" ]]; then
    exit 0
fi

# 3. Guardar el texto y crear el archivo "trigger" (señal)
echo "$selected_text" > /tmp/hypr_trans_input.txt
touch /tmp/hypr_trans_trigger

# 4. Verificar si la ventana del traductor ya está abierta
# Usamos pgrep -f para buscar el proceso por su nombre de archivo
if ! pgrep -f "hypr-translator.sh" > /dev/null; then
    # Si NO está abierto, lo lanzamos por primera vez en segundo plano
    kitty --class hypr-translator -o window_padding_width=15 -e /home/juan/data/project/hypr-pop-trans/src/hypr-translator.sh &
else
    # Si YA está abierto, le decimos a Hyprland que le dé el foco 
    hyprctl dispatch focuswindow 'class:^(hypr-translator)$'
fi