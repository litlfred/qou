# Preregistration: cell-level edge share on the FULL table, heavy nuclei included (2026-12-05)

Context: PR 12159 tested s = z_D^min(1, n_t/n_e) (N1) and the uncapped N3 only for 2 <= A <= 40. The error budget (PR 12236)
shows z_D over-binds heavy nuclei (mean abs error 4.87 -> 8.18 %, A >= 60). The q-number idea ([k+1]/[k]-type shares) is not run:
it reduces to the same cell-count family, which that thread owns.
Rules, declared now, 0 parameters: R0 s=1/2; R1 s=z_D; N1 s = z_D^min(1, n_t/n_e); N3 s = z_D^(n_t/n_e) uncapped;
n_t, n_e = triangle and edge counts of the production complex (PR 12115 evaluator). Same rows, cells, Coulomb and shell as PR 12236.
Predictions: Q1 N1 equals R1 for A >= 28 (n_t/n_e >= 1) and so over-binds heavy like R1 (A >= 60 mean abs error 8.2 %, not <= 4.87 %).
Q2 N3 over-binds heavy less than R1 only if n_t/n_e grows with A; it is judged on A >= 60 mean abs error and median signed error.
Criteria: heavy mean abs error <= 4.87 % (production) and |median signed| <= 5 % on A >= 60; medium 20<A<60 <= 4.2 %.
Scope (a). A rule that fails is reported as failed. Nothing wired.
