# qou-mx0b open proofs: pre-registration (no numbers)

Owner, verbatim (relayed by the M_tower lead, 2026-12-01 ~08:57Z): *"work on all open prrofs"*.
Written before any proof attempt. Stacked on PR #10565.

## P1. The triangular strip

Box `Fin (n+4) × Fin 3`, conductance `a` on horizontal edges, `b` on vertical edges and `d` on
the diagonals `(i, r)–(i+1, r+1)`; every vertex off the middle row is grounded, as in K4. Claims:
- the Dirichlet Laplacian on the middle row has diagonal `2(a + b + d)` and off-diagonal `−a`;
- with `x = tan θ₂`, `y = tan θ₃` (cross edges) and `a = tan θ₁ = (1 − xy)/(x + y)` (forced by
  `θ₁ + θ₂ + θ₃ = π/2`, the triangle-face closure), `a⁻¹ L = T` iff `2(x + y)² = m²(1 − xy)`;
- for every `y ∈ [0, m/√2)` there is exactly one `x > 0` solving it: a one-parameter family.
Pass = Lean.

## P2. The lattice class

Expectation, to be proved: (i) one cross edge per side (square strip) forces the angle, with
`2 tan² θ = m²`; (ii) two cross edges per side (triangular strip) leave one free parameter; the
square strip is its boundary `y = 0` (or `x = 0`); (iii) the mirror-symmetric member `x = y` is
unique, `x² = m²/(8 + m²)`. So a canonical member needs a chosen criterion: minimal degree
(square) or mirror symmetry (isosceles). The class is a choice unless one of these is ruled. Pass =
Lean for (i)–(iii); the verdict is stated as a theorem pair.

## P3. Construction B, infinite sum

`Σ_m ln(1 + k z_m)` with `z_m = ε_m c/(1 + ε_m s)` and `ε_m = q^{−(2m+1)}`, `q > 1`, `s ≥ 0`, `c > 0`,
is summable (bounded by `k c ε_m`, geometric), and the strict bounds pass to `tsum`:
`Σ' 2 ln(1+3z) < 3 Σ' ln(1+2z)` and `Σ' 3 ln(1+4z) < 6 Σ' ln(1+2z)`. Pass = Lean (`tsum_lt_tsum`).
