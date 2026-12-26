import QOU.Transcendental.MathlibExt.KhesinLinkingFreeData.HelicityEqZeroOfUnlinked

/-!
# Khesin's Theorem 2.5 is false for some linking functions

The statement `KhesinTheorem25 C A` leaves the linking number `A.lk` free. If one field has
non-zero helicity, the statement fails for some choice of it (`not_forall_setup`).

Archimedean step: T2 a field with non-zero helicity excludes the zero linking number
-/

set_option autoImplicit false

namespace MathlibExt.KhesinAsymptoticLinking

open MathlibExt.KhesinHelicityInvariance MathlibExt.KhesinHelicityInvariance.FormsCalculus
open MeasureTheory Filter Topology

noncomputable section

variable {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Ω : ℕ → Type*} [∀ k, AddCommGroup (Ω k)] [∀ k, Module ℝ (Ω k)]
  {C : FormsCalculus I M Ω}

/-- One field with non-zero helicity makes the statement false for some linking function. -/
theorem not_forall_setup [CompactSpace M] [SimplyConnectedSpace M] (A : LinkingSetup C)
    (hW : C.WellPosed) {ξ : VF I M} (hN : C.NullHomologous ξ) (hT : C.Tangent ξ) (F : Flow ξ)
    (hne : C.helicity ξ ≠ 0) : ¬ ∀ A' : LinkingSetup C, KhesinTheorem25 C A' := fun h =>
  hne (helicity_eq_zero_of_unlinked A (h A.unlinked) hW hN hT F)

end

end MathlibExt.KhesinAsymptoticLinking
