/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The gauge-loop numerator `11` is the spacetime dimension `d = 4`, given a spin-one gluon

The one-loop coefficient `3 β₀ = 11 C_A − 4 T_F n_f` carries a numerator `11` that the colour
data do not fix (`CasimirBetaZeroAndFanoColourBridge.matterOnlyCounterBetaZeroSplit`). This file
isolates what it does depend on.

In the background-field heat-kernel computation the gauge field is a vector of `so(d)`, so its
fluctuation operator carries the spin term `E = F_{ab} J^{ab}`, built from the vector generators
`(J^{ab})_{ef} = δ_{ae} δ_{bf} − δ_{af} δ_{be}`. Two facts are proved here over any commutative
ring and for every `d`:

* `trace_jGen_mul`: `tr(J^{ab} J^{cd}) = 2 (δ_{ad} δ_{bc} − δ_{ac} δ_{bd})`;
* `spin_term_contraction`: for antisymmetric `F`, `tr(E²) = −4 Σ_{a,b} F_{ab}²`.

So the paramagnetic coefficient `4` does not depend on `d`. The diamagnetic part counts one per
vector component, `d`, minus two Faddeev–Popov ghosts. With the cited Seeley–DeWitt
coefficients `1/12` (curvature) and `1/2` (spin term) of `a₂` [gilkey1975, vassilevich2003],
cleared by `12`, the doubled numerator is `2N = 6·4 − (d − 2) = 26 − d`
(`twoGaugeLoopNum_vector`). Hence, under the spin-one premise, `N = 11` holds exactly when
`d = 4` (`gaugeLoopNum_eq_eleven_iff`), matching the cited spin-loop factor `12 s² − 1` at
`s = 1` only in four dimensions.

What is derived: the two trace identities. What is cited: the `a₂` coefficients `1/12, 1/2` and
the ghost count `2`. What is a premise: the gluon is the vector of `so(d)` (spin one) and
`d = 4`. Nothing here derives `d = 4`.

-- Ref: [gilkey1975] P. B. Gilkey, J. Differential Geom. 10 (1975), 601–618
-- Ref: [vassilevich2003] D. V. Vassilevich, Phys. Rep. 388 (2003), 279–360, §4.1
-- Ref: [nielsen1981] N. K. Nielsen, Am. J. Phys. 49 (1981), 1171–1178
-- Ref: [gross-wilczek1973] D. J. Gross & F. Wilczek, Phys. Rev. Lett. 30 (1973), 1343–1346
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.GaugeLoopElevenDimension

open Finset

variable {R : Type*} [CommRing R]

/-- Vector generator of `so(d)`: `(J^{ab})_{ef} = δ_{ae} δ_{bf} − δ_{af} δ_{be}`. -/
def jGen {d : ℕ} (a b e f : Fin d) : R :=
  (if a = e ∧ b = f then 1 else 0) - (if a = f ∧ b = e then 1 else 0)

/-- Kronecker delta. -/
def kd {d : ℕ} (a b : Fin d) : R := if a = b then 1 else 0

/-- `tr(J^{ab} J^{cd}) = 2 (δ_{ad} δ_{bc} − δ_{ac} δ_{bd})`, for every `d`. -/
theorem trace_jGen_mul {d : ℕ} (a b c e : Fin d) :
    (∑ x : Fin d, ∑ y : Fin d, jGen (R := R) a b x y * jGen c e y x) =
      2 * (kd a e * kd b c - kd a c * kd b e) := by
  simp only [jGen, kd, mul_sub, Finset.sum_sub_distrib, ite_and, mul_ite, mul_one, mul_zero]
  simp [Finset.sum_ite_eq]
  split_ifs <;> simp_all <;> ring

/-- The spin term `E_{xy} = Σ_{a,b} F_{ab} (J^{ab})_{xy}`. -/
def spinTerm {d : ℕ} (F : Fin d → Fin d → R) (x y : Fin d) : R :=
  ∑ a : Fin d, ∑ b : Fin d, F a b * jGen a b x y

theorem spinTerm_eq {d : ℕ} (F : Fin d → Fin d → R) (x y : Fin d) :
    spinTerm F x y = F x y - F y x := by
  simp [spinTerm, jGen, mul_sub, Finset.sum_sub_distrib, ite_and, mul_ite,
    Finset.sum_ite_eq']

/-- For antisymmetric `F`, `tr(E²) = −4 Σ_{a,b} F_{ab}²`, for every `d`: the paramagnetic
coefficient `4` does not depend on the dimension. -/
theorem spin_term_contraction {d : ℕ} (F : Fin d → Fin d → R)
    (hF : ∀ a b, F a b = - F b a) :
    (∑ x : Fin d, ∑ y : Fin d, spinTerm F x y * spinTerm F y x) =
      -4 * ∑ a : Fin d, ∑ b : Fin d, F a b ^ 2 := by
  simp only [spinTerm_eq]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [hF y x]
  ring

/-- Doubled one-loop gauge numerator from the cleared heat-kernel `a₂` (cited coefficients
`1/12` and `1/2`, cleared by `12`): `2N = 6·para − (components − ghosts)`. -/
def twoGaugeLoopNum (para comps ghosts : R) : R :=
  6 * para - (comps - ghosts)

/-- **Spin-one premise.** The gluon is the vector of `so(d)`: `d` components, paramagnetic
coefficient `4` (`spin_term_contraction`), two Faddeev–Popov ghosts. Then `2N = 26 − d`. -/
theorem twoGaugeLoopNum_vector (d : R) :
    twoGaugeLoopNum 4 d 2 = 26 - d := by
  unfold twoGaugeLoopNum; ring

/-- Given the spin-one premise, the numerator is `11` exactly when `d = 4`. -/
theorem gaugeLoopNum_eq_eleven_iff (d : R) :
    twoGaugeLoopNum 4 d 2 = 2 * 11 ↔ d = 4 := by
  rw [twoGaugeLoopNum_vector]
  constructor
  · intro h; linear_combination -h
  · intro h; rw [h]; ring

/-- At `d = 4` the doubled numerator is twice the cited spin-loop factor `12 s² − 1` at
`s = 1`. -/
theorem twoGaugeLoopNum_four :
    twoGaugeLoopNum (4 : R) 4 2 = 2 * (12 * 1 ^ 2 - 1) := by
  unfold twoGaugeLoopNum; ring

end QOU.EightfoldWay.GaugeLoopElevenDimension
