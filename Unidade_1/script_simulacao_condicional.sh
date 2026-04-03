#/bin/bash

DEVICE="/dev/ttyUSB0"
FIRMWARE="firmware_v1.bin"

echo "Iniciando processo de flash..."

if [ -f "$FIRMARE" ]; then
	echo "Firmware '$FIRMWARE' encontrado."
	# Comando simulado de flash
	# flash_tool --device "$DEVICE" --file "$FIRMWARE"
	echo "Flash do dispositivo $DEVICE com $FIRMAWARE concluído (simulado)"
else
	echo "Erro: Firmaware '$FIRMWARE' não encontrado!"
	exit 1 # Sai com código de erro
fi
