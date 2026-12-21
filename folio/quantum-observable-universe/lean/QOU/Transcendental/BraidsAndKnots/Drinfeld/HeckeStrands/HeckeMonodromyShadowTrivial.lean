import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands.HeckeMonodromyOfDH
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands`: `heckeMonodromy_shadow_trivial`. Statement and proof unchanged. -/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

open QOU.MathlibExt.OcneanuTrace in
/-- **At fixed `ℏ` the shadow is zero.** Since `q = e^{iπℏ} ≠ 1` for transcendental `ℏ`
(`qV_sub_inv_ne_zero`), a tower whose monodromy factors through `D_ℏ` has only the zero ring as a
`q ↦ 1` shadow (`subsingleton_of_fixed_coupling`). The classical shadow is a statement about the
family over the coupling, not about one `D_ℏ`. -/
theorem heckeMonodromy_shadow_trivial {R : Type*} [CommRing R] {A : Type*} [Ring A]
    [Algebra R A] (T : MarkovTrace R A) (q : Rˣ) (φ : R →+* ℂ) (hφ : φ q = qV c) {B : Type*}
    [Ring B] (ε : A →+* B) [BraidedMonodromy T φ (Vd Ψ c) (gDH Ψ c)]
    [QOU.Mass.HeckeMonodromy T q ε] : Subsingleton B := by
  refine subsingleton_of_fixed_coupling T q φ ε (Vd Ψ c) (gDH Ψ c) ?_
  rw [hφ]
  intro h1
  apply qV_sub_inv_ne_zero c hc.out
  rw [h1, inv_one, sub_self]

end QOU.KZ.Drinfeld
end
