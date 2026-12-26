import QOU.Transcendental.SolovayKitaev.TwoEigenvalues
import MathlibExt.ComplexSpan

/-!
# mem tangentSpace of mem span

A skew element of the complex span is a tangent direction.

One step of `TangentComplex.lean`.

Archimedean step: T3 `mem_tangentSpace_of_mem_span`
-/

namespace QOU.InformationTheory

open Complex

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡] {K : Subgroup (unitary 𝓡)}

/-- The complex span of the tangent directions. -/
noncomputable def cspan (K : Subgroup (unitary 𝓡)) : Submodule ℂ 𝓡 :=
  Submodule.span ℂ ((tangentSpace K : Submodule ℝ 𝓡) : Set 𝓡)

/-- A skew element of the complex span is a tangent direction. -/
theorem mem_tangentSpace_of_mem_span {Z : 𝓡} (h : Z ∈ cspan K) (hs : star Z = -Z) :
    Z ∈ tangentSpace K := by
  obtain ⟨X, hX, Y, hY, rfl⟩ := Submodule.mem_span_real.1 h
  have h1 := star_eq_neg_of_mem_tangentSpace hX
  have h2 := star_eq_neg_of_mem_tangentSpace hY
  rw [star_add, star_smul, h1, h2, RCLike.star_def, conj_I] at hs
  have h3 : (2 * I) • Y = 0 := by
    have := sub_eq_zero.2 hs
    calc (2 * I) • Y = (-X + -I • -Y) - -(X + I • Y) := by module
      _ = 0 := this
  rw [(eq_zero_or_eq_zero_of_smul_eq_zero h3).resolve_left (by simp), smul_zero, add_zero]
  exact hX

end QOU.InformationTheory
