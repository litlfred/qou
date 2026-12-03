import QOU.Core.ReebWeightGrading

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

end Generic

section Ordered

variable {R A : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- A number above one has no nonzero integer power equal to one. -/
theorem zpow_ne_one_of_one_lt {x : R} (hx : 1 < x) {k : ℤ} (hk : k ≠ 0) : x ^ k ≠ 1 := by
  intro h1
  rcases lt_or_gt_of_ne hk with hneg | hpos
  · have := zpow_lt_one_of_neg₀ hx hneg
    rw [h1] at this
    exact lt_irrefl _ this
  · have := one_lt_zpow₀ hx hpos
    rw [h1] at this
    exact lt_irrefl _ this

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem val_zpow_eq_one_of_step_periodic [NoZeroSMulDivisors R A] (u : Rˣ) {n : ℤ} {a : A}
    (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hper : (⇑(step 𝒜 u))^[Ω] a = a) :
    (u : R) ^ ((Ω : ℤ) * n) = 1 := by
  have h := zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper
  rw [zpow_mul, zpow_natCast]
  simpa only [Units.val_zpow_eq_zpow_val, Units.val_pow_eq_pow_val] using h

/-- **A dilation step is never periodic on a charged sector.** Over an ordered field, if
`1 < u`, the weight `n` is nonzero and `Ω ≠ 0`, then `Ω` applications of `φ_u` move every
nonzero element of weight `n`. -/
theorem step_not_periodic_of_one_lt [NoZeroSMulDivisors R A] (u : Rˣ) (hu : 1 < (u : R))
    {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hΩ : Ω ≠ 0) :
    (⇑(step 𝒜 u))^[Ω] a ≠ a := fun hper =>
  zpow_ne_one_of_one_lt hu (mul_ne_zero (by exact_mod_cast hΩ) hn)
    (val_zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper)

/-- The same for a contracting step, `0 < u < 1`. -/
theorem step_not_periodic_of_lt_one [NoZeroSMulDivisors R A] (u : Rˣ) (hu0 : 0 < (u : R))
    (hu : (u : R) < 1) {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ}
    (hΩ : Ω ≠ 0) : (⇑(step 𝒜 u))^[Ω] a ≠ a := fun hper => by
  have h1 := val_zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper
  have hk : (Ω : ℤ) * n ≠ 0 := mul_ne_zero (by exact_mod_cast hΩ) hn
  apply zpow_ne_one_of_one_lt ((one_lt_inv₀ hu0).mpr hu) hk
  rw [inv_zpow, h1, inv_one]

/-- **The thermal step is never periodic on a charged sector** when `1 < q`: the thermal
circle and the charge circle are different steps. -/
theorem thermalStep_not_periodic [NoZeroSMulDivisors R A] (q : Rˣ) (hq : 1 < (q : R))
    {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hΩ : Ω ≠ 0) :
    (⇑(thermalStep 𝒜 q))^[Ω] a ≠ a := by
  have hq0 : (0 : R) < q := lt_trans zero_lt_one hq
  have hval : (((q ^ 2)⁻¹ : Rˣ) : R) = ((q : R) ^ 2)⁻¹ := by
    rw [Units.val_inv_eq_inv_val, Units.val_pow_eq_pow_val]
  apply step_not_periodic_of_lt_one 𝒜 _ ?_ ?_ hn ha ha0 hΩ
  · rw [hval]; exact inv_pos.mpr (pow_pos hq0 2)
  · rw [hval]; exact inv_lt_one_of_one_lt₀ (one_lt_pow₀ hq two_ne_zero)

end Ordered

end QOU.Core.ReebStepReadings
