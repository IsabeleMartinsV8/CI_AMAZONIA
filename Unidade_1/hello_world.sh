#!/bin/bash
# Essa primeira linha é para dizer onde está o interpretador do script a seguir 
# (normalmente em /bin/bash)

echo "Olá, mundo da Microeletrônica"
DATE=$(date)
echo "A data e hora atuais são: $DATE"

echo "Emitindo som de teste..."

speaker-test -t sine -f 1000 -l 1
