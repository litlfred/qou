/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLMoiseGap
import QOU.Transcendental.BraidKnotOctonion.PLMoiseGap.AmbientIsotopicLinkTypeEqOfMoiseBing
import QOU.Transcendental.BraidKnotOctonion.PLScaling
import QOU.Transcendental.BraidKnotOctonion.PLScaling.PLAmbientIsotopicOfBounded

set_option autoImplicit false

/-!
# Assembly of the Moise–Bing comparison (#8902)
-/

namespace QOU.MathlibExt.PL

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Moise–Bing from relative Moise approximation with bounded displacement.** -/
theorem moiseBing_of_relMoise [FiniteDimensional ℝ E]
    (hB : ∀ L L' : PolygonalLink ℝ E, AmbientIsotopic L L' →
      ∃ (g : E ≃ₜ E) (e : Fin L.k ≃ Fin L'.k) (B : ℝ), IsPL ℝ g ∧ (∀ x, ‖g x - x‖ ≤ B) ∧
        ∀ i, ∃ φ : ℝ → ℝ, OrientedReparam φ ∧
          ∀ t, g ((L.comp i).param t) = (L'.comp (e i)).param (φ t)) :
    MoiseBing E := by
  intro L L' h
  obtain ⟨g, e, B, hPL, hb, hfin⟩ := hB L L' h
  exact PLAmbientIsotopic.of_bounded g hPL hb e hfin

end QOU.MathlibExt.PL
