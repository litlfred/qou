import QOU.Transcendental.MathlibExt.GelfondSchneider.IteratedDerivPowMul
import Mathlib.Analysis.Complex.RemovableSingularity

/-!
# An entire function with a zero of order `r`

Archimedean step: T1 exists_factor
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

/-- If the first `r` derivatives vanish at `a`, the factor `(z - a) ^ r` splits off. -/
theorem exists_factor {f : ℂ → ℂ} (hf : Differentiable ℂ f) (a : ℂ) (r : ℕ) (h : ∀ k < r, iteratedDeriv k f a = 0) :
    ∃ g : ℂ → ℂ, Differentiable ℂ g ∧ ∀ z, f z = (z - a) ^ r * g z := by
  induction r with
  | zero => exact ⟨f, hf, fun z => by simp⟩
  | succ r ih =>
    obtain ⟨g, hg, e⟩ := ih fun k hk => h k (Nat.lt_succ_of_lt hk)
    have h0 : g a = 0 := by
      have h1 := h r (Nat.lt_succ_self r)
      rw [show f = fun z => (z - a) ^ r * g z from funext e, iteratedDeriv_pow_mul a r hg] at h1
      exact (mul_eq_zero.1 h1).resolve_left (Nat.cast_ne_zero.2 r.factorial_ne_zero)
    refine ⟨dslope g a, ?_, fun z => ?_⟩
    · have := (Complex.differentiableOn_dslope (s := Set.univ) (c := a) Filter.univ_mem).2 hg.differentiableOn
      exact differentiableOn_univ.1 this
    · have h2 := sub_smul_dslope g a z
      rw [h0, sub_zero, smul_eq_mul] at h2
      rw [e, pow_succ, mul_assoc, h2]

end MathlibExt.GelfondSchneider
