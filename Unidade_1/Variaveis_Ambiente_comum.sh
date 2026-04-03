#!/bin/bash

echo "===== VARIÁVEIS DE AMBIENTE ====="
echo

echo "PATH (onde o sistema procura executáveis):"
echo "$PATH"
echo

echo "HOME (diretório do usuário atual):"
echo "$HOME"
echo

echo "USER (nome do usuário atual):"
echo "$USER"
echo

echo "SHELL (shell padrão):"
echo "$SHELL"
echo

echo "LD_LIBRARY_PATH (bibliotecas compartilhadas):"
echo "$LD_LIBRARY_PATH"
echo

echo "Dica:"
echo "Para listar todas: printenv"
echo "Para acessar uma variável: echo \$NOME"
echo "Para criar variável: export VAR=valor"


echo
echo
echo "Essas variáveis são apagadas como o sistema ou terminal fecham, por esse motivo, quando precisamos manter algumas variáveis devemos colocá-las em arquivos específicos"

echo
echo "em ./bashrc variáveis do dia a dia, deixa o terminal com a sua cara. É executado toda vez que o terminal é aberto"
echo
echo "em ./profile é executado quando o computador é ligado e vale para a sessão toda"
echo
echo "em ./bash_logout para faxina é executado quando o login termina"

echo
echo
echo
echo " Temos dois tipos de para criar"
echo "alias que são apelidos para comandos logos"
echo " alias ll='ls -alF'"
echo
echo "export para variáveis"
echo "export PATH='/opt/microeletronica/bin:$ PATH'"
echo
echo "source ~/.bashrc ou . ~/.bashrc para carregar as alterações feitas"
echo "alteração para entrar no git"