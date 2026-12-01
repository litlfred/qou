# qou-mx0b Construction B: pre-registration (no numbers)

Asked by the M_tower lead, 2026-12-01 02:53Z. Written before any computation.

## Object

Nucleon contact graph `G_A` (max-contact; complete `K_A` for `A ≤ 4`). Grounded contact
Laplacian `L_A = s·I + c·Lap(G_A)`: shunt `s ≥ 0` per nucleon, bond conductance `c > 0`.
Spectral functional `F(L) = Tr f(L) = Σ_α f(λ_α)` with the production slot function
`f(x) = h Σ_{m≥0} ln(1 + x q^{−(2m+1)})` (`f13_pfg_probe.py`), so
`F(L) = h Σ_m ln det(1 + q^{−(2m+1)} L)`.
Binding `B(G) = F(L_G) − Σ_v F(L_v)` (isolated nucleons, same shunt).

## Hypotheses

- **B1 (cluster additivity).** For unlinked pieces `L = L_A ⊕ L_B`, `F(L) = F(L_A) + F(L_B)`
  (det of a block-diagonal matrix), so `B` is zero across unlinked pieces and extensive over
  copies. Pass = Lean.
- **B2 (non-pairwise).** On `K_n`, `spec L = {s, s + nc (×(n−1))}`, so with
  `g(y) = f(s + y) − f(s)`: `B(K_n) = (n−1) g(nc)`. The connected (Ursell) parts are
  `u₂ = g(2c)`, `u₃ = 2g(3c) − 3g(2c)`, `u₄ = 3g(4c) + 6g(2c) − 8g(3c)`. Expectation: for each slot
  level, `u₃ < 0` (`(1+3y)² < (1+2y)³`) and `u₄ > 0` for every `y > 0`. Pass = Lean, for all
  scales.
- **B3 (bound).** `f` strictly concave and `g(0) = 0` give `g(nc) < (n/2) g(2c)`, so
  `B(K_n) < C(n,2) B(K₂)` for `n ≥ 3`, for **every** `s, c`: `B(K₃)/B(K₂) < 3`,
  `B(K₄)/B(K₂) < 6`. Comparison (measured, not in any proof): AME ratios `³H/²H = 3.813`,
  `⁴He/²H = 12.72`. If B3 holds, Construction B with uniform weights is REFUTED-(a) at every
  bond scale, and no bond scale needs deriving.
- **B4 (scale).** Report `B(K₃)/B(K₂)`, `B(K₄)/B(K₂)` at the chain-derived candidates
  `(s, c) = (m², 1)` (T's normalisation) and `(2t, 1/t)`, `2t² = m²` (Kenyon strip weights),
  and `s = 0`, at `q₀`, exactly (mpmath, ≥ 50 digits). Identifying the nucleon bond with the
  ladder bond is a choice; say so.
