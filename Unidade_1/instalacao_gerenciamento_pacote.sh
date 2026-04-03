#!/bin/bash

echo "===== COMANDOS BÁSICOS DO APT ====="
echo

echo "+ apt update"
echo "Atualiza a lista de pacotes disponíveis nos repositórios."
echo

echo "+ apt upgrade"
echo "Atualiza os pacotes já instalados para as versões mais recentes."
echo

echo "+ apt install nome-do-pacote"
echo "Instala um novo pacote no sistema."
echo

echo "+ apt remove nome-do-pacote"
echo "Remove um pacote do sistema (mantém arquivos de configuração)."
echo

echo "+ apt purge nome-do-pacote"
echo "Remove o pacote e também seus arquivos de configuração."
echo

echo "+ apt autoremove"
echo "Remove dependências que não são mais necessárias."
echo

echo "+ apt search nome"
echo "Procura pacotes disponíveis nos repositórios."
echo

echo "+ apt show nome-do-pacote"
echo "Mostra informações detalhadas sobre um pacote."
echo

echo "+ dpkg -l"
echo "Lista todos os pacotes instalados no sistema."
echo

echo "+ dpkg -s nome-do-pacote"
echo "Verifica se um pacote específico está instalado."
echo

echo "Observação:"
echo "Para instalar ou remover pacotes normalmente é necessário usar sudo."
