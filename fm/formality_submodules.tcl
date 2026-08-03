# ============================================================
# formality_submodules.tcl — Verificação da unit_control isoladamente
# ============================================================

# 1. Biblioteca de células correta
read_db ../libs/saed32rvt_tt1v25c.db

# 2. Habilita setup automático
set synopsys_auto_setup true

# 3. Carregar o SVF da síntese
set_svf ../synth/reports/default.svf

# 4. Design de referência (golden) — RTL do submódulo e pacote
read_sverilog -r { ../rtl/vending_pkg.sv ../rtl/unit_control.sv }
set_top r:/WORK/unit_control

# 5. Design revisado (revision) — Netlist gerada pelo Design Compiler
read_verilog -i ../synth/vending_top_syn.v

# 6. Definir o top da implementação apontando para o módulo na netlist
set_top i:/WORK/unit_control

# 7. Casamento e Verificação
match
verify

# 8. Relatório detalhado
redirect reports/control_unit_status.rpt {
    report_passing_points
    report_failing_points
}

exit
