import MathlibExt.IntegralMobius
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.Algebra.Polynomial.Lifts
import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.JInvEq

/-!
# The modular invariant at quadratic points: `differentiableAt_mob`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `differentiableAt_mob`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- The Möbius map of an integral transformation. -/
def mob (M : IntMob n) (τ : ℂ) : ℂ := (M.a * τ + M.b) / (M.c * τ + M.d)

/-- A transformation of positive determinant is holomorphic on the upper half-plane and maps it to
itself. -/
theorem differentiableAt_mob (hn : 0 < n) (M : IntMob n) {τ : ℂ} (h : 0 < τ.im) :
    DifferentiableAt ℂ (mob M) τ ∧ 0 < (mob M τ).im ∧
      ∀ τ' : ℂ, IntMob.IsMob M τ τ' ↔ mob M τ = τ' := by
  have hdet := M.det
  have hd : (M.c * τ + M.d : ℂ) ≠ 0 := fun e => by
    have h1 := congrArg Complex.im e
    have h2 := congrArg Complex.re e
    simp at h1 h2
    have h3 : M.c = 0 := h1.resolve_right h.ne'
    rw [h3] at h2
    have h4 : M.d = 0 := by simpa using h2
    rw [h3, h4] at hdet
    omega
  refine ⟨DifferentiableAt.div (by fun_prop) (by fun_prop) hd, ?_, fun τ' => by
    rw [mob, div_eq_iff hd]; exact eq_comm⟩
  have e : (mob M τ).im = n * τ.im / normSq (M.c * τ + M.d) := by
    have hdR : (M.a * M.d - M.b * M.c : ℝ) = n := by exact_mod_cast hdet
    rw [mob, div_im, ← hdR]
    simp; ring
  rw [e]
  exact div_pos (mul_pos (by exact_mod_cast hn) h) (normSq_pos.2 hd)

end

end MathlibExt.SingularModuli
