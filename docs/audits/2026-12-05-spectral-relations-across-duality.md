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

Categorical form: `jmProd_twist`. The product of JM eigenvalues (full twist) on block `(a,b)` gives
`(∏ q^{2c})² q^{3n} q^{−n(n−1)} = q^{m(m+2)}`, i.e. `θ_{V^{⊗n}} = θ_V^{⊗n} ∘ Δ²` with
`θ_{L(m)} = q^{m(m+2)/2}`. The JM product goes to the ribbon twist as the JM sum goes to the Casimir.

Three strands (`SpectralDualityTransferThree.lean`): `jimboThree` is a `TwoRowJimboData` instance
on `End(V^{⊗3})` with `J = 1 + T₁² + T₂T₁²T₂` and `C` the coproduct Casimir, assuming only that
`[3]` is a unit. Along the way: `C = (3 − 2q⁻² + q⁻⁴) + q⁻¹(q−q⁻¹)²(T₁ + T₂ + T₂T₁T₂)`
(`casimirVVV_eq`), and the reflection sum has only the eigenvalues `q³ + 2q`, `q − q⁻¹` (`Slit_quad`:
no `(1,1,1)` block). The 8 × 8 checks are brute force (about 3 minutes to compile).

Markov compatibility (M5): `markov_weights_eq_qdim`. Tower consistency (trace on level n+1 restricts
to level n) is Clebsch–Gordan with V; with Markov scaling `t n m = sⁿ w m`, `s·[2] = 1`, the only
solutions are `w m = w 0·[m+1]` (`harmonic_eq_chebU`, `chebU_qnum_two`). Hecke dimensions f^λ obey
the Pascal recursion in the other direction (the multiplicity swap), so an f^λ-normalised centre chart
(E_Z) cannot be Markov-compatible, and any Markov-compatible one is the Markov trace (x = 1). This
proves the negative the M5 thread found numerically (stabilisation ratio word-dependent).

Reading 3 on the spin side: `reading3_iff_increasing`. For x in the commutant, the trace on the
weight space with j copies of v₁ is `t_j = Σ_{k≤j} χ_k(x)`, so `χ_k = t_k − t_{k−1}`, and Frobenius
positivity of every two-row block is strict increase of the weight-space traces up to the middle
weight. Worked check at n = 2: `weightTrace_two`. Consequence for the nucleon thread: the degeneration
of its coordinate ring at q⁶ = 1 is exactly the locus [3] = 0 where `jimboThree` loses its hypothesis.

## Which open gaps it bears on

| Gap | Bearing | Status |
|---|---|---|
| Instance of `TwoRowJimboData` | Instances at `n = 2` (`[2]` a unit) and `n = 3` (`[3]` a unit). `n ≥ 4` still a hypothesis; brute force does not scale, so a general `n` needs the Jones–Wenzl / Ocneanu route. | closed for n ≤ 3 |
| Čech/PL eigenphase (tnz4, PR #11687) | `dick_eq_chebyshevC`: the JM power sums are the same `C_k(tr M)` that `Core/Braid/Eigenpair` uses for `det M = 1`. The Casimir eigenphase is `q^{m+1}`, and the JM power sums are its `C_k`. A dictionary, not a new value. | dictionary |
| Q_β ×2.04 | C1 is the trace with equal block weights on `V³` (PR #11622). Every central reweighting (JM power sum or Casimir polynomial) is in one family, and equal weights are its spin-blind point. So the ×2.04 cannot come from swapping a JM weight for a Casimir weight. Does not move the number. | no closure |
| M1 channel weight | Any Hecke-side channel weight built from the JM spectrum is a polynomial in the Casimir of the channel, so it is a spin-channel weight. It does not fix the open Brunnian datum. | no closure |
| M5 Markov compatibility (N13) | Proved: Markov-compatible block weights are c·[m+1], so Markov compatibility of a centre chart forces the Markov trace. | closed (negative) |
| n–p Δm size | Central elements act by block scalars, and p and n have the same block content, so every relation here is p/n-blind. Agrees with `labelledMass_p_eq_n` (PR #11622). A size needs a non-central label. | rules out the spectral route |

No measured value entered any proof, nothing was fitted, and no option was chosen by its miss.
Nothing is wired into production; no core definition changed.

## Addendum: every n (PR #11729, `QOU/Nuclear/JimboEveryN.lean`)

The brute-force route above stops at n = 3. The every-n route works on M ⊗ V for an arbitrary
U_q(sl₂)-module M (any commutative ring, q a unit):

1. `dbl_spec`: (q² − 1)·R₂₁R = Δ(C) − q⁻¹(C ⊗ 1) on M ⊗ V.
2. `stepB`: Ř (R₂₁R ⊗ 1) Ř = q·R₂₁R, so the Hecke JM element is L_{i+1} = qⁱ·R₂₁R (`jmL_eq`).
3. `jm_casimir_every_n`: telescoping over the tower V^{⊗n} gives
   (q² − 1)J + (1 + q⁻²) = q^{n−1}C for every n, with no hypothesis. This was `jm_casimir_operator`,
   previously derived from the assumed `TwoRowJimboData`.
4. `jimboOfCasimirSpectrum` / `jimboTower`: over any commutative ring where q² − 1 and the
   differences of Casimir eigenvalues are units (a field with q of infinite order is one case),
   Lagrange idempotents in C build `TwoRowJimboData` for every n. The JM field `J_eq` is now
   proved. The Lagrange basis is hand-built over the ring (`eq_zero_of_eval_nodes`,
   `sum_lagBasis`), so no `Field` enters.

The one remaining input is the Casimir minimal polynomial on V^{⊗n}:
∏_k (C − cas(n − 2k)) = 0 (`hnod`). The naive induction from Q(C′, c) = C′² − [2]cC′ + c² + h² fails
at the c = cas(0) component, where Q admits the spurious root cas(−1) = 2. Closing it needs the joint
(C, K) spectrum per component (weights of L(m)) carried through the induction.

### The last input, proved (follow-up PR, `QOU/Nuclear/JimboEveryNMinPoly.lean`)

`hnod` is now a theorem for q generic (q^a − 1 a unit for a ≠ 0): `tower_cas_nodal`, and
`jimboTowerGeneric` gives `TwoRowJimboData` on V^{⊗n} for every n with no further hypothesis.
The induction uses the quadratic relation C′² − [2]cC′ + c² + h² = 0 on M ⊗ V, block by block. The
spurious root cas(−1) = 2 is removed by a weight argument: E and F are nilpotent on V^{⊗N}, K has
weights q^{N−2i}, and on a weight-q^j vector with Casimir 2 the operator h²FE (or h²EF after the
Cartan involution) acts by 2 − q^{j+1} − q^{−(j+1)}, a unit for j ≥ 0. So the Casimir-2 part is
zero. The row "Instance of `TwoRowJimboData`" above is closed for every n.
