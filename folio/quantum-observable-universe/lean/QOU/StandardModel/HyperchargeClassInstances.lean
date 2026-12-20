/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.StandardModel.SecondCrossingInvariant
import QOU.StandardModel.QuarkHyperchargeFromDeterminant

/-!
# What the two hypercharge classes can hold

Preregistration: `docs/audits/2026-12-14-hypercharge-class-instances.md` (claims C1 to C4).

* `SecondCrossingInvariant S Q I3 w` fixes its witness from the data: `b·B = 2Q − (1 + a)·w`,
  so `a·w + b·B = 2Q − w` (C1). It has no instance when `Q = I3` (C2), nor on a state whose
  doubled charge is not an integer (C3).
* `HyperchargeInputs ℚ (1/2) (−1/3) (1/2)` holds (C4, non-vacuity). The determinant route
  already proves the scale is then fixed by the convention `Qℓ = −1`
  (`quark_hypercharge_of_electron_negative`).

No measured value enters.
-/

namespace QOU.StandardModel.HyperchargeClassInstances

open CategoryTheory QOU.StandardModel

universe u v

/-- **C1.** The combination `a·w + b·B` of any witness equals `2Q − w`. -/
theorem witness_eq {S : Type*} {Q I3 : S → ℚ} {w : S → ℤ} {B : S → ℤ} {a b : ℤ}
    (hI3 : ∀ X, I3 X = (w X : ℚ) / 2)
    (hQ : ∀ X, Q X = I3 X + ((a * w X + b * B X : ℤ) : ℚ) / 2) (X : S) :
    ((a * w X + b * B X : ℤ) : ℚ) = 2 * Q X - w X := by
  rw [hQ X, hI3 X]; ring

/-- **C1.** For any instance, `2Q − w` is not a function of `w`, i.e. `Q` is not. -/
theorem not_factor_Q {S : Type u} [Groupoid.{v} S] {Q I3 : S → ℚ} {w : S → ℤ}
    [inst : SecondCrossingInvariant S Q I3 w] :
    ¬ ∃ f : ℤ → ℚ, ∀ X, Q X = f (w X) := by
  obtain ⟨B, a, b, _, _, hI3, hQ, hnf⟩ := inst.exists_second_invariant
  rintro ⟨f, hf⟩
  apply hnf
  refine ⟨fun z => 2 * f z - z, fun X => ?_⟩
  rw [witness_eq hI3 hQ X, hf X]

/-- **C1, converse.** If `I3 = w/2`, `2Q − w` is an integer invariant, and `Q` does not factor
through `w`, the class holds with `a = 0`, `b = 1`, `B = 2Q − w`. -/
theorem of_charge {S : Type u} [Groupoid.{v} S] {Q I3 : S → ℚ} {w : S → ℤ}
    (hI3 : ∀ X, I3 X = (w X : ℚ) / 2) (B : S → ℤ)
    (hB : ∀ X, (B X : ℚ) = 2 * Q X - w X)
    (hinv : ∀ ⦃X X' : S⦄, (X ⟶ X') → B X = B X')
    (hnf : ¬ ∃ f : ℤ → ℚ, ∀ X, Q X = f (w X)) :
    SecondCrossingInvariant S Q I3 w where
  exists_second_invariant := by
    refine ⟨B, 0, 1, one_ne_zero, hinv, hI3, fun X => ?_, ?_⟩
    · push_cast; rw [hI3 X, hB X]; ring
    · rintro ⟨f, hf⟩
      apply hnf
      refine ⟨fun z => (f z + z) / 2, fun X => ?_⟩
      have h := hf X
      push_cast at h
      show Q X = (f (w X) + w X) / 2
      rw [← h, hB X]; ring

/-- **C2.** With `Q = I3` pointwise there is no instance. -/
theorem not_of_Q_eq_I3 {S : Type u} [Groupoid.{v} S] {Q I3 : S → ℚ} {w : S → ℤ}
    (hQI : ∀ X, Q X = I3 X) : ¬ SecondCrossingInvariant S Q I3 w := by
  intro inst
  obtain ⟨_, _, _, _, _, hI3, _, _⟩ := inst.exists_second_invariant
  exact (not_factor_Q (inst := inst)) ⟨fun z => (z : ℚ) / 2, fun X => by rw [hQI X, hI3 X]⟩

/-- **C3.** A state whose doubled charge is not an integer rules the class out. -/
theorem not_of_nonintegral {S : Type u} [Groupoid.{v} S] {Q I3 : S → ℚ} {w : S → ℤ}
    (X : S) (hX : ¬ ∃ n : ℤ, (n : ℚ) = 2 * Q X) : ¬ SecondCrossingInvariant S Q I3 w := by
  intro inst
  obtain ⟨B, a, b, _, _, hI3, hQ, _⟩ := inst.exists_second_invariant
  exact hX ⟨a * w X + b * B X + w X, by
    have h := witness_eq hI3 hQ X
    push_cast at h ⊢; linarith⟩

/-- **C3, the up quark.** `Q = 2/3` is such a state. -/
theorem not_of_up_quark {S : Type u} [Groupoid.{v} S] {Q I3 : S → ℚ} {w : S → ℤ}
    (X : S) (hX : Q X = 2 / 3) : ¬ SecondCrossingInvariant S Q I3 w := by
  refine not_of_nonintegral X ?_
  rintro ⟨n, hn⟩
  rw [hX] at hn
  have h3 : (3 * n : ℤ) = 4 := by exact_mod_cast (by linarith : (3 * n : ℚ) = 4)
  omega

open QuarkHyperchargeFromDeterminant in
/-- **C4.** Non-vacuity of the determinant route's inputs over `ℚ`. -/
instance hyperchargeInputs_rat : HyperchargeInputs (1 / 2 : ℚ) (-1 / 3) (1 / 2) where
  det_trivial := by rw [detCharge_eq]; norm_num
  half := by norm_num
  neutral_lepton := ⟨0, by simp [leptonCharge, yL, lineCharge]; norm_num⟩

open QuarkHyperchargeFromDeterminant in
/-- **C4, uniqueness** (ring-first, cleared form). Over any commutative ring, the convention
`Qℓ = −1` fixes the inputs: `2 yV = 1`, `3 yW = −1`, `2 h = 1`. -/
theorem hyperchargeInputs_unique {K : Type*} [CommRing K] {yV yW h : K}
    [hin : HyperchargeInputs yV yW h] (he : chargedLepton yV yW = -1) :
    2 * yV = 1 ∧ 3 * yW = -1 ∧ 2 * h = 1 := by
  have h6 := (quark_hypercharge_of_electron_negative (hin := hin) he).1
  have hd := hin.det_trivial
  rw [detCharge_eq] at hd
  rw [yQ_eq] at h6
  exact ⟨by linear_combination h6 - 2 * hd, by linear_combination 3 * hd - h6, hin.half⟩

end QOU.StandardModel.HyperchargeClassInstances
