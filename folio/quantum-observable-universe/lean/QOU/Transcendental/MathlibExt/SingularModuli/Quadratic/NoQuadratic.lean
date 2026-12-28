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

/-- **The period of Bring's curve is not quadratic.** A point with `j = -25/2` satisfies no
quadratic equation over the integers: `-25/2` is not an algebraic integer. -/
theorem no_quadratic {τ : ℂ} (h : 0 < τ.im) (hj : jInv τ = -25 / 2) (x y z : ℤ)
    (e : (x : ℂ) + y * τ + z * τ ^ 2 = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have hz : z = 0 := by
    by_contra hz
    have h1 := isIntegral_jInv h hz e
    have h2 : IsIntegral ℤ (algebraMap ℚ ℂ (-25 / 2)) := by
      rw [hj] at h1; simpa using h1
    obtain ⟨k, hk⟩ := IsIntegrallyClosed.isIntegral_iff.1
      ((isIntegral_algebraMap_iff (algebraMap ℚ ℂ).injective).1 h2)
    have h3 : (2 * k : ℚ) = -25 := by
      rw [show (k : ℚ) = -25 / 2 from hk]; norm_num
    have h4 : (2 * k : ℤ) = -25 := by exact_mod_cast h3
    omega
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
