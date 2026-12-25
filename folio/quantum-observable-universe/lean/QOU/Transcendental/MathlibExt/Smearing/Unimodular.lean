/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.MeasureTheory.Group.ModularCharacter

/-!
# A group without characters is unimodular

Archimedean step: T3 isMulRightInvariant_of_forall_hom

On a locally compact group on which every homomorphism to `ℝ≥0` is trivial, left Haar measure is right invariant: the
modular character is such a homomorphism.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open MeasureTheory Measure
open scoped NNReal

/-- **A locally compact group without characters is unimodular.** -/
theorem isMulRightInvariant_of_forall_hom {G : Type*} [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] [LocallyCompactSpace G] [MeasurableSpace G] [BorelSpace G]
    (h : ∀ (χ : G →* ℝ≥0) (g : G), χ g = 1) (μ : MeasureTheory.Measure G) [IsHaarMeasure μ] [InnerRegular μ] :
    μ.IsMulRightInvariant :=
  ⟨fun g => by
    rw [map_right_mul_eq_modularCharacterFun_smul μ g,
      show modularCharacterFun g = 1 from h modularCharacter g, one_smul]⟩

end MathlibExt.Smearing
