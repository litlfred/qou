import QOU.Core.BraidCounit
import HeckeTemperleyLieb.DisjointBlockTraceLaw

/-!
# Cluster property: split strands carry no connected term

`QOU.Core.BraidCounit` identifies the two- and three-point connected terms `κ₂`, `κ₃` of a linear
form `ε` with braid defects of the "discard is local" move.  This file proves the **cluster
property**: if a factor sits on strands disjoint from the others and `ε` factorises across the
split, then every connected term containing it vanishes.

* `kappa2_eq_zero_of_split`, `kappa3_eq_zero_of_right_split`, `kappa3_eq_zero_of_left_split`:
  the algebra, for any linear form.
* `markov_kappa2_split`, `markov_kappa3_split`: for a `MarkovTrace` with the disjoint-block law
  (`DisjointBlockMultiplicative`; the Ocneanu colimit trace satisfies it,
  `QOU.SchurWeyl.HeckeColimitFamilyTrace.disjointBlock_ocneanuMarkovTraceAt`), `κ₂(a, b) = 0` and `κ₃(x, y, b) = 0` whenever `a, x, y ∈ H n` and
  `b` lies in the shifted subalgebra (strands `≥ n`).

Reading.  A nonzero `κ₃` therefore needs all three factors entangled: it is the genuinely
three-body term (Brunnian case: `QOU.Core.BraidCounit.kappa3_brunnian`).  Conversely a form that
is not multiplicative on split words (e.g. the convention-D master sum, PR 11669, ratio `0.1765`
on two free nucleons at the pin) has `κ₂ ≠ 0` on unlinked pairs: a connected term with no
linking, which the Markov trace does not produce.

No `sorry`; no empirical input.
-/

namespace QOU.Core.ClusterCumulant

open QOU.Core.BraidCounit QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

theorem kappa2_eq_zero_of_split (ε : A →ₗ[R] R) (a b : A) (h : ε (a * b) = ε a * ε b) :
    kappa2 ε a b = 0 := by
  unfold kappa2; rw [h]; ring

/-- `z` split off on the right: `ε(az) = ε(a)ε(z)` for `a ∈ {x, y, xy}` kills `κ₃(x, y, z)`. -/
theorem kappa3_eq_zero_of_right_split (ε : A →ₗ[R] R) (x y z : A)
    (hx : ε (x * z) = ε x * ε z) (hy : ε (y * z) = ε y * ε z)
    (hxy : ε (x * y * z) = ε (x * y) * ε z) : kappa3 ε x y z = 0 := by
  unfold kappa3; rw [hx, hy, hxy]; ring

/-- `x` split off on the left: `ε(xb) = ε(x)ε(b)` for `b ∈ {y, z, yz}` kills `κ₃(x, y, z)`. -/
theorem kappa3_eq_zero_of_left_split (ε : A →ₗ[R] R) (x y z : A)
    (hy : ε (x * y) = ε x * ε y) (hz : ε (x * z) = ε x * ε z)
    (hyz : ε (x * (y * z)) = ε x * ε (y * z)) : kappa3 ε x y z = 0 := by
  unfold kappa3; rw [hy, hz, mul_assoc, hyz]; ring

variable (T : MarkovTrace R A)

/-- **Markov trace, two bodies on disjoint strands: no connected term.** -/
theorem markov_kappa2_split (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (a : A) (ha : a ∈ T.H n) (b : A) (hb : b ∈ shifted T n) : kappa2 T.tr a b = 0 :=
  kappa2_eq_zero_of_split _ a b (hD n a ha b hb)

/-- **Markov trace, a third body on disjoint strands: no three-body term.** -/
theorem markov_kappa3_split (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (x y : A) (hx : x ∈ T.H n) (hy : y ∈ T.H n) (b : A) (hb : b ∈ shifted T n) :
    kappa3 T.tr x y b = 0 :=
  kappa3_eq_zero_of_right_split _ x y b (hD n x hx b hb) (hD n y hy b hb)
    (hD n (x * y) (Subalgebra.mul_mem _ hx hy) b hb)

end QOU.Core.ClusterCumulant
