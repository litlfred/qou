import QOU.Transcendental.BraidsAndKnots.Flat2D.ClmDecomp

/-!
# `Flat2D`, step 10 of 15: `isFlatOn_form`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 isFlatOn_form
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- Flatness of the two-component form reduces to the single `(1,0),(0,1)` identity. -/
theorem isFlatOn_form {fa fb : ℝ × ℝ → R} {fa' fb' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] R)}
    {D : Set (ℝ × ℝ)}
    (hfa : ∀ p ∈ D, HasFDerivAt fa (fa' p) p) (hfb : ∀ p ∈ D, HasFDerivAt fb (fb' p) p)
    (hca : ContinuousOn fa' D) (hcb : ContinuousOn fb' D)
    (hflat : ∀ p ∈ D, fb' p (1, 0) - fa' p (0, 1) = fa p * fb p - fb p * fa p) :
    IsFlatOn (form fa fb) (fun p => sR1 ∘L fa' p + sR2 ∘L fb' p) D := by
  refine ⟨fun y hy => ?_, ?_, fun y hy a b => ?_⟩
  · have h := (sR1.hasFDerivAt.comp y (hfa y hy)).add (sR2.hasFDerivAt.comp y (hfb y hy))
    rw [form_eq]
    exact h
  · exact (continuousOn_const.clm_comp hca).add (continuousOn_const.clm_comp hcb)
  · have hf := hflat y hy
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply, sR1_apply,
      sR2_apply, form_apply]
    rw [clm_decomp (fa' y) a, clm_decomp (fa' y) b, clm_decomp (fb' y) a, clm_decomp (fb' y) b]
    have e : fb' y (1, 0) = fa' y (0, 1) + (fa y * fb y - fb y * fa y) := by
      rw [← hf]; abel
    rw [e]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_sub, smul_smul]
    module

end QOU.KZ.Flat2D
