import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ExtG

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 16 of 30: `exists_dChartSymm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.exists_dChartSymm`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

/-- The inverse chart at `x` moves the coframe `Θ` by an element of the stabiliser. -/
theorem exists_dChartSymm (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) :
    ∃ h : G, h • C.o = C.o ∧
      dChartSymm x u = (fderiv ℝ (C.move h) 0).comp (D.Θ u) := by
  set y := (chartAt E6 x).symm u with hy
  have hy' : C.sec x • (C.φ.symm u : C.Space) = y := (C.chartAt_symm_apply x u).symm
  set h := (C.sec y)⁻¹ * C.sec x * D.σ u with hh
  have h0 : h • C.o = C.o := by
    rw [hh, mul_smul, D.hσ u hu, mul_smul]
    change (C.sec y)⁻¹ • C.sec x • (C.φ.symm u : C.Space) = C.base
    rw [hy']; erw [C.sec_inv_smul]
  refine ⟨h, h0, ?_⟩
  have e1 : dChartSymm x u = fderiv ℝ (C.move ((C.sec y)⁻¹ * C.sec x)) u :=
    (C.hasMFDerivAt_symm x hu).mfderiv
  have e2 : (D.σ u)⁻¹ • C.φ.symm u = C.o := by rw [inv_smul_eq_iff, D.hσ u hu]
  have e3 : C.move (D.σ u)⁻¹ u = 0 := by rw [ChartedAction.move, e2, C.zero]
  have h1 : h • C.φ.symm 0 ∈ C.φ.source := by rw [C.symm_zero, h0]; exact C.mem
  have h2 : HasFDerivAt (C.move h) (fderiv ℝ (C.move h) 0) (C.move (D.σ u)⁻¹ u) := by
    rw [e3]
    exact ((C.contDiffAt_move C.zero_mem h1).differentiableAt (by simp)).hasFDerivAt
  have h3 := h2.comp u (D.hΘ u hu)
  rw [e1]
  refine (h3.congr_of_eventuallyEq ?_).fderiv
  have ho : u ∈ C.φ.target ∩ {u' | (D.σ u)⁻¹ • C.φ.symm u' ∈ C.φ.source} :=
    ⟨hu, by rw [Set.mem_setOf_eq, e2]; exact C.mem⟩
  filter_upwards [(C.isOpen_domain (D.σ u)⁻¹).mem_nhds ho] with u' hu'
  change C.φ _ = C.φ (h • C.φ.symm (C.φ ((D.σ u)⁻¹ • C.φ.symm u')))
  rw [C.φ.left_inv hu'.2, smul_smul, hh, mul_inv_cancel_right]

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
