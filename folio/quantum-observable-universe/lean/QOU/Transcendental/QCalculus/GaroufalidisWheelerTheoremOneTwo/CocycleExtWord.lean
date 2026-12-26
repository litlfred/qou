/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.CocycleExtMulLeftOne

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `cocycleExt_word`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `cocycleExt_word`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

/-- The extension for a product of the elements `T` and `T S T`. -/
theorem cocycleExt_word (hΩ : IsMeroCocycle Ω) (hT : Ω T = 1) (hS : CocycleExt Ω S) {m : SL(2, ℤ)}
    (hm : m ∈ Submonoid.closure ({T, T * S * T} : Set SL(2, ℤ))) : CocycleExt Ω m := by
  have eT : CocycleExt Ω T := by unfold CocycleExt; rw [hT]; exact ExtTo.one _ _
  have hTl : ∀ h, halfDom (T * h) ⊆ halfDom h := fun h => halfDom_subset fun x hx => by
    first | exact hx | simpa [SL2ZPresentation.mul_entries, ModularGroup.T, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mk, Matrix.mul_apply, Fin.sum_univ_two] using hx | (convert hx using 2 <;> simp [SL2ZPresentation.mul_entries, ModularGroup.T, Function.comp_def])
  have eL : CocycleExt Ω (T * S * T) := by
    rw [mul_assoc]
    refine CocycleExt.mul_left_one hΩ hT (hS.mul hΩ eT ?_) (hTl _)
    exact halfDom_subset fun x _ => by simp [ModularGroup.T]
  induction hm using Submonoid.closure_induction_left with
  | one => unfold CocycleExt; rw [hΩ.map_one]; exact ExtTo.one _ _
  | mul_left x hx y hy ih =>
    rcases hx with rfl | rfl
    · exact CocycleExt.mul_left_one hΩ hT ih (hTl _)
    · refine CocycleExt.mul hΩ eL ih (halfDom_subset fun x hx => ?_)
      obtain ⟨p1, p2, p3, p4, -⟩ := SL2ZPresentation.word_entries (s := S) (t := T) (MonoidHom.id _) rfl rfl hy
      have p1 : (0 : ℝ) < y 0 0 := by exact_mod_cast p1
      have p3 : (0 : ℝ) ≤ y 1 0 := by exact_mod_cast p3
      have hd : (y 0 0 : ℝ) * y 1 1 - y 0 1 * y 1 0 = 1 := by exact_mod_cast entries_det y
      have e0 : (T * S * T * y) 1 0 = y 0 0 + y 1 0 := by simp [SL2ZPresentation.mul_entries, ModularGroup.T, ModularGroup.S, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mk, Matrix.mul_apply, Fin.sum_univ_two]
      have e1 : (T * S * T * y) 1 1 = y 0 1 + y 1 1 := by simp [SL2ZPresentation.mul_entries, ModularGroup.T, ModularGroup.S, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mk, Matrix.mul_apply, Fin.sum_univ_two]
      rw [e0, e1] at hx; push_cast at hx
      by_contra hn
      push_neg at hn
      have h1 : (y 0 0 : ℝ) * (y 1 0 * x + y 1 1) = y 1 0 * (y 0 0 * x + y 0 1) + 1 := by linear_combination hd
      have h2 : 0 < (y 0 0 : ℝ) * x + y 0 1 := by linarith
      nlinarith [mul_nonneg p3 h2.le, mul_nonneg p1.le (neg_nonneg.2 hn)]

end

end MeroRing
