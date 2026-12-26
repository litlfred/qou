import QOU.Transcendental.MathlibExt.KhesinAsymptoticLinking

/-!
# The asymptotic linking statement needs the linking number of the manifold

`KhesinTheorem25 C A` takes the linking number `A.lk` as a free symmetric integer function of two
loops. It does not say that `A.lk` is the linking number of `M`. If the statement held for every
such function, it would hold for `lk = 0`, and then every helicity would be zero
(`helicity_eq_zero_of_unlinked`). So the statement is false for some `A` as soon as one field has
non-zero helicity (`KhesinLinkingFreeData`). A proof of Theorem 2.5 must use the actual linking number,
as `MathlibExt.ArnoldSphere.arnold_sphere_paths` does on `S³`.

Archimedean step: T2 a function with zero distance to `0` in `L¹` has integral zero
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

/-- The same volume and closing paths, with linking number zero for all loops. -/
def LinkingSetup.unlinked (A : LinkingSetup C) : LinkingSetup C :=
  { A with lk := fun _ _ => 0, lk_symm := fun _ _ => rfl }

/-- If the statement holds for the zero linking number, every helicity is zero. -/
theorem helicity_eq_zero_of_unlinked [CompactSpace M] [SimplyConnectedSpace M]
    (A : LinkingSetup C) (h : KhesinTheorem25 C A.unlinked) (hW : C.WellPosed) {ξ : VF I M}
    (hN : C.NullHomologous ξ) (hT : C.Tangent ξ) (F : Flow ξ) : C.helicity ξ = 0 := by
  obtain ⟨lam, -, -, hlim, hint⟩ := h inferInstance inferInstance hW ξ hN hT F
  have h0 : ∀ T : ℝ × ℝ, (∫ p, |lkXi F A.unlinked T p / (T.1 * T.2) - lam p|
      ∂(A.unlinked.vol.prod A.unlinked.vol)) =
      ∫ p, |lam p| ∂(A.unlinked.vol.prod A.unlinked.vol) := fun T => by
    refine integral_congr_ae (Eventually.of_forall fun p => ?_)
    simp [lkXi, LinkingSetup.unlinked]
  simp only [h0] at hlim
  have h1 := tendsto_nhds_unique hlim tendsto_const_nhds
  rw [hint]
  refine abs_eq_zero.1 (le_antisymm ?_ (abs_nonneg _))
  exact (abs_integral_le_integral_abs).trans h1.symm.le

end

end MathlibExt.KhesinAsymptoticLinking
