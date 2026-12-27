import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.NormedSpace.HahnBanach.Extension

/-!
# A functional that is bounded on the image of a map extends

Let `L : A → B` be a linear map into a normed space and `f` a linear functional on `A` with `‖f a‖ ≤
C ‖L a‖`. Then `f = φ ∘ L` for a continuous functional `φ` on `B`: on the image of `L` it is `L a ↦
f a`, and the theorem of Hahn and Banach extends it.

Archimedean step: T3 exists_functional_of_bound

-- Ref: [kyed2008-l2-betti-coamenable] Section 4
-/

set_option autoImplicit false

namespace MathlibExt

/-- A functional bounded by the norm of the image extends to a continuous functional. -/
theorem exists_functional_of_bound {A B : Type*} [AddCommGroup A] [Module ℂ A]
    [NormedAddCommGroup B]
    [NormedSpace ℂ B] (L : A →ₗ[ℂ] B) (f : A →ₗ[ℂ] ℂ) (C : ℝ) (h : ∀ a, ‖f a‖ ≤ C * ‖L a‖) :
    ∃ φ : B →L[ℂ] ℂ, ∀ a, φ (L a) = f a := by
  have hker : LinearMap.ker L ≤ LinearMap.ker f := fun a ha => by
    have h2 := h a
    rw [LinearMap.mem_ker.1 ha, norm_zero, mul_zero] at h2
    exact norm_le_zero_iff.1 h2
  let f₀ : LinearMap.range L →ₗ[ℂ] ℂ :=
    (LinearMap.ker L).liftQ f hker ∘ₗ L.quotKerEquivRange.symm.toLinearMap
  have hf₀ : ∀ a, f₀ ⟨L a, a, rfl⟩ = f a := fun a => by
    have : L.quotKerEquivRange.symm ⟨L a, a, rfl⟩ = (LinearMap.ker L).mkQ a := by
      rw [LinearEquiv.symm_apply_eq]
      rfl
    show (LinearMap.ker L).liftQ f hker (L.quotKerEquivRange.symm ⟨L a, a, rfl⟩) = _
    rw [this]
    rfl
  let F : LinearMap.range L →L[ℂ] ℂ := f₀.mkContinuous C (by
    rintro ⟨_, a, rfl⟩
    rw [hf₀]
    exact h a)
  obtain ⟨φ, hφ, -⟩ := exists_extension_norm_eq (LinearMap.range L) F
  exact ⟨φ, fun a => (hφ ⟨L a, a, rfl⟩).trans (hf₀ a)⟩

end MathlibExt
