import QOU.Core.ReebWeightGrading
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.ReebStepReadings

Two readings of the Reeb step sit in the corpus: the Reeb circle as the charge (EM) circle,
and the Reeb step as the time step. On the grading form of `def:categorical-reeb-derivation`
(`QOU.Core.ReebWeightGrading`) both are the step `φ_u` (multiply weight `n` by `uⁿ`) for one
weight derivation `ξ`; they differ only in the unit `u`, which the grading does not supply.

This file proves the following about that choice, and names the two readings as `chargeStep`
(`def:reeb-charge-circle`) and `thermalStep` (`def:reeb-thermal-circle`). None uses a numerical
value of `q`.

* `step_comm`: any two steps commute, so both readings can live on one algebra.
* `zpow_eq_one_of_step_periodic`: a step that returns a nonzero weight-`n` element to itself
  after `Ω` applications has `(u ^ Ω) ^ n = 1`. Periodicity on a charged element forces `u`
  to have finite order there.
* `step_not_periodic_of_one_lt`, `step_not_periodic_of_lt_one`: over an ordered field, a step
  with `1 < u`, or `0 < u < 1`, is never periodic on a nonzero element of nonzero weight.
* `chargeStep_periodic`, `thermalStep_not_periodic`, `thermalStep_chargeStep_comm`: the charge
  step of finite order is periodic, the thermal step `φ_{q⁻²}` (`1 < q`) is not, and they commute.

So on a charged sector the periodic reading and the `u = q > 1` reading are different steps.
They share `ξ`, and with it the weight `n` (the charge label in the EM reading). The weight
derivation is one generator; a cross term between two independent circles would need a second,
independent grading, which this setting does not have.

Ref: [leitner2026] `def:categorical-reeb-derivation`, `rem:reeb-u1-five-roles`.
-/

set_option autoImplicit false

namespace QOU.Core.ReebStepReadings

open QOU.Core.ReebWeightGrading

section Generic

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- Iterating a step `k` times is the step for `u ^ k`. -/
theorem step_iterate (u : Rˣ) (k : ℕ) (a : A) :
    (⇑(step 𝒜 u))^[k] a = step 𝒜 (u ^ k) a := by
  induction k with
  | zero => simp [step_one_unit]
  | succ k ih => rw [Function.iterate_succ_apply', ih, step_comp, ← pow_succ']

/-- Any two Reeb steps commute. -/
theorem step_comm (u v : Rˣ) (a : A) :
    step 𝒜 u (step 𝒜 v a) = step 𝒜 v (step 𝒜 u a) := by
  rw [step_comp, step_comp, mul_comm]

/-- **Periodicity forces finite order on the charge.** If `Ω` applications of `φ_u` fix a
nonzero element of weight `n`, then `(u ^ Ω) ^ n = 1`. -/
theorem zpow_eq_one_of_step_periodic [NoZeroSMulDivisors R A] (u : Rˣ) {n : ℤ} {a : A}
    (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hper : (⇑(step 𝒜 u))^[Ω] a = a) :
    ((((u ^ Ω) ^ n : Rˣ)) : R) = 1 := by
  rw [step_iterate, step_apply, stepMap_of_mem 𝒜 _ ha] at hper
  have h : (((((u ^ Ω) ^ n : Rˣ)) : R) - 1) • a = 0 := by
    rw [sub_smul, one_smul, hper, sub_self]
  rcases smul_eq_zero.mp h with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h ha0

/-- The **charge step** for a unit `ζ`: the Reeb step at `ζ`. On the charge circle
(`def:reeb-charge-circle`) `ζ` has finite order. -/
def chargeStep (ζ : Rˣ) : A →ₐ[R] A := step 𝒜 ζ

/-- A charge step of order `Ω` returns every element after `Ω` applications. -/
theorem chargeStep_periodic (ζ : Rˣ) {Ω : ℕ} (hζ : ζ ^ Ω = 1) (a : A) :
    (⇑(chargeStep 𝒜 ζ))^[Ω] a = a :=
  step_iterate_eq_id 𝒜 ζ hζ a

