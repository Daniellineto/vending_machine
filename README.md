
# Vending Machine

Projeto em SystemVerilog que implementa uma máquina de vendas simples. O design inclui:

- FSM de controle (`unit_control.sv`)
- Acumulador de crédito (`credit_reg.sv`)
- Memória de estoque/preço (`memory.sv`)
- Comparador e subtrator para troco (`comparator.sv`, `subtractor.sv`)
- Módulo top-level (`vending_top.sv`) e pacote comum (`vending_pkg.sv`)

## Estrutura do repositório

- `rtl/`: módulos sintetizáveis do projeto.
- `sim/`: testbench self-checking (`tb_vending.sv`).
- `synth/`: scripts TCL e constraints para síntese (`synth_file.tcl`, `vending.sdc`).
- `libs/`: módulos auxiliares.
- `Makefile`: comandos para checagem, simulação, síntese e limpeza.

## Requisitos

- Ferramentas de simulação/síntese compatíveis com SystemVerilog (ex.: Synopsys VCS, ModelSim/Questa, Design Compiler).
- Ferramentas de visualização de waveform (ex.: Verdi) — opcional.

## Uso (com `Makefile`)

- Verificar sintaxe/sintetizabilidade (VCS):

```sh
make syntax
```

- Compilar e executar a simulação (testbench self-checking):

```sh
make run
```

- Gerar e abrir waveform (se suportado pelo ambiente):

```sh
make wave
```

- Executar síntese (Design Compiler script):

```sh
make synth
```

- Limpar arquivos gerados:

```sh
make clean
```

- Executar verificação formal (Formality) — RTL x Netlist:

```sh
make formal
```

- Verificação formal isolada do submódulo `unit_control`:

```sh
make verify_sub
```

## Saídas e relatórios

- Durante a simulação o testbench imprime mensagens `PASS` / `FAIL` no terminal.
- Relatórios de Formality e arquivos gerados pela verificação formal ficam em [fm/reports](fm/reports/).
	- Exemplos gerados pelos scripts de `fm/formality.tcl`:
		- `formality_status.rpt`, `formality_passing.rpt`, `formality_failing.rpt`
		- `formality_matched.rpt`, `formality_unmatched.rpt`
		- `formality_svf_accepted.rpt`, `formality_svf_rejected.rpt`
- O fluxo de síntese (`make synth`) produz um netlist (por exemplo `synth/vending_top_syn.v`) utilizado pela verificação formal.
- Relatórios de síntese ficam em `synth/reports/`.

## Testes e depuração

- O testbench em `sim/tb_vending.sv` é self-checking; revise as mensagens no console para diagnosticar falhas.
- Para depurar sinais use a waveform gerada pelo comando `make wave` ou configure a sua ferramenta de simulação para exportar VCD/FSDB.

## Formal Verification (detalhes rápidos)

- O alvo `make formal` executa `cd fm && fm_shell -f formality.tcl` e compara o RTL listados em [rtl/](rtl/) com o netlist gerado pela síntese.
- O script [fm/formality.tcl](fm/formality.tcl) usa `synth/reports/default.svf` como SVF e escreve vários relatórios em [fm/reports](fm/reports/).
- O alvo `make verify_sub` usa [fm/formality_submodules.tcl](fm/formality_submodules.tcl) para verificar o `unit_control` isoladamente contra a implementação na netlist.

## Requisitos adicionais para Formality/Síntese

- `fm_shell` (Synopsys Formality) no PATH para executar `make formal` e `make verify_sub`.
- `dc_shell` (Synopsys Design Compiler) para `make synth`.
- A síntese deve gerar `synth/vending_top_syn.v` e `synth/reports/default.svf` para que a verificação formal encontre a implementação.
