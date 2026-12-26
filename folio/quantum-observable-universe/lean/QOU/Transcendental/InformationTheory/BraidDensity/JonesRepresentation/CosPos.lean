import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.SineAmpSelf

/-!
# cos pos

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `cos_pos`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

/-! ## The representation -/

/-- `q ^ 2` is one of the two primitive roots of unity `e^{±2πi/r}` next to one. -/
def IsRoot (r : ℕ) (q : ℂ) : Prop :=
  ∃ s : ℝ, (s = 1 ∨ s = -1) ∧ q ^ 2 = Complex.exp ((s * (2 * Real.pi / r) : ℝ) * Complex.I)

section Jones

variable {r : ℕ}

theorem cos_pos (hr : 3 ≤ r) : 0 < Real.cos (Real.pi / r) := by
  have h3 : (3 : ℝ) ≤ r := by exact_mod_cast hr
  refine Real.cos_pos_of_mem_Ioo ⟨?_, ?_⟩
  · have : 0 < Real.pi / r := div_pos Real.pi_pos (by linarith)
    linarith [Real.pi_pos]
  · exact div_lt_div_of_pos_left Real.pi_pos (by norm_num) (by linarith)

end Jones

end QOU.PathTower
