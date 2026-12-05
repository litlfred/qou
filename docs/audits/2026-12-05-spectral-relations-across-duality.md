# Spectral relations across Hecke ↔ U_q(sl₂) duality (2026-12-05)

Owner, Dec 5 2026 (project thread): "Can we transfer spectral relations across duality? Can we take a
relation on one side and put it on the dual side?" Bean `qou-brng`. Lean:
`folio/quantum-observable-universe/lean/QOU/Nuclear/SpectralDualityTransfer.lean`, stacked on PR #11644
(`TwoRowSpinDuality`, `BlockSimilarityInvariants`). Any commutative ring, `q` a unit, no `ℝ`, no
measured value, no `sorry`; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`.

## Literature first

- Jimbo (1986), Lett. Math. Phys. 11: quantum Schur–Weyl duality, `V^{⊗n} ≅ ⊕ L(n−2k) ⊗ S^{(n−k,k)}`.
- Ram (1997), Proc. LMS 75: Jucys–Murphy (JM) elements act on seminormal vectors by `q^{2·content}`.
- Okounkov–Vershik (1996): at `q = 1` the JM element `X_{n+1}` is the difference of the Casimirs of
  `S_{n+1}` and `S_n` (content of the added box). Result 2 below is the q-analogue for two rows.
- Dipper–James (1986): the centre of the semisimple `H_n(q)` is spanned by block idempotents, so every
  symmetric function of JM elements is central. Known; the new content is the explicit dictionary to
  the Casimir side for two rows.
- Lidl–Mullen–Turnwald (1993): Dickson polynomials `D_k(y + y⁻¹) = y^k + y^{−k}`; Mathlib's
  `Polynomial.Chebyshev.C` is the same polynomial.

## What moved across (all proved)

Hecke → spin:

1. `jmPow_spectral`: every JM power sum `p_k(a,b) = Σ_cells q^{2k·c}` of a two-row diagram satisfies
   `(q^{2k} − 1)·p_k + 1 + q^{−2k} = q^{k(a+b−1)}·C_k(cas(a−b))`, `C_k` the normalised Chebyshev
   (Dickson) polynomial. The whole JM spectrum of a two-row block is a polynomial in the one Casimir
   eigenvalue. Operator form under the Jimbo data: `jmPow_casimir_operator`.
2. `addBox_right`, `addBox_down`: the JM eigenvalue `q^{2c}` of an added box is a difference of
   Casimirs, `(q²−1)q^{2c} = q^{n}·cas(new) − q^{n−1}·cas(old)`.

Spin → Hecke:

3. `cas_clebschGordan` → `jm_branching`: Clebsch–Gordan `[2]·cas(m+1) = cas(m+2) + cas(m)` becomes a
   relation among the JM sums of a two-row shape and its two two-row children.
4. `jmPow_eq_iff`: `p_k` separates two shapes of the same size exactly when `C_k ∘ cas` does.

Instance (was a named hypothesis): `jimboTwo` is a `TwoRowJimboData` instance at `n = 2` on
`End(V ⊗ V)`, with `J = 1 + Ř²` (standard braiding; `Rcheck_sq` proves the Hecke relation; it commutes
with `Δ(E)`, `Δ(F)`, `Δ(K)`) and `C` the coproduct cleared Casimir (`casimirVV`, proved equal to
`(q−q⁻¹)²Ř + (2q − q⁻¹ + q⁻³)`). Only hypothesis: `[2] = q + q⁻¹` is a unit. `jimboOfHecke` builds the
same data from any element satisfying the Hecke quadratic. `jimboTwo_operator` is the spectral
relation as a matrix identity on `V ⊗ V`.

## Which open gaps it bears on

| Gap | Bearing | Status |
|---|---|---|
| Instance of `TwoRowJimboData` | Instance at `n = 2` over any ring with `[2]` a unit. `n ≥ 3` still a hypothesis; next step is `n = 3` on `V^{⊗3}` (8 × 8, same method: `L₃ = T₂T₁²T₂`). | partly closed |
| Čech/PL eigenphase (tnz4, PR #11687) | `dick_eq_chebyshevC`: the JM power sums are the same `C_k(tr M)` that `Core/Braid/Eigenpair` uses for `det M = 1`. The Casimir eigenphase is `q^{m+1}`, and the JM power sums are its `C_k`. A dictionary, not a new value. | dictionary |
| Q_β ×2.04 | C1 is the trace with equal block weights on `V³` (PR #11622). Every central reweighting (JM power sum or Casimir polynomial) is in one family, and equal weights are its spin-blind point. So the ×2.04 cannot come from swapping a JM weight for a Casimir weight. Does not move the number. | no closure |
| M1 channel weight | Any Hecke-side channel weight built from the JM spectrum is a polynomial in the Casimir of the channel, so it is a spin-channel weight. It does not fix the open Brunnian datum. | no closure |
| n–p Δm size | Central elements act by block scalars, and p and n have the same block content, so every relation here is p/n-blind. Agrees with `labelledMass_p_eq_n` (PR #11622). A size needs a non-central label. | rules out the spectral route |

No measured value entered any proof, nothing was fitted, and no option was chosen by its miss.
Nothing is wired into production; no core definition changed.
