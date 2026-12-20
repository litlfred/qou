import QOU.Transcendental.MassTheory.NZVolumeCritical.ImExpShapeExpPos

/-!
# `NZVolumeCritical`, step 7 of 13: `exists_nzSolution_of_isVolMax`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_nzSolution_of_isVolMax
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

open Complex in
/-- **A volume maximum gives a solution of the gluing equations.** The shapes
`z_j = (sin β_j / sin(α_j + β_j)) · e^{i α_j}` satisfy
`∏_j z_j^{A_kj} (1 − z_j)^{B_kj} = 1` for every row and lie in the upper half plane. -/
theorem exists_nzSolution_of_isVolMax {A B : Module.End ℤ (ι → ℤ)} (hS : NZSymm A B)
    {α β : ι → ℝ} (h : IsVolMax A B α β) :
    ∃ s : NeumannZagierBloch.NZSolution ℂ ι (LinearMap.toMatrix' (A : (ι → ℤ) →ₗ[ℤ] (ι → ℤ))) (LinearMap.toMatrix' (B : (ι → ℤ) →ₗ[ℤ] (ι → ℤ))), ∀ j,
      (s.w j : ℂ) = cexp (shapeExp (α j) (β j)) ∧ 0 < (s.w j : ℂ).im := by
  have hp := h.1
  refine ⟨⟨fun j => Units.mk0 _ (Complex.exp_ne_zero (shapeExp (α j) (β j))),
    fun j => Units.mk0 _ (Complex.exp_ne_zero (shapeExp' (α j) (β j))),
    fun j => exp_shapeExp' (hp j).1 (hp j).2.1 (hp j).2.2, fun k => ?_⟩,
    fun j => ⟨rfl, im_exp_shapeExp_pos (hp j).1 (hp j).2.1 (hp j).2.2⟩⟩
  ext
  simp only [Units.coe_prod, Units.val_mul, Units.val_zpow_eq_zpow_val, Units.val_mk0,
    Units.val_one]
  simp_rw [← Complex.exp_int_mul, ← Complex.exp_add, ← Complex.exp_sum]
  rw [← Complex.exp_zero]
  congr 1
  have hm := logModulus_gluing hS h k
  have hg := h.2.1 k
  have e : ∑ j, ((ent A k j : ℂ) * shapeExp (α j) (β j) + (ent B k j : ℂ) * shapeExp' (α j) (β j)) =
      ((∑ j, ((ent A k j : ℝ) * (Real.log (Real.sin (β j)) - Real.log (Real.sin (α j + β j))) +
        (ent B k j : ℝ) * (Real.log (Real.sin (α j)) - Real.log (Real.sin (α j + β j)))) : ℝ) : ℂ) +
      ((∑ j, ((ent A k j : ℝ) * α j - (ent B k j : ℝ) * β j) : ℝ) : ℂ) * I := by
    push_cast
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [shapeExp, shapeExp']
    push_cast
    ring
  simp only [toMatrix'_apply_eq_ent]
  rw [e, hm, hg]; simp

end
end QOU.Archimedean.NZVolumeCritical
