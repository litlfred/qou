import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ZeroMem

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 10 of 30: `isOpen_domain`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.isOpen_domain`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

instance : IsManifold 𝓘(ℝ, E6) ∞ C.Space := by
  refine isManifold_of_contDiffOn _ _ _ ?_
  rintro _ _ ⟨g, rfl⟩ ⟨h, rfl⟩
  have hset : 𝓘(ℝ, E6).symm ⁻¹' ((C.chart g).symm.trans (C.chart h)).source ∩ Set.range 𝓘(ℝ, E6) ⊆
      C.φ.target ∩ {u | (h * g⁻¹) • C.φ.symm u ∈ C.φ.source} := by
    rintro u ⟨⟨h1, h2⟩, -⟩
    refine ⟨by simp only [chart] at h1; exact h1, ?_⟩
    have : h • g⁻¹ • C.φ.symm u ∈ C.φ.source := h2
    rwa [smul_smul] at this
  refine ((C.smooth (h * g⁻¹)).mono hset).congr fun u _ => ?_
  change C.φ (h • g⁻¹ • C.φ.symm u) = C.φ ((h * g⁻¹) • C.φ.symm u)
  rw [smul_smul]

theorem isOpen_domain (g : G) : IsOpen (C.φ.target ∩ {u | g • C.φ.symm u ∈ C.φ.source}) :=
  ((C.cont g).comp_continuousOn C.φ.continuousOn_symm).isOpen_inter_preimage C.φ.open_target
    C.φ.open_source

end ChartedAction

end QOU.Eightfold.ButruilleNK
