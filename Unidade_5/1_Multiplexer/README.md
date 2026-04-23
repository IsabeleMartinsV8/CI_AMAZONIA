# MUX 4:1 em SystemVerilog

## Atividade
**Unidade 5 | Capítulo 1**  
**Tarefa 1 – Multiplexador de 4 entradas**  

## Objetivo
Implementar e verificar um **multiplexador 4 para 1** em **SystemVerilog**, praticando:
- declaração de módulos;
- portas de entrada e saída;
- lógica combinacional com `always_comb` ou `assign`;
- criação de **testbench** para simulação.

## Descrição
O circuito deve selecionar uma entre quatro entradas (`D0`, `D1`, `D2`, `D3`) e enviar o valor escolhido para a saída `Y`, de acordo com os sinais de seleção.

### Funcionamento
- `S = 2'b00` → `Y = D0`
- `S = 2'b01` → `Y = D1`
- `S = 2'b10` → `Y = D2`
- `S = 2'b11` → `Y = D3`

## Arquivos
- `mux_4_to_1.sv` → módulo principal
- `tb_mux_4_to_1.sv` → testbench
- `README.md` → descrição da atividade

## Requisito
O módulo pode usar um parâmetro `DATA_WIDTH` para permitir diferentes larguras de dados, com valor padrão igual a `8`.

## Resultado esperado
O projeto deve funcionar corretamente em simulação, selecionando a entrada correta para a saída em todas as combinações do sinal de seleção.