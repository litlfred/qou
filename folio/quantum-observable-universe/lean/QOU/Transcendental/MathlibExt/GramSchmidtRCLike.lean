import QOU.Transcendental.MathlibExt.GramSchmidtRCLike.InnerEqDot

/-!
# The Gram–Schmidt recursion over the real and the complex numbers

Over `ℝ` and `ℂ` the product `dot x y` is the inner product.  So it is definite, and the
Gram–Schmidt vectors of a linearly independent frame have invertible squared length.

* `GramCoordinates.isUnit_dot_gs`: the squared length and its invertibility.

Archimedean step: T1 `GramCoordinates.isUnit_dot_gs`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

/-- The Gram–Schmidt vectors of a linearly independent frame have unit squared length. -/
theorem isUnit_dot_gs {v : ℕ → Fin N → 𝕜} (hv : LinearIndependent 𝕜 fun j : Fin N => v j) {j : ℕ}
    (hj : j < N) : IsUnit (dot (gs v j) (gs v j)) ∧
      dot (gs v j) (gs v j) =
        (‖(WithLp.toLp 2 (gs v j) : EuclideanSpace 𝕜 (Fin N))‖ : 𝕜) ^ 2 := by
  refine ⟨StarDot.isUnit_dot_gs v (fun y hy => ?_)
    (fun e he => ⟨1, one_ne_zero, by rw [one_mul, not_not.1 (mt isUnit_iff_ne_zero.2 he)]⟩)
    fun a ha => ?_, (inner_eq_dot (WithLp.toLp 2 (gs v j)) (WithLp.toLp 2 (gs v j))).symm.trans
      (inner_self_eq_norm_sq_to_K _)⟩
  · have h₁ : ⟪(WithLp.toLp 2 y : EuclideanSpace 𝕜 (Fin N)), WithLp.toLp 2 y⟫_𝕜 = 0 :=
      (inner_eq_dot _ _).trans hy
    exact congrArg WithLp.ofLp (inner_self_eq_zero.1 h₁)
  · by_contra h
    have h₁ : v j ∈ Submodule.span 𝕜 (v '' Set.Iio j) := by
      have h₂ := Submodule.smul_mem _ a⁻¹ ha
      rwa [smul_smul, inv_mul_cancel₀ h, one_smul] at h₂
    refine hv.notMem_span_image (s := {i | (i : ℕ) < j}) (x := ⟨j, hj⟩) (lt_irrefl j) ?_
    refine Submodule.span_mono ?_ h₁
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨⟨i, hi.trans hj⟩, hi, rfl⟩

end MathlibExt.GramCoordinates
