# Preregistration: the ¹⁴C isospin term from the most-bound state of the ruled chain

Date: 2026-12-03, written before any computation in this directory.

## Question

PR #10965 showed that on the ruled atom word (a chain of A nucleons, A − 1 bonds) the edge sum
Σ_edges t_a·t_b is not a function of the total isospin T, so a T(T+1) term exists only on the
complete graph (not ruled), unless the nucleus state is fixed (gap G5). PR #10954 showed the
weight-space trace gives no isobar splitting; only the lowest-block reading does.

Neither PR tried the following reading, which removes the free choice in G5:

- **(H-add)** the per-edge pair-isospin channel logs of PR #10965 add as an operator:
  B = E₀ Σ_edges (w₀ P₀ + w₁ P₁) = E₀ Σ_edges [(w₀ + 3w₁)/4 + (w₁ − w₀) t_a·t_b].
  On the complete graph this reproduces PR #10965's κ = E₀(w₀ − w₁)/2 exactly.
- **(H-var)** the nucleus is the most-bound state of this operator at its fixed charge T_z
  (a variational principle, not a choice of block).

Under (H-add, H-var) the isospin T of ¹⁴C (T_z = 1) and ¹⁴N (T_z = 0) is forced by the sign of
w₀ − w₁, and the strong ΔB(¹⁴N − ¹⁴C) is a computed number. Both hypotheses are conditional; no row
is wired.

## What is computed

Open spin-½ Heisenberg chain, A = 14, H₀ = Σ_{i=1}^{13} t_i·t_{i+1}, exact integer matrix 4H₀ on each
S_z sector. λ_min(T), λ_max(T) = extreme eigenvalues in the T sector. Values refined to ≥ 40 digits
in mpmath with a residual bound; float64 used only to seed. Bond values w₀, w₁ are read from
`edge-isospin-channels.witness.json` (60 dps). E₀ both arms as in PR #10965.

## Expectations (stated now)

- **X1 (near-certain, likely negative).** The ruled letter V(2)³ has w₁ > w₀, so the most-bound state
  at every T_z is the T = A/2 = 7 ferromagnetic multiplet. Then ¹⁴C and ¹⁴N share T = 7, the strong
  ΔB is exactly 0, and the model's ¹⁴N ground state has T = 7. Scope (b) under (H-add, H-var):
  invariant t_a·t_b ≤ 1/4 on every edge, equality on T_max.
- **X2.** For letters with w₀ > w₁ the chain is bipartite, so (Lieb–Mattis) the most-bound state in
  T_z sector has T = |T_z|: G5 is then answered by the variational principle, not chosen.
  κ_eff = E₀(w₀ − w₁)[λ_min(1) − λ_min(0)]/2. Expect λ_min(1) − λ_min(0) in 0.3–0.6
  (finite-chain gap), i.e. κ_eff ≈ 0.3–0.6 of the complete-graph κ for the same letter.
- **X3.** λ_min(T) − λ_min(0) on the chain is not exactly proportional to T(T+1); report the deviation.
- **X4 (control).** A = 3 chain: T_z = ±½ both give T = ½ for either sign; strong mirror ΔB = 0.

No letter other than V(2)³ is ruled; the others are reported as comparison only and none is adopted.
κ* = 1.2084 MeV (PR #10932, from AME) is a comparison, not an input.
