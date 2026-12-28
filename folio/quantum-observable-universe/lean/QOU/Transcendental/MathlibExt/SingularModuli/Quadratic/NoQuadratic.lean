import QOU.Transcendental.MathlibExt.SingularModuli

/-!
# The modular invariant at quadratic points: `no_quadratic`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `no_quadratic`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- **Rational values of `j` at quadratic points are integers.** A point at which `j` is a rational
number and not an integer satisfies no quadratic equation over `ℤ`. -/
theorem no_quadratic {τ : ℂ} (h : 0 < τ.im) {r : ℚ} (hr : ∀ k : ℤ, (k : ℚ) ≠ r)
    (hj : jInv τ = r) (x y z : ℤ)
    (e : (x : ℂ) + y * τ + z * τ ^ 2 = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have hz : z = 0 := by
    by_contra hz
    have h1 := isIntegral_jInv h hz e
    have h2 : IsIntegral ℤ (algebraMap ℚ ℂ r) := by
      rw [hj] at h1; simpa using h1
    obtain ⟨k, hk⟩ := IsIntegrallyClosed.isIntegral_iff.1
      ((isIntegral_algebraMap_iff (algebraMap ℚ ℂ).injective).1 h2)
    exact hr k hk
  subst hz
  have h1 := congrArg Complex.im e
  have h2 := congrArg Complex.re e
  simp at h1 h2
  have hy : y = 0 := h1.resolve_right h.ne'
  subst hy
  simp at h2
  exact ⟨h2, rfl, rfl⟩

end

end MathlibExt.SingularModuli
