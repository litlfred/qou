import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-
# The 5₂ saddle sum rule — algebraic skeleton and the reflection reduction

Numerics (`computations/probes/qbeta_5two_saddle_sum_rule_and_provenance_probe.py`,
merged 2026-08-02) established to 80 dps that the three 5₂ saddle values satisfy

    Σⱼ Re(Vⱼ) = −3π²/2                                              (SUM)

with `Vⱼ = 3·Li₂(yⱼ) + (log yⱼ + bⱼ·πi)²` and `yⱼ` the roots of
`y³ − 2y² + 3y − 1`. That was strong evidence, not a proof.

## STATUS: (SUM) IS NOW PROVED — elsewhere

`QOU/QBeta/FiveTwoComplexPentagon.lean` proves it, sorry-free, on the standard
axioms `[propext, Classical.choice, Quot.sound]`:

* `fiveTwo_saddle_sum_rule` — the closed form
  `Σ Li₂(yⱼ) = −π²/6 − ½·log²y₃ + ⅔·(arg y₁ − π)²`;
* `fiveTwo_sum_V` — `Σ Vⱼ = −3π²/2 + 2π·log y₃·i`, whose real part is (SUM);
* `fiveTwoSaddleSumRule_holds` — the same, packaged as an instance of the
  `FiveTwoSaddleSumRule` class declared below, at the actual saddle data.

The route is **not** the one this file anticipated. This file's plan was to pin
`A = Σ Li₂(yⱼ)` against `B = Σ Li₂(1−yⱼ)` and hunt for a second relation
(`FiveTwoDilogLadder`). What worked instead was the complex five-term
(pentagon) identity for the Rogers L-function, which determines `A` outright.
No dilogarithm ladder was needed. See that file's header for the four-step chain.

Scope, so this is not overread: (SUM) is the **sum rule**. The 5₂ **volume**
conjecture is untouched — the Bloch–Wigner `D` cancels identically on the Galois
sum, which is precisely why the sum rule fell without reaching the volume.

## What *this* file proves

This file remains the algebraic and reflection layer, and everything in it is
still live — `branch_data_of_cubic` in particular is used by the proof.

