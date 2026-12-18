import QOU.Core.ReebStepReadings
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

set_option autoImplicit false

/-!
# QOU.Core.ChargeStepRootGauge: the root `ζ` of the charge step is a gauge

Named choice N29 reads the root `ζ`, `ζ^Ω = 1`, of the Reeb charge step `χ_ζ` (weight `n` is
multiplied by `ζⁿ`). This file shows what that choice can and cannot affect, with no use of any
numerical value:

* `chargeStep_pow`: `χ_{ζ^k}` is the `k`-th iterate of `χ_ζ`.
* `chargeStep_eq_iterate_of_coprime`: if `k` is coprime to `Ω`, then `χ_ζ` is an iterate of
  `χ_{ζ^k}`. So two primitive `Ω`-th roots related by `ζ' = ζ^k`, `gcd(k, Ω) = 1`, generate
  the same cyclic group of steps; which primitive root is used is a choice of generator, not of
  group.
* `zpow_eq_zpow_iff_dvd`: for a primitive `Ω`-th root, `ζ^n = ζ^m` iff `Ω ∣ n - m`. The step
  sees the weight only modulo `Ω`.
* `chargeStep_same_scalar`: two nonzero-weight spaces whose weights agree mod `Ω` are scaled
  by the same eigenvalue, so the step cannot separate them; the weight derivation `ξ` (which
  needs no `ζ`) does (`ReebWeightGrading.weightDeriv`).

Consequence for the register: the charge is the weight `n`, read from `ξ`, and no equation of
the corpus uses `ζ`; `Ω` enters only as a modulus on what the step can see.

Ref: [leitner2026] `def:reeb-charge-circle`, `def:categorical-reeb-derivation`.
-/

namespace QOU.Core.ChargeStepRootGauge

open QOU.Core.ReebWeightGrading QOU.Core.ReebStepReadings

section Generic

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- `χ_{ζ^k}` is the `k`-th iterate of `χ_ζ`. -/
theorem chargeStep_pow (ζ : Rˣ) (k : ℕ) (a : A) :
    chargeStep 𝒜 (ζ ^ k) a = (⇑(chargeStep 𝒜 ζ))^[k] a :=
  (step_iterate 𝒜 ζ k a).symm

/-- If `k` is coprime to `Ω` and `ζ^Ω = 1`, the step at `ζ` is an iterate of the step at `ζ^k`.
Together with `chargeStep_pow`, the two steps generate the same cyclic group. -/
theorem chargeStep_eq_iterate_of_coprime {Ω k : ℕ} (hΩ : 1 < Ω) (hk : Nat.Coprime k Ω)
    {ζ : Rˣ} (hζ : ζ ^ Ω = 1) :
    ∃ l : ℕ, ∀ a : A, chargeStep 𝒜 ζ a = (⇑(chargeStep 𝒜 (ζ ^ k)))^[l] a := by
  obtain ⟨l, -, hl⟩ := Nat.exists_mul_mod_eq_one_of_coprime hk hΩ
  refine ⟨l, fun a => ?_⟩
  rw [← chargeStep_pow, ← pow_mul, pow_eq_pow_mod _ hζ, hl, pow_one]

/-- For a primitive `Ω`-th root, equal powers means equal weights modulo `Ω`. -/
theorem zpow_eq_zpow_iff_dvd {Ω : ℕ} {ζ : Rˣ} (hζ : IsPrimitiveRoot ζ Ω) (n m : ℤ) :
    ζ ^ n = ζ ^ m ↔ (Ω : ℤ) ∣ n - m := by
  rw [← hζ.zpow_eq_one_iff_dvd, zpow_sub, mul_inv_eq_one]

/-- Weights equal modulo `Ω` are scaled by the same eigenvalue: the charge step cannot tell
them apart. -/
theorem chargeStep_same_scalar {Ω : ℕ} {ζ : Rˣ} (hζ : IsPrimitiveRoot ζ Ω) {n m : ℤ}
    (h : (Ω : ℤ) ∣ n - m) {a b : A} (ha : a ∈ 𝒜 n) (hb : b ∈ 𝒜 m) :
    ∃ c : R, chargeStep 𝒜 ζ a = c • a ∧ chargeStep 𝒜 ζ b = c • b := by
  refine ⟨((ζ ^ n : Rˣ) : R), ?_, ?_⟩
  · rw [chargeStep, step_apply, stepMap_of_mem 𝒜 _ ha]
  · rw [chargeStep, step_apply, stepMap_of_mem 𝒜 _ hb, ((zpow_eq_zpow_iff_dvd hζ n m).mpr h)]

end Generic

end QOU.Core.ChargeStepRootGauge
