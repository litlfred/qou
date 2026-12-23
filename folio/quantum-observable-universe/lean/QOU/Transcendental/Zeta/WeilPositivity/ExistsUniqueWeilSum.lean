import QOU.Transcendental.Zeta.WeilPositivity.SummableZeroMult
import QOU.Transcendental.Zeta.WeilPositivity
import QOU.Transcendental.MathlibExt.WeilForm.SummableTerm
import QOU.Transcendental.MathlibExt.LaplaceTest.IsLaplaceMellin

/-!
# Weil's functional is defined on every test function

The sum over the zeros converges for every smooth `g` with compact support in `(0, ∞)`, so
`WeilPositivity` is a condition on all of them.

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 existsUnique_weilSum
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

/-- For every test function `g` the zero side of Weil's functional has exactly one value. -/
theorem existsUnique_weilSum {g : ℝ → ℂ} (hg : IsWeilTest g) : ∃! W : ℂ, WeilSum g W := by
  have h : Summable (weilTerm g) := WeilForm.summable_term (B := 1 / 2)
    (fun ρ hρ => by
      have := re_mem_of_zeroMult_ne_zero hρ
      rw [abs_le]; constructor <;> linarith [this.1, this.2])
    summable_zeroMult (LaplaceTest.isLaplace_mellin hg.1 hg.2.1 hg.2.2)
  exact ⟨_, h.hasSum, fun _ hW => hW.unique h.hasSum⟩

end QOU.Transcendental.Zeta.Weil
