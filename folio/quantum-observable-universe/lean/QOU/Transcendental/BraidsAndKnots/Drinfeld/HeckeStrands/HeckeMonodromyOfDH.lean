import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands.FarStrand
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands`: `heckeMonodromy_of_DH`. Statement and proof unchanged. -/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

open QOU.MathlibExt.OcneanuTrace in
/-- **Step 2 from Drinfeld–Kohno alone.** For a Markov-trace tower over a commutative ring `R`,
with `q : Rˣ` mapped to `q = e^{iπℏ}` by `φ : R → ℂ`, whose generators are the images of the
`D_ℏ` braid generators (`BraidedMonodromy`), the step-2 class holds for any shadow `ε` lying over
`q ↦ 1`. By `heckeMonodromy_shadow_trivial` that shadow is necessarily zero when the monodromy
factors through `D_ℏ` at one fixed `ℏ`: the shadow needs the family in `ℏ`. -/
theorem heckeMonodromy_of_DH {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (T : MarkovTrace R A) (q : Rˣ) (φ : R →+* ℂ) (hφ : φ q = qV c) {B : Type*} [Ring B]
    (ε : A →+* B) [BraidedMonodromy T φ (Vd Ψ c) (gDH Ψ c)]
    (shadow_at_one : ε (algebraMap R A q) = 1) :
    QOU.Mass.HeckeMonodromy T q ε := by
  have hinv : φ ↑q⁻¹ = (qV c)⁻¹ := by rw [map_units_inv, hφ]
  refine heckeMonodromy_of_braided T q φ ε (Vd Ψ c) (gDH Ψ c) (g_isYB Ψ c) ?_ shadow_at_one
  rw [hφ, hinv]
  exact g_quad Ψ c

end QOU.KZ.Drinfeld
end
