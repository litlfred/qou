import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Symmetric arrays with orthonormal rows act on the square-summable sequences

Archimedean step: T2 unitary_of_orthonormal
-/

set_option autoImplicit false

namespace MathlibExt.SequenceTransform

/-- A symmetric array of real numbers with orthonormal rows is a unitary involution of `ℓ²`. -/
theorem unitary_of_orthonormal {h : ℤ → ℤ → ℝ} (hs : ∀ r s, h r s = h s r)
    (ho : ∀ r s, HasSum (fun k => h r k * h k s) (if r = s then 1 else 0)) :
    ∃ U : lp (fun _ : ℤ => ℝ) 2 ≃ₗᵢ[ℝ] lp (fun _ : ℤ => ℝ) 2,
      (∀ (c : lp (fun _ : ℤ => ℝ) 2) (k : ℤ), HasSum (fun s => h k s * c s) (U c k)) ∧ ∀ c, U (U c) = c := by
  have hmul : ∀ x y : ℝ, inner ℝ x y = x * y := fun x y => by simp [mul_comm]
  let L2 := lp (fun _ : ℤ => ℝ) 2
  have hsq : ∀ r, Summable fun k => ‖h r k‖ ^ (2 : ENNReal).toReal := fun r => by
    refine (ho r r).summable.congr fun k => ?_
    rw [hs k r]; simp [sq]
  let v : ℤ → L2 := fun r => ⟨h r, memℓp_gen (hsq r)⟩
  have hv : ∀ r k, (v r : ℤ → ℝ) k = h r k := fun _ _ => rfl
  have hin : ∀ r s, inner ℝ (v r) (v s) = if r = s then (1 : ℝ) else 0 := fun r s => by
    refine (lp.hasSum_inner (𝕜 := ℝ) (v r) (v s)).unique ?_
    refine (ho r s).congr_fun ?_
    intro k
    simp only [hv, hs k s, hmul]
  have hon : Orthonormal ℝ v := orthonormal_iff_ite.mpr hin
  let U : L2 →ₗᵢ[ℝ] L2 := hon.orthogonalFamily.linearIsometry
  have hU1 : ∀ (s : ℤ) (a : ℝ), U (lp.single 2 s a) = a • v s := fun s a => by
    have := hon.orthogonalFamily.linearIsometry_apply_single (i := s) a
    rw [LinearIsometry.toSpanSingleton_apply] at this
    exact this
  have hexp : ∀ (c : L2) (k : ℤ), U c k = inner ℝ (v k) c := fun c k => by
    have h1 : HasSum (fun s => c s • v s) (U c) := by
      have := hon.orthogonalFamily.hasSum_linearIsometry c
      simpa only [LinearIsometry.toSpanSingleton_apply] using this
    have h2 := h1.mapL (innerSL ℝ (lp.single 2 k (1 : ℝ) : L2))
    have h3 : ∀ w : L2, innerSL ℝ (lp.single 2 k (1 : ℝ) : L2) w = w k := fun w => by
      rw [innerSL_apply_apply, lp.inner_single_left]; simp
    rw [h3] at h2
    refine h2.unique ?_
    refine (lp.hasSum_inner (𝕜 := ℝ) (v k) c).congr_fun fun s => ?_
    rw [h3, lp.coeFn_smul, Pi.smul_apply, hv, hv, hs s k, hmul, smul_eq_mul, mul_comm]
  have hUv : ∀ s, U (v s) = lp.single 2 s 1 := fun s => by
    ext k
    rw [hexp, hin, lp.single_apply, Pi.single_apply]
  have hinv : ∀ c, U (U c) = c := fun c => by
    have h1 : HasSum (fun s => c s • v s) (U c) := by
      have := hon.orthogonalFamily.hasSum_linearIsometry c
      simpa only [LinearIsometry.toSpanSingleton_apply] using this
    have h2 := h1.mapL U.toContinuousLinearMap
    have h3 := lp.hasSum_single (by simp) c
    refine h2.unique (h3.congr_fun fun s => ?_)
    show U (c s • v s) = _
    rw [map_smul, hUv, ← lp.single_smul, smul_eq_mul, mul_one]
  refine ⟨LinearIsometryEquiv.ofSurjective U fun c => ⟨U c, hinv c⟩, fun c k => ?_, hinv⟩
  show HasSum _ (U c k)
  rw [hexp]
  refine (lp.hasSum_inner (𝕜 := ℝ) (v k) c).congr_fun fun s => ?_
  rw [hv, hmul]

end MathlibExt.SequenceTransform
