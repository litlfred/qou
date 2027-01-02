import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.ConnectionNatural

/-!
# Two local homotheties to a geometry differ by a local automorphism

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.IsHomothetyAt.transition`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Near `y`, the map `h` is smooth with values in `T`, multiplies the metric by `c`, and carries
`J'` to `s J`. -/
def IsHomothetyAt (g' : E → E →L[ℝ] E →L[ℝ] ℝ) (J' : E → E →L[ℝ] E) (T : Set E)
    (g : E → E →L[ℝ] E →L[ℝ] ℝ) (J : E → E →L[ℝ] E) (c s : ℝ) (h : E → E) (y : E) : Prop :=
  ∀ᶠ u in 𝓝 y, h u ∈ T ∧ ContDiffAt ℝ ∞ h u ∧
    (∀ v w, g (h u) (fderiv ℝ h u v) (fderiv ℝ h u w) = c * g' u v w) ∧
    ∀ v, fderiv ℝ h u (J' u v) = s • J (h u) (fderiv ℝ h u v)

variable {T : Set E} {g g' : E → E →L[ℝ] E →L[ℝ] ℝ} {J J' : E → E →L[ℝ] E}

/-- **Two local homotheties to a geometry differ by a local automorphism.** -/
theorem IsHomothetyAt.transition [FiniteDimensional ℝ E] {c s : ℝ} (hc : 0 < c) (hs : s ≠ 0)
    {f h : E → E} {y : E} (pos : ∀ v, v ≠ 0 → 0 < g' y v v) (hf : IsHomothetyAt g' J' T g J c s f y)
    (hh : IsHomothetyAt g' J' T g J c s h y) :
    ∃ σ, IsLocalAut T g J σ (h y) ∧ σ (h y) = f y ∧
      ∀ v, fderiv ℝ σ (h y) (fderiv ℝ h y v) = fderiv ℝ f y v := by
  haveI := FiniteDimensional.complete ℝ E
  obtain ⟨-, a1, a2, -⟩ := hh.self_of_nhds
  have inj : Function.Injective (fderiv ℝ h y : E →ₗ[ℝ] E) := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    by_contra hne
    have h1 := a2 v v
    rw [show fderiv ℝ h y v = 0 from hv, map_zero] at h1
    exact (mul_pos hc (pos v hne)).ne h1
  let L : E ≃L[ℝ] E := (LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv
  have hL : HasStrictFDerivAt h (L : E →L[ℝ] E) y := a1.hasStrictFDerivAt (by simp)
  let φ := hL.toOpenPartialHomeomorph h
  have hφy : y ∈ φ.source := hL.mem_toOpenPartialHomeomorph_source
  have hφ (u : E) : φ u = h u := rfl
  have hty : h y ∈ φ.target := φ.map_source hφy
  have ky : φ.symm (h y) = y := φ.left_inv hφy
  have ck : Tendsto φ.symm (𝓝 (h y)) (𝓝 y) := by
    simpa only [ky] using (φ.symm.continuousAt hty).tendsto
  have hinv : ∀ᶠ u in 𝓝 y, (fderiv ℝ h u).IsInvertible :=
    (a1.fderiv_right (m := ∞) (by simp)).continuousAt.eventually_mem
      (ContinuousLinearEquiv.nhds L)
  let σ : E → E := f ∘ φ.symm
  have key : ∀ᶠ u in 𝓝 (h y), h (φ.symm u) = u ∧ ContDiffAt ℝ ∞ σ u ∧
      (fderiv ℝ h (φ.symm u)).IsInvertible ∧
      ∀ v, fderiv ℝ σ u (fderiv ℝ h (φ.symm u) v) = fderiv ℝ f (φ.symm u) v := by
    filter_upwards [φ.open_target.mem_nhds hty, ck.eventually hinv, ck.eventually hh,
      ck.eventually hf] with u h1 h2 h3 h4
    have h5 : h (φ.symm u) = u := φ.right_inv h1
    obtain ⟨e, he⟩ := h2
    have h6 : ContDiffAt ℝ ∞ φ.symm u := φ.contDiffAt_symm h1 (f₀' := e)
      (by rw [he]; exact (h3.2.1.differentiableAt (by simp)).hasFDerivAt) h3.2.1
    have h7 : ContDiffAt ℝ ∞ σ u := h4.2.1.comp u h6
    refine ⟨h5, h7, ⟨e, he⟩, fun v => ?_⟩
    have h8 : HasFDerivAt (σ ∘ h) ((fderiv ℝ σ u).comp (fderiv ℝ h (φ.symm u))) (φ.symm u) :=
      HasFDerivAt.comp _ (by rw [h5]; exact (h7.differentiableAt (by simp)).hasFDerivAt)
        (h3.2.1.differentiableAt (by simp)).hasFDerivAt
    have h9 : σ ∘ h =ᶠ[𝓝 (φ.symm u)] f := by
      filter_upwards [φ.open_source.mem_nhds (φ.map_target h1)] with z hz
      exact congrArg f (φ.left_inv hz)
    exact DFunLike.congr_fun (h8.unique
      ((h4.2.1.differentiableAt (by simp)).hasFDerivAt.congr_of_eventuallyEq h9)) v
  refine ⟨σ, ?_, congrArg f ky, fun v => ?_⟩
  · filter_upwards [key, ck.eventually hh, ck.eventually hf] with u h1 h2 h3
    obtain ⟨k1, k2, ⟨e, he⟩, k3⟩ := h1
    have sur (v : E) : ∃ w, fderiv ℝ h (φ.symm u) w = v :=
      ⟨e.symm v, by rw [← he]; exact e.apply_symm_apply v⟩
    obtain ⟨l1, -, l2, l3⟩ := h2
    obtain ⟨m1, -, m2, m3⟩ := h3
    rw [k1] at l1 l2 l3
    refine ⟨l1, m1, k2, fun v w => ?_, fun v => ?_⟩
    · obtain ⟨v, rfl⟩ := sur v
      obtain ⟨w, rfl⟩ := sur w
      rw [k3, k3, l2]
      exact m2 v w
    · obtain ⟨v, rfl⟩ := sur v
      refine smul_right_injective E hs ?_
      change s • _ = s • _
      rw [← map_smul, ← l3, k3, k3]
      exact m3 v
  · have h1 := key.self_of_nhds.2.2.2 v
    rwa [ky] at h1

end MathlibExt.InvariantFrames
