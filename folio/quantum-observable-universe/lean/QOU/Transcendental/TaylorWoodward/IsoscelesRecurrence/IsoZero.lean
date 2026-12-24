/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.IsoUEq

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `iso_zero`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

variable {h : ℝ} {n : Fin 4 → Fin 4 → ℕ} {A B F : ℕ}

/-- **The first value.** -/
theorem iso_zero (hh : 0 < h) (hn : Iso n A B F) (he : Even (A + F + B)) (t1 : A ≤ B + F) (t2 : B ≤ A + F)
    (t3 : F ≤ A + B) : isoU h n 0 = (-1) ^ ((A + F + B) / 2) * Real.sinh h /
      √(Real.sinh (len h A) * Real.sinh (len h B)) := by
  have q := sixJ_of_singleTerm hh (singleTerm_zero_edge (Real.exp h + (Real.exp h)⁻¹) (isoLab_labels he t1 t2 t3)
    (show isoLab 0 A B F 0 1 = 0 from rfl))
  have l2 : isoLab 0 A B F 0 2 = A := rfl
  have l3 : isoLab 0 A B F 0 3 = B := rfl
  have l23 : isoLab 0 A B F 2 3 = F := rfl
  rw [l2, l3, l23] at q
  rw [isoU_eq hn, mul_zero, q]
  have S := Real.sinh_pos_iff.2 hh
  have a := qInt_mul_sinh h (A + 1)
  have b := qInt_mul_sinh h (B + 1)
  have pa := (qInt_qFact_pos hh A).1
  have pb := (qInt_qFact_pos hh B).1
  have ea : ((A + 1 : ℕ) : ℝ) * h = len h A := by unfold len; push_cast; ring
  have eb : ((B + 1 : ℕ) : ℝ) * h = len h B := by unfold len; push_cast; ring
  rw [ea] at a
  rw [eb] at b
  rw [← a, ← b, show ∀ x y s : ℝ, x * s * (y * s) = x * y * s ^ 2 by intros; ring,
    Real.sqrt_mul (mul_pos pa pb).le, Real.sqrt_sq S.le, mul_div_mul_right _ _ S.ne']

end

end QOU.TaylorWoodward
