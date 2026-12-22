# Nucleon-sector jet functional (Reading), preregistered before any number

Owner relay 2026-12-12 02:43Z: define the nucleon-sector jet functional as a stated Reading, Lean class first, Conditional only.

**Reading J (stated, not derived).** The level-k term of the n–p functional is the difference of the level-k increments of the
colour-fidelity tower `M(W) = Σ_k τ(P_k)(f(1/R̂_k) − f(1))` between the neutron and proton words:
`ε_k := inc_k(n) − inc_k(p)`, `inc_k = M_k − M_{k−1}` (witness `mtower-colour-fidelity`, `M_by_K`, K = 20). Jet level n is identified with
colour level k = n + 1. This identification is the Reading; nothing in the corpus derives it. Weights `w_n := ε_{n+1}/ε_1`.
The tower factor becomes `T_J = Σ_{n=0}^{19} w_n x^n`, `x = ħ_q²`.

Predictions (before running):
P1. The sign of ε_k alternates or decays, so `w_1 = ε_2/ε_1` has |w_1| < 1 (same direction as the measured atoms, ratio ≈ 0.5).
P2. Hence `T_J < T_wired = 1/(1−x)` and the cell moves further from the target (wrong direction).
P3. No weight set has `w_1 ≈ 2.4` (the value needed). Report w_1 and the cell value.

Not done: any comparison choice among readings of the identification k = n+1 (e.g. k = n, 2n). Those would be scored as backups only after P1–P3, all reported.
