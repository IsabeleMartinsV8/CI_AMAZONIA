#!/bin/bash
# Lê número vindo do teclado
read -p "Digite um número: " NUM

# Loop verifica de 1 a NUM se é maior ou menor que 5
for ((i=1; i<=NUM; i++))
do
	if [ $i -gt 5 ]; then
		echo "O número é maior que 5"
	else
		echo "O número é menor que 5"
	fi
done


# Loop emite bip NUM vezes
while ((i>1))
do
	echo "Rodando..."
	printf '\a'
	sleep 1
	((i--))
done