/-- The **thermal step** for a unit `q`: the Reeb step at `q⁻²`, which on `O_q(SU(2))` is the
modular automorphism of the Haar state (`def:reeb-thermal-circle`). -/
def thermalStep (q : Rˣ) : A →ₐ[R] A := step 𝒜 (q ^ 2)⁻¹

theorem thermalStep_of_mem (q : Rˣ) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    thermalStep 𝒜 q a = ((((q ^ 2)⁻¹ ^ n : Rˣ)) : R) • a := by
  rw [thermalStep, step_apply, stepMap_of_mem 𝒜 _ ha]

/-- Thermal and charge steps commute. -/
theorem thermalStep_chargeStep_comm (q ζ : Rˣ) (a : A) :
    thermalStep 𝒜 q (chargeStep 𝒜 ζ a) = chargeStep 𝒜 ζ (thermalStep 𝒜 q a) :=
  step_comm 𝒜 _ _ a

/-! ### Thermal (Wick) step: weight `−1`, iterates, and the chart coordinate

Used by `QOU.Observations.CoulombReebReturn`.  The thermal step multiplies Reeb weight `−1` by
`q²`; a bar image `ā = q² a` of such an element is its thermal step; the thermal step iterated
`j` times is the step at `q^{-2j}` and undoes the step up at `q²`; and the chart coordinate
`Z = y x⁻¹` (doubled weight `−2`) is moved by `q²` by the step at `q⁻¹` per doubled unit. -/

