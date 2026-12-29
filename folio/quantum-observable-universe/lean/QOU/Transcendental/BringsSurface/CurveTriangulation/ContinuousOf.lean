import QOU.Transcendental.BringsSurface.CurveTriangulation.ContinuousAtLineDist

/-!
# Symmetries of the coordinates are continuous on the curve

Archimedean step: T3 `IsModel.continuous_of`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- A symmetry of the coordinates induces a homeomorphism of the curve; this is its continuity. -/
theorem IsModel.continuous_of [CompactSpace X] [T2Space X] (h : IsModel E) (m : (Fin 5 → ℂ) → Fin 5 → ℂ)
    (hm : Continuous m) (hm0 : ∀ v, v ≠ 0 → m v ≠ 0) (hmc : ∀ (c : ℂ) v, c ≠ 0 → ∃ d : ℂ, d ≠ 0 ∧ m (c • v) = d • m v)
    (μ : X → X) (hμ : ∀ x, ∃ c : ℂ, c ≠ 0 ∧ E (μ x) = c • m (E x)) : Continuous μ := by
  have hcont : Continuous fun p : X × X => lineDist (E p.1) (m (E p.2)) := by
    refine continuous_iff_continuousAt.2 fun ⟨x, y⟩ => ?_
    obtain ⟨f, hf, hfe⟩ := h.loc x
    obtain ⟨g, hg, hge⟩ := h.loc y
    obtain ⟨c, hc, hfc⟩ := hfe.self_of_nhds
    obtain ⟨d, hd, hgd⟩ := hge.self_of_nhds
    have f0 : f x ≠ 0 := by rw [hfc]; exact smul_ne_zero hc (h.ne x)
    have g0 : m (g y) ≠ 0 := hm0 _ (by rw [hgd]; exact smul_ne_zero hd (h.ne y))
    have hF : ContinuousAt (fun p : X × X => f p.1) (x, y) := ContinuousAt.comp (f := Prod.fst) hf continuousAt_fst
    have hG : ContinuousAt (fun p : X × X => m (g p.2)) (x, y) :=
      hm.continuousAt.comp (ContinuousAt.comp (f := Prod.snd) hg continuousAt_snd)
    refine (continuousAt_lineDist hF hG f0 g0).congr ?_
    have e1 := (continuousAt_fst (p := (x, y))).eventually hfe
    have e2 := (continuousAt_snd (p := (x, y))).eventually hge
    filter_upwards [e1, e2] with p ⟨c, hc, h1⟩ ⟨d, hd, h2⟩
    obtain ⟨e, he, h3⟩ := hmc d (E p.2) hd
    rw [h1, h2, h3, lineDist_smul hc he]
  refine continuous_iff_continuousAt.2 fun x₀ => tendsto_nhds_of_unique_mapClusterPt fun y hy => ?_
  obtain ⟨U, hU, hUy⟩ := mapClusterPt_iff_ultrafilter.1 hy
  have h2 : lineDist (E y) (m (E x₀)) = 0 := by
    have h1 : Tendsto (fun x => (μ x, x)) U (𝓝 (y, x₀)) := hUy.prodMk_nhds (tendsto_id'.2 hU)
    have h3 := (hcont.tendsto (y, x₀)).comp h1
    refine tendsto_nhds_unique (h3.congr fun x => ?_) tendsto_const_nhds
    obtain ⟨c, -, hc⟩ := hμ x
    exact (lineDist_eq_zero (h.ne _) (hm0 _ (h.ne x))).2 ⟨c, hc⟩
  obtain ⟨c, hc⟩ := (lineDist_eq_zero (h.ne y) (hm0 _ (h.ne x₀))).1 h2
  obtain ⟨d, hd, hx⟩ := hμ x₀
  refine h.inj y (μ x₀) (c / d) ?_
  rw [hx, hc, smul_smul, div_mul_cancel₀ _ hd]

end QOU.Brings.CurveChambers
