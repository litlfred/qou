---
# qou-xgtd
$schema: bean/1.0.0
title: 'Speedup: restrict all-partitions chi to <=2-row shapes under convention D (exact)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-04T09:24:24Z
updated_at: 2026-12-22T11:20:20Z
parent: qou-10v9
---

Literature: Jones 1987 (Ann. Math. 126) - the Markov trace at z_D factors through the Temperley-Lieb quotient; Reshetikhin-Turaev quantum trace. Corpus: QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows (sorry-free). Measured 2026-12-04: Tr(K^{x3} rho(w))/[2]^3 on (C^2)^{x3} (ASEP gauge) gives tr(1)=1, tr(s1)=z_D, tr(s1 s2)=z_D^2, tr(s1^2)=h z_D+1, exactly the convention-D trace. Current code: crates/hecke-engine/src/wenzl_lr.rs:333 chi_lambda_canonical_all_partitions_mpfr_shift computes chi for ALL partitions; markov_peel_rust_bridge.py:172 then drops every shape with no y_lambda (y_lambda_at uses SU(2), so only <=2 rows survive). Sum of irreducible dims all/two-row: n=6 3.8x, 9 21x, 12 152x, 15 1608x, 18 20512x, 21 340083x (upper bound on saved work; wall time depends on rayon). Fix: opt-in max_rows filter in the Rust entry point; other callers (non-D weights) keep all shapes. Output identical by construction; verify byte-identical tr_M on 2H, 4He.

2026-12-04: implemented e4bb555a0 (PR 11253). 4He 527.61 s -> 0.20 s, identical strings. Open: (1) tr_M_atomic_rust fails on main for the colour-weighted word (_crossing_sign rejects d != -h/2); switch it to chi_general_word._encode shifts. (2) apply the same filter in chi_window_transfer / chi_monotone_transfer if they compute all shapes. (3) other callers that use convention-D weights could pass max_rows=2.
