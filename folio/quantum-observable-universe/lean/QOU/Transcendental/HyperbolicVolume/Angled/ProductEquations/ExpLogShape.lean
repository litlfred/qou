import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg

/-!
# Shape parameters are the exponentials of their logarithms, and their arguments are positive

Archimedean step: T3 exp_log_shape
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ}

/-- A shape parameter lies in the upper half plane, so it is the exponential of its logarithm and has a positive argument. -/
theorem exp_log_shape (hz : IsShape z) (x : Fin n × Fin 3) :
    Complex.exp (Complex.log (z x)) = z x ∧ 0 < Complex.arg (z x) := by
  have him : 0 < (z x).im := by
    obtain ⟨i, c⟩ := x
    obtain ⟨h0, h1, h2⟩ := hz i
    obtain ⟨⟨p1, p2⟩, -⟩ := shape_triangle h0
    fin_cases c
    · exact h0
    · exact h1 ▸ p1
    · exact h2 ▸ p2
  exact ⟨Complex.exp_log fun h => him.ne' (by rw [h]; rfl),
    (Complex.arg_nonneg_iff.2 him.le).lt_of_ne fun h => him.ne' (Complex.arg_eq_zero_iff.1 h.symm).2⟩

end QOU.HyperbolicVolume.Angled
