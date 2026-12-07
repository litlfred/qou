# F15c pre-registration: one slot per mode on Kron-glued colour-ladder networks (no numbers)

Owner, verbatim (relayed by the M_tower lead, 2026-12-01 ~09:15Z): *"try--- ays to get more
slots … 2. One slot per mode: Tr f over the eigenvalues of an A-body operator … Start w/ what
aligned to polylog/corpus/electrical networks"*. Written before any computation. Construction B
(proved negative, #10565/#10585) used a hand-built uniform contact Laplacian. This front uses
the nucleons' own networks.

## Object

Nucleon network `M` = the colour ladder `T_N` (N sites, diagonal `[2]`, off-diagonal `−1`; by
the square-strip theorem `T = tan θ · L_Dir`). `A` nucleons, pairwise glued on the contact graph
`K_A` (`A ≤ 4`) by a coupler of conductance `c` (CHOICE: where it attaches, and `c`).
`L_A = I_A ⊗ M + (glue Laplacian)`. Slots = eigenmodes of `L_A`; per slot level
`F = h Σ_m ln det(1 + ε_m L_A)`, `ε_m = q^{−(2m+1)}`. Binding `B(A) = F(L_A) − A·F(M)`.
Connected parts: `u₂ = B(2)`, `u₃ = B(3) − 3u₂`, `u₄ = B(4) − 6u₂ − 4u₃`.

## Hypotheses

- **G1 (same-site glue: no escape).** If every pair is glued site-to-same-site by one PSD coupler
  `C` (`L_A = I ⊗ M + Lap(K_A) ⊗ C`), then `L_A ≅ M ⊕ (A−1)·(M + A C)` and per level
  `B(A) = (A−1) Σ_j ln(1 + A μ_j)`, with `μ_j ≥ 0` the eigenvalues of
  `ε(1+εM)^{−1/2} C (1+εM)^{−1/2}`. So the binding is concave in `A`, hence `B(3) < 3B(2)` and
  `B(4) < 6B(2)` for every nucleon network `M`, coupler `C` and scale. For a single-site coupler
  (`C = c e_k e_kᵀ`) this is the matrix determinant lemma: `det(1 + ε(M + tc P_k)) =
  det(1 + εM)(1 + tc w)`, `w = ε[(1+εM)^{−1}]_{kk} > 0`. Pass = Lean (rank one and the K_A
  block reduction).
- **G2 (cross-site glue: open).** If the coupler joins site `k` of one nucleon to site `l ≠ k` of
  the other (strands cross; symmetrised over orientation), the operator is not of the form
  `I ⊗ M + Lap(K_A) ⊗ C`; the symmetric and antisymmetric sectors get different rank-2
  perturbations. No expectation of the sign. Test at `q₀`, exact (mpmath ≥ 50 digits), over a
  pre-declared grid: `N ∈ {2, 3, 4, 6}`, `(k, l) ∈` all pairs with `k < l ≤ N`,
  `c ∈ {10⁻³, 10⁻², 10⁻¹, 1, 10, 10²}`. Report the maximum of `B(3)/B(2)` and `B(4)/B(2)` over
  the WHOLE grid (anti-fit: no tuned point). Escape = any ratio > 3 or > 6; then a Lean or exact
  check of that case.
- **G3 (new low modes).** Gluing adds a PSD term, so no mode moves down (Weyl). A ⁴He loop
  cannot create a lower mode. Pass = Lean or a one-line Loewner argument.

Comparison only (never in a proof): AME `³H/²H = 3.813`, `⁴He/²H = 12.72`.
