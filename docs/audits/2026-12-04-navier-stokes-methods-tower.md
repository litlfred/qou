# Navier–Stokes methods on the QOU tower (Dec 4 2026)

Carl asked whether Navier–Stokes methods apply to the tower convergence questions
(the `lim¹` obstruction, Habiro depth, the horn split, the Kashaev `O(1/N²)` bounds) and to
the transcendence questions (Vol(4₁), the `f₂` motivic layer). No empirical input is used
anywhere; RH is treated as open.

## Ranked list

| Rank | NS method | Tower analogue | Status |
|---|---|---|---|
| 1 | Energy method on Galerkin truncations (a non-increasing quantity bounded below forces the approximations to settle) | The image of level `n+k` in level `n` only shrinks in `k`; with finite-dimensional levels the dimension is the energy, so the images stop shrinking (Mittag-Leffler) and `lim¹ = 0` | **Proved in Lean** (this PR) |
| 2 | Blow-up alternative / BKM (a single quantity decides regularity vs blow-up) | On an integral tower the images can shrink forever; the obstruction is then a `p`-adic number that is not an integer. Gray's dichotomy (for countable towers `lim¹` is 0 or uncountable, and 0 iff Mittag-Leffler) is the literature form | **2-adic example proved in Lean**; Gray's theorem cited, not formalised |
| 3 | Leray projection (project onto the divergence-free part; pressure is the Lagrange multiplier) | Reynolds averaging `|G|⁻¹ Σ γ` onto the invariants; it kills `H¹` at a finite level over `ℚ` and fails exactly at primes dividing `|G|` | Already on PR #11394 (`quantumModular_finite`); reframing only |
| 4 | Foias–Temam Gevrey regularity and spectral (exponential) Galerkin convergence | Garoufalidis–Zagier series are Gevrey-1; optimal truncation plus Borel resummation would turn the Kashaev `O(1/N²)` remainder into an exponentially small one | Research; matches the "optimal-truncation remainder" step of the 4₁ folding thread |
| 5 | Littlewood–Paley shells and Bernstein inequalities | Habiro depth filtration `I_n = ((q;q)_n)` as dyadic shells | Weak; no concrete inequality found |
| 6 | Energy balance "dissipation beats production" | Apéry's criterion: linear forms `|L_n| ≤ e^{−an}` with denominators `≤ e^{bn}`, `a > b`, gives irrationality | Framing only. NS methods produce no new linear forms, so they give nothing new for Vol(4₁) or for injectivity of the `f₂` period map |

Honest verdict on transcendence: no. The transcendence questions are arithmetic (they need
new linear forms or a period conjecture), and the NS toolbox is estimates. The only bridge is
rank 6, which is a reading of Apéry's criterion, not a new input.

## What was proved

`MathlibExt/TowerMittagLeffler.lean` (Mathlib only):

* `img k n`: the image of level `n + k` in level `n`, defined by recursion on `k` (no index
  casts). `img_antitone`: it only shrinks.
* `shift_surjective_of_mittagLeffler`: if the images stabilise at every level, the shift map
  `a ↦ (a n − q (a (n+1)))` is onto, i.e. `lim¹ = 0`. Proof by partial sums
  (`psum_sub_mem_img`) into the stable images, then one-level-at-a-time lifting.
* `mittagLeffler_of_isArtinian`, `shift_surjective_of_finiteDimensional`,
  `shift_surjective_of_finite`: Artinian levels, finite-dimensional levels over a field, and
  finite abelian levels are all Mittag-Leffler.
* `mittagLeffler_of_sandwich`, `img_eq_top_of_surjective`, `map_img_le`: images that all
  contain a fixed submodule with Artinian quotient stabilise; tower maps send images into images.
* `two_adic_not_shift`: on `ℤ ←×2 ℤ ←×2 ⋯`, `(1,0,1,0,…)` is not a shift, because a solution
  would make the 2-adic number `Σ 4ᵏ = −1/3` an integer. So integral towers can carry `lim¹`.

`MathlibExt/QuantumModularTowerEnergy.lean` (stacked on #11394):

* `isLimCoboundary_of_finiteDimensional_invariants`: on a slash tower of `ℚ`-vector spaces
  whose invariants are finite-dimensional at every level, level-wise coboundaries glue.
* `isLimCoboundary_of_finite_group`: over `ℤ`, with one finite group, onto transition maps
  and finitely generated levels, level-wise coboundaries glue (norm sandwich).

All sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound` only.

## Consequence for the RH restatement

PR #11394 left one room for a nontrivial functional equation on the tower: `lim¹` of the
invariants (or `SL₂(ℤ)` on `ℙ¹(ℚ)` directly). This PR closes that room in two cases.

* **Over `ℚ`** (`isLimCoboundary_of_finiteDimensional_invariants`): finite-dimensional
  rational invariants at every level. The Habiro levels tensored with `ℚ`,
  `ℚ[q]/((q;q)_n)`, have dimension `n(n+1)/2`, so there is no room.
* **Over `ℤ`, one finite group** (`isLimCoboundary_of_finite_group`, follow-up from Carl's
  pick "integral Habiro stable images"): if a single finite group `G` acts, the transition
  maps are onto, and the levels are finitely generated, the norm `Σ_γ x|γ` of a lift of an
  invariant `x` is an invariant at any higher level that maps to `|G|·x`. So every image of
  the invariant tower contains the norms, the quotient by the norms is a finitely generated
  group killed by `|G|` (hence finite), and the images stop shrinking
  (`mittagLeffler_of_sandwich`). So `lim¹ = 0` even integrally. This covers the integral
  Habiro levels `ℤ[q]/((q;q)_n)` (free of rank `n(n+1)/2`, transition maps onto) under the bar
  involution `q ↦ q⁻¹`, or under `(ℤ/N)ˣ` at a fixed `N`.

What can still survive, by Milnor's sequence, is `lim H¹` of the levels, and with one finite
group each `H¹` is killed by `|G|`: torsion only. A non-torsion functional equation on the
tower therefore needs a group that acts through finite quotients that grow with the level
(the cyclotomic/Galois tower `(ℤ/N)ˣ` with `N` growing, `SL₂(ℤ/N)` with `N` growing, an
Iwasawa-type situation), or an infinite group acting directly (`SL₂(ℤ)` on `ℙ¹(ℚ)`). The
2-adic example `two_adic_not_shift` shows integral `lim¹` exists in general, so the
remaining room is real but must come from growing groups. Next concrete step: test the
cyclotomic tower with growing `N` for Mittag-Leffler failure.

## Not done

* Gray's dichotomy in Lean.
* A Gevrey/Borel remainder for the 4₁ Kashaev sum (owned by the 4₁ folding thread).
* Any transcendence input.
