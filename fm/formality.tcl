# ============================================================
# formality.tcl — Equivalência RTL (golden) x Netlist (revision)
# ============================================================

# 1. Biblioteca de células
read_db ../libs/saed32rvt_tt1v25c.db

# 2. Habilita o setup automático ANTES de ler o SVF
set synopsys_auto_setup true

# 3. Carrega o SVF da pasta de síntese
set_svf ../synth/reports/default.svf

# 4. Design de referência (golden) — RTL pré-síntese
read_sverilog -r { ../rtl/vending_pkg.sv \
                  ../rtl/credit_reg.sv \
                  ../rtl/memory.sv \
                  ../rtl/comparator.sv \
                  ../rtl/subtractor.sv \
                  ../rtl/unit_control.sv \
                  ../rtl/vending_top.sv }
set_top r:/WORK/vending_top

# 5. Design revisado — netlist gerada pelo Design Compiler
read_verilog -i ../synth/vending_top_syn.v
set_top i:/WORK/vending_top

# 6. Casamento de pontos entre golden e revised
match
report_svf_operation -status accepted > reports/formality_svf_accepted.rpt
report_svf_operation -status rejected > reports/formality_svf_rejected.rpt
report_matched_points > reports/formality_matched.rpt
report_unmatched_points > reports/formality_unmatched.rpt

# 7. Prova de equivalência ponto a ponto
verify
report_status > reports/formality_status.rpt
report_passing_points > reports/formality_passing.rpt
report_failing_points > reports/formality_failing.rpt

exit
