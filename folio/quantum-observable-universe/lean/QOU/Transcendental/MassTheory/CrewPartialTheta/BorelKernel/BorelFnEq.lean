import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.PolePos

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `borelFn_eq`

A step of `BorelKernel`.

Archimedean step: T2 borelFn_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The Borel transform, as a function; see `borelFn_eq` for the sum over the singular points. -/
noncomputable def borelFn (N b : ℕ) (g : ℤ → ℂ) : ℂ → ℂ :=
  kerSum (kerCoeff N g) (step N b) fun x => (1 - x) ^ ((-(5 / 2) : ℝ) : ℂ)

theorem borelFn_eq (N b : ℕ) (g : ℤ → ℂ) (p : ℂ) : borelFn N b g p =
    ∑' l : ℕ, medCoeff N g l * (3 / 2 / pole N b l) *
      (1 - p / pole N b l) ^ ((-(5 / 2) : ℝ) : ℂ) := by
  have hi : Function.Injective fun n : ℕ => n * n := fun a b h => Nat.mul_self_inj.1 h
  rw [borelFn, kerSum]
  symm
  refine Eq.trans ?_ (hi.tsum_eq ?_)
  · refine tsum_congr fun l => ?_
    have h1 : ((pole N b l : ℝ) : ℂ) = step N b * (l * l : ℕ) := by rw [pole_eq]; push_cast; ring
    simp only [kerCoeff, sq_sq, medCoeff, h1]
    rcases Nat.eq_zero_or_pos l with rfl | hl
    · simp
    rcases eq_or_ne (step N b) 0 with h0 | h0
    · simp [h0]
    have hl' : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
    have h0' : (step N b : ℂ) ≠ 0 := by exact_mod_cast h0
    have hp : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    congr 1
    push_cast
    field_simp; ring
  · intro m hm
    by_contra h
    have : m.sqrt * m.sqrt ≠ m := fun h' => h ⟨_, h'⟩
    exact hm (by simp [kerCoeff, sq, this])

end MathlibExt.PartialTheta