Mathlib carries **no polylogarithm** (no `Polylog`, no `dilog` — checked
2026-08-03). **QOU, however, has its own** (correction 2026-08-03; an earlier
revision of this header mentioned only the Mathlib gap, which read as "no
dilogarithm exists" and is misleading):

* `QPochhammer.LiTwo : ℝ → ℝ`, the series `∑' k, x^(k+1)/(k+1)²`;
* `DilogReflection.LiTwo_reflection'` — **sorry-free** — the Euler reflection
  `LiTwo x + LiTwo (1−x) = π²/6 − log x · log(1−x)` for `0 < x < 1`, together
  with the derivative infra Mathlib lacks.

That is exactly the hypothesis `sum_reflection_of_branch` takes, so the
abstract `Li` below is instantiable for real arguments in `(0,1)` — which covers
the real saddle root `y₃ = 0.4301597…` but not `y₁, y₂` (complex, and
`|y₁| = 1.52 > 1`). The complex `Li₂` that closes that gap — bean `qou-ph1k` —
now exists: `QOU.MathlibExt.cLiTwoExt`, with the complex reflection and
inversion identities, in `QOU/MathlibExt/ComplexRogersDilog.lean`.

Keeping `Li` abstract here is therefore deliberate: it makes the reduction
independent of which dilogarithm implementation supplies the hypothesis. This
file:

* proves the **algebraic skeleton** sorry-free and over a generic `CommRing`
  (`cubic_iff_sq_eq_cube`);
* proves the **reflection reduction** sorry-free, with `Li` an *abstract*
  function carrying the reflection identity as an explicit hypothesis
  (`sum_reflection_of_branch`) — this is the analytic step of the paper
  derivation, and it is genuine content, not a placeholder;
* proves the two **bookkeeping consequences** that the prose asserts —
  that `π²/2` is the *unique* centering shift (`centering_constant_unique`)
  and that `V₃` is *determined* by `V₁` (`V_two_of_sum_rule`), both now
  over a commutative ring in `QOU.Core.FiveTwoSaddleSumRule`;
* declares (SUM) itself as the class `FiveTwoSaddleSumRule` — which is now a
  **theorem**, instantiated in `FiveTwoComplexPentagon` (above). The class is
  kept as the statement's canonical home; no global instance is declared,
  because it is true at the 5₂ saddle data, not at arbitrary `Li, y, b`.

`FiveTwoDilogLadder` — one further relation between `Σ Li₂(yⱼ)` and
`Σ Li₂(1−yⱼ)`, via the Kubert/distribution relation on `Li₂(y²) = Li₂((1−y)³)`
— is still unproved, but is **no longer needed**: it was the anticipated route
to (SUM), and (SUM) was proved without it.

Per-theorem strangler (shard S1-nuclear): the ring-level skeleton (saddle cubic, cube-root
parameter, factorizations, summed distribution relations), the centering bookkeeping, the
flattened-Rogers bridge, the diagonal pentagon and Neumann's kernel condition are in
`QOU.Core.FiveTwoSaddleSumRule`, stated over a commutative ring with the logarithm abstract.

-- Ref: [leitner2026] docs/coordination/1ppq-qbeta.md, 2026-08-02 row
-- Ref: [garoufalidis-gu-marino2023peacock] https://arxiv.org/abs/2012.00062 eq (233)–(234)
-/

/-!

The earlier steps of this file are a chain of modules under `FiveTwoSaddleSumRule/`, one
archimedean step each (issue #12834).

Archimedean step: T3 `log_neg_of_im_pos`. The remaining 10 statement(s) of this file are one per module in the `FiveTwoSaddleSumRule/` chain; import `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReVRealRootEqRogers` for all of them.

-/

namespace FiveTwo
open Complex

/-! ### The carriers

Both carriers below are **primary**: their signatures take no other conjecture
class as a hypothesis. `FiveTwoSaddleSumRule` is now a **theorem** — see its
docstring for the witness. `FiveTwoDilogLadder` is still a conjecture, and is
given no instance, which is the honest representation of "numerically verified,
not proved". -/

/-- **PROVED.** The 5₂ saddle sum rule.

`Vⱼ = 3·Li₂(yⱼ) + (log yⱼ + bⱼπi)²` over the three roots of the saddle cubic
satisfies `Σⱼ Re Vⱼ = −3π²/2`.

The witness is `QOU.QBeta.FiveTwoComplexPentagon.fiveTwoSaddleSumRule_holds`,
which exhibits the roots and constructs this class at `Li = cLiTwoExt`,
`y = ![a, ā, t]`, `b = ![-1, 1, 1]` — sorry-free, axioms
`[propext, Classical.choice, Quot.sound]`. The stronger closed form
`Σ Li₂(yⱼ) = −π²/6 − ½·log²t + ⅔·(arg a − π)²` is
`FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`, and the complex value
`Σ Vⱼ = −3π²/2 + 2π·log t·i` is `fiveTwo_sum_V`.

No *global* instance is declared, and none should be: the class is parameterised
by `Li`, `y`, `b`, and the statement is true at the 5₂ saddle data, not at
arbitrary arguments. That specificity was already visible numerically — five
control cubics of the same shape, four sharing the `Πy = 1` constraint, miss the
target by 0.16 to 2.83 — so this is an arithmetic property of the 5₂ saddle
cubic, not branch bookkeeping. Recorded residual before the proof: `3.4e-80` at
80 dps.

Scope: this is the **sum rule**, not the 5₂ **volume** conjecture, which remains
untouched — the Bloch–Wigner `D` cancels identically on the Galois sum, which is
exactly why the sum rule could be proved without reaching the volume. -/
class FiveTwoSaddleSumRule (Li : ℂ → ℂ) (y b : Fin 3 → ℂ) : Prop where
  /-- `Σⱼ Re Vⱼ = −3π²/2`. -/
  sum_re_eq :
    (∑ j, (3 * Li (y j) + (Complex.log (y j) + b j * (Real.pi : ℂ) * I) ^ 2)).re
      = -3 * (Real.pi ^ 2 / 2)

/-- **CONJECTURE (unproved).** A second relation between `A` and `B`.

`sum_reflection_of_branch` gives one equation in `A = Σ Li₂(yⱼ)` and
`B = Σ Li₂(1−yⱼ)`. Numerically `A ≈ 0.9717306815` and `B ≈ 0.3514640301`,
neither with an evident closed form.

Historical note: this class was introduced because a second independent relation
looked *necessary* to close the sum rule. It was not — the sum rule is now proved
by the complex five-term route (`FiveTwoComplexPentagon`), which determines `A`
outright rather than pinning it against `B`: what is proved there is
`A = −π²/6 − ½·log²t + ⅔·(arg a − π)²`. Note also that the right-hand side of
`sum_reflection_of_branch` is already explicit in the logarithms, so `B` follows
from `A` by subtraction wherever that relation's reflection hypothesis holds —
no *second* relation is involved in either direction. So this class is off the
critical path, and is retained because the Kubert route below is of independent
interest.

The identified route is the Kubert/distribution relation
`Li₂(zⁿ) = n·Σ_{k<n} Li₂(ζₙᵏ z)` applied to `Li₂(y²) = Li₂((1−y)³)`, which
supplies one at the cost of cube-root-of-unity arguments `ω(1−y)`. That
Bloch-group computation is not formalized here.

Stated as a linear dependence between the two sums with coefficients
`α, β, γ` to be identified; no instance is provided. -/
class FiveTwoDilogLadder (Li : ℂ → ℂ) (y : Fin 3 → ℂ) : Prop where
  /-- Some nontrivial linear relation over ℚ between `Σ Li(yⱼ)`,
  `Σ Li(1−yⱼ)` and `π²`, independent of the reflection identity. -/
  ladder : ∃ α β γ : ℚ, (α, β) ≠ (0, 0) ∧
    (α : ℂ) * (∑ j, Li (y j)) + (β : ℂ) * (∑ j, Li (1 - y j))
      = (γ : ℂ) * (Real.pi : ℂ) ^ 2

/-! ### The branch data `b = (−1, +1, +1)` is not free data

The sum rule is stated with `Vⱼ = 3·Li₂(yⱼ) + (log yⱼ + bⱼπi)²` and a
hand-supplied `b = (−1, +1, +1)`, which reads like three fitted signs. It is
not: probe `qbeta_5two_route5_branch_data_probe` (gate G6, error `0.0` at
60 dps) found

    log yⱼ + bⱼπi = Log(−yⱼ)      (principal branch)

and the three lemmas below are the proof. `arg(−z) = arg z − π` above the real
axis, `arg z + π` below it, and `= π` on the positive real axis — so for a
cubic with one positive real root and one conjugate pair, `b` is *forced* to be
`(−1, +1, +1)` with no freedom whatsoever.

Consequence: `Vⱼ = 3·Li₂(yⱼ) + Log(−yⱼ)²`, and `Log(−z)²` is precisely the term
in the dilogarithm inversion formula `Li₂ z + Li₂ (1/z) = −π²/6 − ½·Log(−z)²`.
That is what makes the inversion route to the sum rule natural rather than
opportunistic. See bean `qou-0yqu`.
-/

/-- Above the real axis, negation *subtracts* `πi` from the principal log. -/
theorem log_neg_of_im_pos {z : ℂ} (hz : 0 < z.im) :
    Complex.log (-z) = Complex.log z - (Real.pi : ℂ) * Complex.I := by
  simp only [Complex.log, norm_neg, Complex.arg_neg_eq_arg_sub_pi_of_im_pos hz]
  push_cast
  ring

/-- `L′(z) = −½·( log(1−z)/z + log z/(1−z) )`, with the two logarithms passed in
as free variables so the lemma makes no branch choice. -/
noncomputable def rogersDeriv (a la l1a : ℂ) : ℂ := -(1 / 2) * (l1a / a + la / (1 - a))

/-- **The pentagon's `x`-derivative vanishes identically.**

The five terms are `L(x)`, `L(y)`, `L((1−x)/(1−xy))`, `L(1−xy)`,
`L((1−y)/(1−xy))`, whose `x`-derivatives carry the chain-rule factors
`1`, `0`, `(y−1)/(1−xy)²`, `−y`, `(1−y)·y/(1−xy)²`. With each composite
logarithm expanded into the five basic ones, the sum is zero — for **all**
values of the five log variables, so the identity is independent of every
branch choice. Only the five non-vanishing conditions are needed. -/
theorem pentagon_deriv_x_eq_zero (x y lx l1x ly l1y lxy : ℂ)
    (hx : x ≠ 0) (hx1 : (1 : ℂ) - x ≠ 0) (hy : y ≠ 0) (hy1 : (1 : ℂ) - y ≠ 0)
    (hxy : (1 : ℂ) - x * y ≠ 0) :
    rogersDeriv x lx l1x * 1
      + rogersDeriv y ly l1y * 0
      + rogersDeriv ((1 - x) / (1 - x * y)) (l1x - lxy) (lx + l1y - lxy)
          * ((y - 1) / (1 - x * y) ^ 2)
      + rogersDeriv (1 - x * y) lxy (lx + ly) * (-y)
      + rogersDeriv ((1 - y) / (1 - x * y)) (l1y - lxy) (ly + l1x - lxy)
          * ((1 - y) * y / (1 - x * y) ^ 2)
      = 0 := by
  unfold rogersDeriv
  -- `field_simp` normalises `x * y` to `y * x`, so it needs the non-vanishing
  -- hypothesis in that orientation too.
  have hyx : (1 : ℂ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have h3 : (1 : ℂ) - (1 - x) / (1 - x * y) = x * (1 - y) / (1 - x * y) := by
    field_simp; ring
  have h5 : (1 : ℂ) - (1 - y) / (1 - x * y) = y * (1 - x) / (1 - x * y) := by
    field_simp; ring
  rw [h3, h5]
  have hxy1 : x * (1 - y) ≠ 0 := mul_ne_zero hx hy1
  have hyx1 : y * (1 - x) ≠ 0 := mul_ne_zero hy hx1
  have hxyne : x * y ≠ 0 := mul_ne_zero hx hy
  field_simp
  ring


end FiveTwo
