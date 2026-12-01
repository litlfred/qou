# F15e stop-condition test: pre-registration (parameter-free faces; no numbers)

The lead's stop condition, 2026-12-01 14:07Z, verbatim:
> use only corpus constants and topological counts (Betti numbers, Euler-characteristic jumps on
> Σ₄, shell closure), with no tolerance band and no per-face constant. Report the ratios
> B(³H)/B(²H) and B(⁴He)/B(²H) exactly as they come out. If nothing parameter-free reaches them,
> record resolvent_convex for PSD 2-cells too, as a proved negative, and mark ⁴He binding as OPEN.

Written before any computation.

## The parameter-free model

- **Slot modes.** The slot modes are the eigenmodes of the Hodge 1-Laplacian on the edges of the
  2-skeleton of the nucleon simplex `Δ^{A−1}`:
  `L₁ = B₁ᵀB₁ + B₂B₂ᵀ`, with UNIT cell weights. Unit weights are the corpus convention: the
  Bring cochain complexes use unit inner products. Edges and faces get equal weight, so there is
  no per-face constant.
- **Counts.** `A = 2`: one edge, no face. `A = 3`: one face. `A = 4`: four faces, with the closed
  `H₂` cycle (Betti `b₂ = 1` of the 2-skeleton of `Δ³`).
- **Binding.** `B(A) = Σ_{edge modes λ} g(cλ)`, with `g(y) = f(s + y) − f(s)` and `f` the
  production slot function. The scales `(s, c)` are the corpus candidates already used in
  Construction B:
  - `(m², 1)`, the normalisation of `T`;
  - `(2t, 1/t)` with `2t² = m²`, the Kenyon strip;
  - `(0, 1)`.

  `q₀` is as in the probes, and everything is exact (mpmath at 50 digits).

## Hypotheses

- **S1.** With all faces present, `L₁ = A·I` on the `C(A,2)` edges for `A = 3, 4`; at `A = 2`,
  `L₁ = 2`. Hence `B(2) = g(2c)`, `B(3) = 3g(3c)` and `B(4) = 6g(4c)`. Pass = Lean, as exact
  integer matrices.
- **S2.** `g` is concave with `g(0) = 0`, so `B(3)/B(2) ∈ [3, 4.5]` and `B(4)/B(2) ∈ [6, 12]` at
  EVERY scale. The ⁴He ratio is therefore capped at `12 < 12.72` (AME, comparison only), and this
  reading is a proved negative for ⁴He. ³H at 3.813 is inside `[3, 4.5]`, so whether it is hit
  depends on the scale. Report it exactly at the three candidate scales. No scale is tuned.
- **S3.** Without faces (edges only), `L₁↓` on `K_A` has eigenvalue `A` with multiplicity `A − 1`
  and `0` otherwise. That gives `B(3) = 2g(3c)` and `B(4) = 3g(4c)`, with ratios `≤ 3` and `≤ 6`.
  So the faces account for the whole difference.
