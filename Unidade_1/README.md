
# 3. Otimização do Ambiente e Gerenciamento de Projetos Linux

## Introdução

Na unidade anterior, foram vistos conceitos fundamentais do Linux, como a estrutura de diretórios e comandos básicos do terminal.  
Aqui, o foco é **otimizar o ambiente Linux** para desenvolvimento (incluindo microeletrônica/HDL) e **gerenciar projetos** de forma eficiente.

Um ambiente bem configurado + controle de versões + automação são pilares para produtividade e colaboração em projetos complexos.

---

## 3.1 Instalação e Gerenciamento de Pacotes (apt, yum/dnf)

Gerenciadores de pacotes ajudam a **instalar**, **atualizar** e **remover** software, cuidando de dependências automaticamente.

### 3.1.1 APT (Advanced Package Tool) — Debian/Ubuntu/Mint

> Use `sudo` para comandos que modificam o sistema (instalar, remover, atualizar).

#### Atualizar a lista de pacotes
```bash
sudo apt update
```

Baixa a lista mais recente de pacotes disponíveis nos repositórios.

#### Atualizar pacotes instalados
```bash
sudo apt upgrade
```

Atualiza os pacotes já instalados para as versões mais recentes.

#### Instalar pacotes
```bash
sudo apt install <nome_do_pacote>
```

Exemplo: instalar ferramentas comuns de desenvolvimento
```bash
sudo apt install build-essential git make gcc
```

#### Remover pacotes
```bash
sudo apt remove <nome_do_pacote>
```

Remove o pacote, mas pode manter arquivos de configuração.

#### Remover pacote + configurações
```bash
sudo apt purge <nome_do_pacote>
```

Remove o pacote e também seus arquivos de configuração.

#### Limpar dependências órfãs
```bash
sudo apt autoremove
```

Remove dependências que não são mais necessárias.

---

### 3.1.2 YUM / DNF — Fedora/CentOS/RHEL

`dnf` é o sucessor moderno do `yum` (melhor desempenho e resolução de dependências).

#### Atualizar o sistema
```bash
sudo dnf update
# ou
sudo yum update
```

#### Instalar pacotes
```bash
sudo dnf install <nome_do_pacote>
# ou
sudo yum install <nome_do_pacote>
```

#### Remover pacotes
```bash
sudo dnf remove <nome_do_pacote>
# ou
sudo yum remove <nome_do_pacote>
```

#### Pesquisar pacotes
```bash
dnf search <termo_de_pesquisa>
# ou
yum search <termo_de_pesquisa>
```

---

## 3.2 Variáveis de Ambiente e Configuração de Shells (.bashrc, .profile)

Variáveis de ambiente são pares **nome=valor** que configuram o comportamento do shell e de ferramentas do sistema.

### Variáveis comuns

- PATH
- HOME
- USER
- SHELL
- LD_LIBRARY_PATH

### Visualizar variáveis
```bash
printenv
```

ou

```bash
echo $PATH
```

### Definir variável temporária
```bash
export NOME_VARIAVEL="valor"
```

---

## Arquivos de configuração do shell

| Arquivo | Função |
|--------|--------|
| .bashrc | Executado a cada novo terminal |
| .profile | Executado no login |
| .bash_logout | Executado ao sair |

Editar `.bashrc`:

```bash
nano ~/.bashrc
```

Adicionar diretório ao PATH:

```bash
export PATH="/opt/microeletronica/bin:$PATH"
```

Criar alias:

```bash
alias ll='ls -aLF'
```

Aplicar mudanças sem reiniciar o terminal:

```bash
source ~/.bashrc
```

---

## 3.3 Manipulação de Logs e Depuração

Logs ajudam a identificar erros no sistema e em aplicações.

Diretório principal:

```
/var/log
```

Logs importantes:

- /var/log/syslog
- /var/log/messages
- /var/log/auth.log
- /var/log/dmesg

Ferramentas para analisar logs:

Visualizar arquivo pequeno

```bash
cat arquivo.log
```

Visualizar arquivo grande

```bash
less arquivo.log
```

Monitorar em tempo real

```bash
tail -f arquivo.log
```

Filtrar erros

```bash
grep "ERROR" arquivo.log
```

Logs do systemd

```bash
journalctl
journalctl -u nome_do_servico
journalctl -f
```

Ferramentas avançadas:

Monitorar chamadas de sistema

```bash
strace programa
```

Verificar permissões

```bash
ls -l
```

Monitorar uso de recursos

```bash
top
htop
```

---

## 3.4 Introdução ao Uso de Makefiles

Makefiles automatizam tarefas de compilação e simulação.

Estrutura básica:

```makefile
alvo: dependencias
	comando
```

Cada comando deve começar com TAB.

### Exemplo simples

```makefile
CC = gcc
CFLAGS = -Wall -g

all: programa

programa: main.o
	$(CC) $(CFLAGS) main.o -o programa

main.o: main.c
	$(CC) $(CFLAGS) -c main.c

clean:
	rm -f *.o programa
```

Uso:

```
make
make clean
```

---

## Conclusão

Um ambiente Linux bem configurado permite:

- Desenvolvimento mais rápido
- Automação de tarefas
- Melhor organização de projetos
- Depuração eficiente
- Fluxos de desenvolvimento reproduzíveis

Esses conceitos são fundamentais para projetos de microeletrônica, sistemas embarcados e desenvolvimento de hardware.
