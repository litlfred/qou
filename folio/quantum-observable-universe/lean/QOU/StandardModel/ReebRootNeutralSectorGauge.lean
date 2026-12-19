import QOU.Core.ChargeStepRootGauge

set_option autoImplicit false

/-!
# N29: what the charge step fixes does not depend on which primitive root is taken

Named choice N29 reads a root `ζ`, `ζ^Ω = 1`, of the charge step `χ_ζ` (weight `n` scaled by
`ζⁿ`). `QOU.Core.ChargeStepRootGauge` shows that two primitive `Ω`-th roots generate the same
cyclic group of steps and that the step sees a weight only modulo `Ω`. This file adds the
statement that makes the choice a gauge on everything the step is used for: the **fixed
(charge-neutral) homogeneous elements of `χ_ζ` are those of weight divisible by `Ω`, for every
primitive `Ω`-th root `ζ`** (`chargeStep_fixed_iff`). The right-hand side does not mention `ζ`,
so two primitive roots fix the same elements (`chargeStep_fixed_gauge`), and more generally two
primitive roots scale a homogeneous element by the same eigenvalue exactly when they scale every
element of that weight class identically (`chargeStep_eq_one_smul_iff`).

Base ring: any commutative ring `R`; the only extra hypothesis is `NoZeroSMulDivisors R A`
(no torsion), used to cancel a nonzero element. Primitivity is `IsPrimitiveRoot ζ Ω` on the unit.
No numerical value enters.

Literature: the Galois group of `ℚ(ζ_Ω)/ℚ` acts simply transitively on the primitive `Ω`-th roots
(Washington, *Introduction to Cyclotomic Fields*, Thm. 2.5), so any statement over `ℤ[ζ]` that
holds for one primitive root holds for all; the lemma below is the part of that principle the
corpus uses, proved without Galois theory and over any ring.

Ref: [washington1997] L. C. Washington, *Introduction to Cyclotomic Fields*, GTM 83, Thm. 2.5.
Ref: [leitner2026] `def:categorical-reeb-derivation`, `sec:introduction-named-choices` (N29).
-/

namespace QOU.StandardModel.ReebRootNeutralSectorGauge

open QOU.Core.ReebWeightGrading QOU.Core.ReebStepReadings

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- On a homogeneous element of weight `n`, the charge step is the scalar `ζⁿ`. -/
theorem chargeStep_of_mem (ζ : Rˣ) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    chargeStep 𝒜 ζ a = ((ζ ^ n : Rˣ) : R) • a := by
  rw [chargeStep, step_apply, stepMap_of_mem 𝒜 _ ha]

/-- **Neutral sector.** For a primitive `Ω`-th root `ζ` and a nonzero element `a` of weight
`n`, `χ_ζ a = a` iff `Ω ∣ n`. -/
theorem chargeStep_fixed_iff [NoZeroSMulDivisors R A] {Ω : ℕ} {ζ : Rˣ}
    (hζ : IsPrimitiveRoot ζ Ω) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) :
    chargeStep 𝒜 ζ a = a ↔ (Ω : ℤ) ∣ n := by
  rw [chargeStep_of_mem 𝒜 ζ ha, ← hζ.zpow_eq_one_iff_dvd]
  constructor
  · intro h
    have h' : (((ζ ^ n : Rˣ) : R) - 1) • a = 0 := by rw [sub_smul, one_smul, h, sub_self]
    rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h' with h'' | h''
    · exact Units.val_eq_one.mp (sub_eq_zero.mp h'')
    · exact absurd h'' ha0
  · intro h
    rw [h, Units.val_one, one_smul]

/-- **Gauge.** Two primitive `Ω`-th roots fix the same homogeneous elements. -/
theorem chargeStep_fixed_gauge [NoZeroSMulDivisors R A] {Ω : ℕ} {ζ ζ' : Rˣ}
    (hζ : IsPrimitiveRoot ζ Ω) (hζ' : IsPrimitiveRoot ζ' Ω) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    chargeStep 𝒜 ζ a = a ↔ chargeStep 𝒜 ζ' a = a := by
  by_cases ha0 : a = 0
  · subst ha0; simp
  · rw [chargeStep_fixed_iff 𝒜 hζ ha ha0, chargeStep_fixed_iff 𝒜 hζ' ha ha0]

/-- Two weights are separated by `χ_ζ` (different eigenvalues) iff they differ modulo `Ω`; the
criterion is the same for every primitive `Ω`-th root. -/
theorem chargeStep_eigen_eq_iff {Ω : ℕ} {ζ ζ' : Rˣ}
    (hζ : IsPrimitiveRoot ζ Ω) (hζ' : IsPrimitiveRoot ζ' Ω) (n m : ℤ) :
    ζ ^ n = ζ ^ m ↔ ζ' ^ n = ζ' ^ m := by
  rw [QOU.Core.ChargeStepRootGauge.zpow_eq_zpow_iff_dvd hζ,
    QOU.Core.ChargeStepRootGauge.zpow_eq_zpow_iff_dvd hζ']

/-- Restatement used in the audit: on weight `n` the step at `ζ` is the identity scalar iff it is
at `ζ'`. -/
theorem chargeStep_eq_one_smul_iff {Ω : ℕ} {ζ ζ' : Rˣ}
    (hζ : IsPrimitiveRoot ζ Ω) (hζ' : IsPrimitiveRoot ζ' Ω) (n : ℤ) :
    ζ ^ n = 1 ↔ ζ' ^ n = 1 := by
  rw [hζ.zpow_eq_one_iff_dvd, hζ'.zpow_eq_one_iff_dvd]

end QOU.StandardModel.ReebRootNeutralSectorGauge
