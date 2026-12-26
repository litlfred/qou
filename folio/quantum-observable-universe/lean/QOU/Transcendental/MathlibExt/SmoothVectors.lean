import QOU.Transcendental.MathlibExt.SmoothVectors.LieHomConj

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra

Let `A` be a real Banach algebra and let `π` be a representation of the group `Aˣ` by continuous
linear operators of a real normed space `H`.  A vector `v` is smooth if `g ↦ π(g) v` is smooth on
the open set of units of `A`.  The smooth vectors are a submodule that is stable under `π`.  The
derivative at `1` of `g ↦ π(g) v` in the direction `x` is a smooth vector `ρ(x) v`, and `ρ` is a
representation of the Lie algebra `A`, with the commutator as bracket.  If `π` preserves an inner
product, then each `ρ(x)` is skew-adjoint.

* `SmoothVectors.smoothVectors`: the smooth vectors.
* `SmoothVectors.lieHom`: the representation of the Lie algebra.
* `SmoothVectors.lieHom_conj`: the operators `ρ(g x g⁻¹)` and `π(g) ρ(x) π(g)⁻¹` agree.
* `SmoothVectors.inner_lieHom_left`: the operators `ρ(x)` are skew-adjoint.

Archimedean step: T3 `SmoothVectors.inner_lieHom_left`
-/

namespace MathlibExt.SmoothVectors

open scoped ContDiff Topology InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

/-- **The Lie algebra acts by skew-adjoint operators.** -/
theorem inner_lieHom_left (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (x : A)
    (v w : smoothVectors π) : ⟪(lieHom π x v : H), w⟫_ℝ = -⟪(v : H), lieHom π x w⟫_ℝ := by
  have h₁ := (hasFDerivAt_orbit v.2 1).inner ℝ (hasFDerivAt_orbit w.2 1)
  have h₂ : (fun y : A => ⟪orbit π v.1 y, orbit π w.1 y⟫_ℝ) =ᶠ[𝓝 1] fun _ => ⟪(v : H), w⟫_ℝ := by
    filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with y ⟨k, hk⟩
    rw [← hk, orbit_coe, orbit_coe, hπ]
  have h₃ := DFunLike.congr_fun
    (h₁.unique ((hasFDerivAt_const (⟪(v : H), w⟫_ℝ) (1 : A)).congr_of_eventuallyEq h₂)) x
  have h₀ (u : H) : orbit π u 1 = u := by
    refine (orbit_coe π u 1).trans ?_
    rw [map_one]
    rfl
  simp only [Units.val_one, h₀, ContinuousLinearMap.comp_apply, ContinuousLinearMap.prod_apply,
    fderivInnerCLM_apply, ContinuousLinearMap.zero_apply] at h₃
  rw [coe_lieHom, coe_lieHom]
  linarith

end MathlibExt.SmoothVectors
