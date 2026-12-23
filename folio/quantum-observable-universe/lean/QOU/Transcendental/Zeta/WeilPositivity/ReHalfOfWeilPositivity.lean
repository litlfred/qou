import QOU.Transcendental.Zeta.WeilPositivity.SummableZeroMult
import QOU.Transcendental.Zeta.WeilPositivity
import QOU.Transcendental.MathlibExt.LaplaceTest.ExistsMellinEq
import QOU.Transcendental.MathlibExt.WeilForm.ExistsNegative

/-!
# Weil positivity puts the zeros on the line

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 re_half_of_weilPositivity
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Complex ComplexConjugate
open scoped ComplexOrder

/-- Under Weil positivity every zero of `ξ` lies on `Re s = 1/2`. -/
theorem re_half_of_weilPositivity (h : WeilPositivity) {ρ : ℂ} (hρ : zeroMult ρ ≠ 0) :
    ρ.re = 1 / 2 := by
  by_contra hre
  obtain ⟨F, W, ⟨φ, h1, h2, h3⟩, hW, hneg⟩ := WeilForm.exists_negative (B := 1 / 2)
    (fun ρ hρ => by
      have := re_mem_of_zeroMult_ne_zero hρ
      rw [abs_le]; constructor <;> linarith [this.1, this.2])
    summable_zeroMult hρ hre
  obtain ⟨g, hg, hgF⟩ := LaplaceTest.exists_mellin_eq h1 h2
  have hF : mellin g = F := funext fun s => by rw [hgF, h3]
  have := h g hg W (by
    have he : weilTerm g = WeilForm.term zeroMult F := by
      funext ρ; rw [weilTerm, hF]; rfl
    rw [WeilSum, he]; exact hW)
  exact absurd (Complex.le_def.mp this).1 (not_le.mpr hneg)

end QOU.Transcendental.Zeta.Weil
