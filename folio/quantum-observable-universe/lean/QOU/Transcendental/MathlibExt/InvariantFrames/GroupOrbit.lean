import QOU.Transcendental.MathlibExt.ExistsMaurerCartanForm.Normed
import QOU.Transcendental.MathlibExt.InvariantFrames.CompLeft
import QOU.Transcendental.MathlibExt.InvariantFrames.Invariants
import QOU.Transcendental.MathlibExt.InvariantFrames.PullBack

/-!
# The Lie algebra of a group of automorphisms maps to the algebra of a frame

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. Let a Lie algebra `v : W → 𝔸` of
elements of an algebra be given, and let the exponentials of its elements act by local
automorphisms. Let `P x` be the image of a frame `u₀` for the element `x` of the group. If `P` is
the restriction of a smooth map near `1` in `𝔸`, then the derivative of `P` at `1` gives a map of
`W` to the algebra of `u₀` that takes the commutator to the structure functions.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_orbit_map`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology NormedSpace
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}
  {𝔸 W : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- **The Lie algebra of a group of automorphisms maps to the algebra of a frame.** -/
theorem Geometry.exists_orbit_map [FiniteDimensional ℝ E] [FiniteDimensional ℝ 𝔸]
    (G : Geometry T g J Γ) {u₀ : E × (E →L[ℝ] E)} (h₀ : u₀ ∈ frames T) (v : W →L[ℝ] 𝔸)
    (hv : Function.Injective v) (hS : ∀ a b, ∃ c, v c = v a * v b - v b * v a)
    {P : 𝔸 → E × (E →L[ℝ] E)} (hP : DifferentiableAt ℝ P 1) (P1 : P 1 = u₀)
    (act : ∀ᶠ a in 𝓝 (0 : W), ∃ σ, IsLocalAut T g J σ u₀.1 ∧
      ∀ᶠ b in 𝓝 a, lift σ (P (exp (-v a) * exp (v b))) = P (exp (v b))) :
    ∃ j : W →L[ℝ] E × (E →L[ℝ] E), (∀ a, frameField Γ u₀ (j a) = fderiv ℝ P 1 (v a)) ∧
      (∀ a, j a ∈ stab (frameField Γ) (invariants T g J) u₀) ∧
      ∀ a b c, v c = v a * v b - v b * v a →
        j c = structureFn (frameField Γ) u₀ (j a) (j b) := by
  haveI := FiniteDimensional.complete ℝ 𝔸
  obtain ⟨op, smE, inv⟩ := G.frameField_smooth
  obtain ⟨e, he⟩ := inv u₀ h₀
  obtain ⟨ϑ, sϑ, ϑ0, hϑ, mc⟩ := exists_maurerCartan_form_normed v hv hS
  let j : W →L[ℝ] E × (E →L[ℝ] E) :=
    (e.symm : E × (E →L[ℝ] E) →L[ℝ] E × (E →L[ℝ] E)).comp ((fderiv ℝ P 1).comp v)
  have hj (a : W) : frameField Γ u₀ (j a) = fderiv ℝ P 1 (v a) := by
    rw [← he]; exact e.apply_symm_apply _
  let q (a : W) : E × (E →L[ℝ] E) := P (exp (v a))
  have q0 : q 0 = u₀ := by simp only [q, map_zero, exp_zero, P1]
  have se : Differentiable ℝ (fun a => exp (v a) : W → 𝔸) := fun a =>
    ((exp_analytic (𝕂 := ℝ) (v a)).differentiableAt).comp a v.differentiableAt
  -- the derivative of the orbit
  have key : ∀ᶠ a in 𝓝 (0 : W), HasFDerivAt q ((frameField Γ (q a)).comp (j.comp (ϑ a))) a ∧
      ∀ φ ∈ invariants T g J, φ (q a) = φ u₀ := by
    filter_upwards [act] with a ha
    obtain ⟨σ, h1, h2⟩ := ha
    have m1 : exp (-v a) * exp (v a) = 1 := by
      rw [← exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (Commute.refl (v a)).neg_left (by simp [expSeries_radius_eq_top]) (by simp [expSeries_radius_eq_top]), neg_add_cancel, exp_zero]
    have h3 : lift σ u₀ = q a := by
      have := h2.self_of_nhds
      rwa [m1, P1] at this
    obtain ⟨-, h4, h5⟩ := h1.lift G h₀.2
    refine ⟨?_, fun φ hφ => by rw [← h3]; exact hφ.2 σ u₀ h1 h₀.2⟩
    have d1 : HasFDerivAt (fun b => exp (-v a) * exp (v b)) _ a :=
      (se a).hasFDerivAt.const_mul (exp (-v a))
    have d2 : HasFDerivAt P (fderiv ℝ P 1) (exp (-v a) * exp (v a)) := by
      rw [m1]; exact hP.hasFDerivAt
    have d3 : HasFDerivAt (lift σ) (fderiv ℝ (lift σ) u₀) (P (exp (-v a) * exp (v a))) := by
      rw [m1, P1]; exact (h4.differentiableAt (by simp)).hasFDerivAt
    refine ((d3.comp a (d2.comp a d1)).congr_of_eventuallyEq
      (h2.mono fun b hb => hb.symm)).congr_fderiv ?_
    ext1 h
    change fderiv ℝ (lift σ) u₀ (fderiv ℝ P 1
      (exp (-v a) * fderiv ℝ (fun b => exp (v b)) a h)) = frameField Γ (q a) (j (ϑ a h))
    rw [← hϑ, ← hj, ← h3, h5]
  refine ⟨j, hj, fun a φ hφ => ?_, fun a b c hc => ?_⟩
  · have d1 : HasFDerivAt φ (fderiv ℝ φ u₀) (q 0) := by
      rw [q0]; exact ((hφ.1.contDiffAt (op.mem_nhds h₀)).differentiableAt (by simp)).hasFDerivAt
    have d2 := (d1.comp (0 : W) key.self_of_nhds.1).unique
      ((hasFDerivAt_const (φ u₀) 0).congr_of_eventuallyEq (key.mono fun b hb => hb.2 φ hφ))
    have d3 := DFunLike.congr_fun d2 a
    rw [q0, ϑ0] at d3
    exact d3
  · have hE : DifferentiableAt ℝ (frameField Γ) (q 0) := by
      rw [q0]; exact (smE.contDiffAt (op.mem_nhds h₀)).differentiableAt (by simp)
    obtain ⟨sj, dj⟩ := comp_left_smooth j sϑ
    have h1 := structure_equation (key.mono fun a ha => ha.1) hE
      (sj.differentiable (by simp) 0)
      (by rw [q0]; exact inv u₀ h₀) a b
    rw [dj, dj, ← map_sub, q0, ϑ0] at h1
    have h3 : fderiv ℝ ϑ 0 a b - fderiv ℝ ϑ 0 b a = -c := hv (by
      rw [mc, ϑ0, map_neg, hc]; rfl)
    rw [h3, map_neg] at h1
    exact neg_injective h1

end MathlibExt.InvariantFrames