/-- The thermal step multiplies Reeb weight `−1` by `q²`. -/
theorem thermalStep_weight_neg_one {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {a : A} (ha : a ∈ 𝒜 (-1)) :
    thermalStep 𝒜 qU a = ((qU : R) ^ 2) • a := by
  rw [thermalStep_of_mem 𝒜 qU ha]
  congr 1
  simp [zpow_neg, zpow_one, inv_inv]

/-- **The Wick return is one thermal step of the Reeb return.**  If a Reeb-weight `−1` element
`a` has bar image `ā = q² a` (as `α` has, `alpha_bar_eq`), then `ā = σ_q a`. -/
theorem wick_return_eq_thermal {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {a abar : A} (ha : a ∈ 𝒜 (-1))
    (hbar : abar = ((qU : R) ^ 2) • a) : abar = thermalStep 𝒜 qU a := by
  rw [thermalStep_weight_neg_one 𝒜 qU ha, hbar]

theorem thermalStep_iterate {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) (j : ℕ) (a : A) :
    (⇑(thermalStep 𝒜 qU))^[j] a = step 𝒜 ((qU ^ 2)⁻¹ ^ j) a :=
  step_iterate 𝒜 _ j a

theorem thermalStep_up_cancel {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) (a : A) :
    thermalStep 𝒜 qU (step 𝒜 (qU ^ 2) a) = a := by
  rw [thermalStep, step_comp, inv_mul_cancel,
    step_one_unit]

theorem chart_coordinate_thermal {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {y xinv : A}
    (hy : y ∈ 𝒜 (-1)) (hx : xinv ∈ 𝒜 (-1)) :
    step 𝒜 qU⁻¹ (y * xinv) = ((qU : R) ^ 2) • (y * xinv) := by
  have hZ : y * xinv ∈ 𝒜 (-2) := by
    have := SetLike.GradedMul.mul_mem hy hx
    simpa using this
  rw [step_apply, stepMap_of_mem 𝒜 _ hZ]
  congr 1

end Generic

section Ordered

variable {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]
  [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- A unit above one has no nonzero integer power equal to one. -/
theorem zpow_ne_one_of_one_lt {x : Rˣ} (hx : 1 < (x : R)) {k : ℤ} (hk : k ≠ 0) : x ^ k ≠ 1 := by
  have hnat : ∀ m : ℕ, m ≠ 0 → x ^ m ≠ 1 := fun m hm h1 => by
    have h := one_lt_pow₀ hx hm
    rw [← Units.val_pow_eq_pow_val, h1, Units.val_one] at h
    exact lt_irrefl _ h
  intro h1
  rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
  · exact hnat m (by exact_mod_cast hk) (by simpa only [zpow_natCast] using h1)
  · refine hnat m (by intro hm; exact hk (by simp [hm])) ?_
    rw [zpow_neg, zpow_natCast, inv_eq_one] at h1
    exact h1

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem val_zpow_eq_one_of_step_periodic [NoZeroSMulDivisors R A] (u : Rˣ) {n : ℤ} {a : A}
    (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hper : (⇑(step 𝒜 u))^[Ω] a = a) :
    u ^ ((Ω : ℤ) * n) = 1 := by
  have h := zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper
  rw [zpow_mul, zpow_natCast]
  exact Units.val_eq_one.mp h

/-- **A dilation step is never periodic on a charged sector.** Over a strictly ordered
commutative ring, if `1 < u`, the weight `n` is nonzero and `Ω ≠ 0`, then `Ω` applications of
`φ_u` move every nonzero element of weight `n`. -/
theorem step_not_periodic_of_one_lt [NoZeroSMulDivisors R A] (u : Rˣ) (hu : 1 < (u : R))
    {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hΩ : Ω ≠ 0) :
    (⇑(step 𝒜 u))^[Ω] a ≠ a := fun hper =>
  zpow_ne_one_of_one_lt hu (mul_ne_zero (by exact_mod_cast hΩ) hn)
    (val_zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper)

/-- The inverse of a unit in `(0, 1)` is above one. -/
theorem one_lt_val_inv {u : Rˣ} (hu0 : 0 < (u : R)) (hu : (u : R) < 1) :
    1 < ((u⁻¹ : Rˣ) : R) := by
  have hm : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have hv0 : 0 < ((u⁻¹ : Rˣ) : R) := by
    by_contra h
    push_neg at h
    have : (u : R) * ((u⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu0.le h
    linarith
  by_contra h
  push_neg at h
  have : (u : R) * ((u⁻¹ : Rˣ) : R) < 1 := by nlinarith
  linarith

/-- The same for a contracting step, `0 < u < 1`. -/
theorem step_not_periodic_of_lt_one [NoZeroSMulDivisors R A] (u : Rˣ) (hu0 : 0 < (u : R))
    (hu : (u : R) < 1) {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ}
    (hΩ : Ω ≠ 0) : (⇑(step 𝒜 u))^[Ω] a ≠ a := fun hper => by
  have h1 := val_zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper
  have hk : (Ω : ℤ) * n ≠ 0 := mul_ne_zero (by exact_mod_cast hΩ) hn
  apply zpow_ne_one_of_one_lt (one_lt_val_inv hu0 hu) hk
  rw [inv_zpow, h1, inv_one]

/-- **The thermal step is never periodic on a charged sector** when `1 < q`: the thermal
circle and the charge circle are different steps. -/
theorem thermalStep_not_periodic [NoZeroSMulDivisors R A] (q : Rˣ) (hq : 1 < (q : R))
    {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hΩ : Ω ≠ 0) :
    (⇑(thermalStep 𝒜 q))^[Ω] a ≠ a := by
  have hq2 : 1 < ((q ^ 2 : Rˣ) : R) := by
    rw [Units.val_pow_eq_pow_val]; exact one_lt_pow₀ hq two_ne_zero
  have hq20 : 0 < ((q ^ 2 : Rˣ) : R) := lt_trans zero_lt_one hq2
  have hm : ((q ^ 2 : Rˣ) : R) * (((q ^ 2)⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  have hi0 : 0 < (((q ^ 2)⁻¹ : Rˣ) : R) := by
    by_contra h
    push_neg at h
    have : ((q ^ 2 : Rˣ) : R) * (((q ^ 2)⁻¹ : Rˣ) : R) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq20.le h
    linarith
  apply step_not_periodic_of_lt_one 𝒜 _ hi0 ?_ hn ha ha0 hΩ
  by_contra h
  push_neg at h
  have : ((q ^ 2 : Rˣ) : R) * 1 < ((q ^ 2 : Rˣ) : R) * (((q ^ 2)⁻¹ : Rˣ) : R) := by nlinarith
  linarith

end Ordered

end QOU.Core.ReebStepReadings
