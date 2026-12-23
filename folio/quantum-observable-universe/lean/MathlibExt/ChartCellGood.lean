import MathlibExt.LocalClassExtension
import MathlibExt.SubspaceExcision
import QOU.Transcendental.MathlibExt.ChartCellCover
import QOU.Transcendental.MathlibExt.ChartCellEquiv

/-!
# Cells in a chart are good

Let `h : U ≃ₜ E` be a chart of a Hausdorff space `X` onto a real inner product space of dimension
`n + 1`, with `U` open. For a cell `C` of the chart (the preimage of a compact convex set) and any
point `x ∈ C`, the restriction `H_i(X, X ∖ C) → H_i(X, X ∖ x)` is an isomorphism in every degree
(`isIso_restrict_cell`), so `C` is good (`good_cell`).

**Why.** A convex set is star-convex about each of its points, so `U ∖ C → U ∖ {x}` is a homotopy
equivalence (`MathlibExt.ChartCellEquiv.cellEquiv`), and `MathlibExt.SubspaceExcision.isIso_restrictHS`
applies. The local homology at `x` vanishes away from degree `n + 1`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ChartCellGood

open Set CategoryTheory CategoryTheory.Limits Module MathlibExt.SingularNaturality
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CompactVanishing
  MathlibExt.ChartCell MathlibExt.ChartCellNhds MathlibExt.ChartCellEquiv

variable (k : Type) [CommRing k] {X : Type} [TopologicalSpace X] [T2Space X] {U : Set X}
  {E : Type} [NormedAddCommGroup E]

omit [T2Space X] in
theorem chartCells_subset [NormedSpace ℝ E] (h : U ≃ₜ E) (C : Set X) (hC : C ∈ chartCells h) : C ⊆ U := by
  obtain ⟨S, -, -, rfl⟩ := hC
  exact cell_subset h S

omit [T2Space X] in
theorem cellEquiv_apply [NormedSpace ℝ E] (h : U ≃ₜ E) {S : Set E} {x : X} (hx : x ∈ U) {R : ℝ} (hR : 0 < R)
    (hS : StarConvex ℝ (h ⟨x, hx⟩) S) (hxS : h ⟨x, hx⟩ ∈ S)
    (hb : S ⊆ Metric.ball (h ⟨x, hx⟩) R) (y : ↥(U ∩ (cell h S)ᶜ)) :
    ((cellEquiv h hx hR hS hxS hb).toFun y : X) = y := by
  change ((h.symm (h ⟨y, y.2.1⟩) : U) : X) = y
  rw [h.symm_apply_apply]

theorem isClosed_cell [NormedSpace ℝ E] (h : U ≃ₜ E) : ∀ C ∈ chartCells h, IsClosed C := by
  rintro _ ⟨S, -, hS, rfl⟩
  rw [cell_eq_image]
  exact (hS.image (by fun_prop)).isClosed

omit [T2Space X] in
theorem inter_cell [NormedSpace ℝ E] (h : U ≃ₜ E) :
    ∀ C ∈ chartCells h, ∀ D ∈ chartCells h, C ∩ D ∈ chartCells h := by
  rintro _ ⟨S, hS, hS', rfl⟩ _ ⟨T, hT, hT', rfl⟩
  exact ⟨S ∩ T, hS.inter hT, hS'.inter hT', cell_inter h S T⟩

/-- **Restriction from a cell to any of its points is an isomorphism.** -/
theorem isIso_restrict_cell [NormedSpace ℝ E] (hU : IsOpen U) (h : U ≃ₜ E) {C : Set X}
    (hC : C ∈ chartCells h) {x : X} (hx : x ∈ C) (i : ℕ) :
    IsIso (restrictHS k (singleton_subset_iff.2 hx) i) := by
  have hcl := isClosed_cell h C hC
  obtain ⟨S, hS, hS', rfl⟩ := hC
  obtain ⟨R, hR, hb⟩ := hS'.isBounded.subset_ball_lt 0 (h ⟨x, hx.1⟩)
  exact SubspaceExcision.isIso_restrictHS k hU hcl (cell_subset h S) _
    (cellEquiv h hx.1 hR (hS.starConvex hx.2) hx.2 hb) (cellEquiv_apply h hx.1 hR _ hx.2 hb) i

variable {k} [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ}

/-- **Cells are good.** -/
theorem good_cell (hE : finrank ℝ E = n + 1) (hU : IsOpen U) (h : U ≃ₜ E) :
    ∀ C ∈ chartCells h, Good k n C := by
  intro C hC
  rcases C.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact good_empty
  · exact good_of_isIso hx (isIso_restrict_cell k hU h hC hx) fun i hi =>
      manifold_local_ne k hU (chartCells_subset h C hC hx) h hE hi.ne'

end MathlibExt.ChartCellGood

end
