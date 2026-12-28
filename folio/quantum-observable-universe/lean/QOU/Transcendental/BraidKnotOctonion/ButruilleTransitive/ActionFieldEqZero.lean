import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.FieldEventuallyZeroIff

/-!
# Step 29 of 31: `actionField_eq_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.actionField_eq_zero`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

variable (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

variable {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y)

include hact haut in
theorem actionField_eq_zero [ConnectedSpace M] {x : M} {a : V}
    (h : ∀ᶠ y in 𝓝 x, actionField G y a = 0) (y : M) : actionField G y a = 0 := by
  let Z : Set M := {x | ∀ᶠ y in 𝓝 x, actionField G y a = 0}
  have hopen : IsOpen Z := isOpen_iff_mem_nhds.mpr fun x hx => hx.eventually_nhds
  have hclosed : IsClosed Z := by
    refine isClosed_of_closure_subset fun x hx => ?_
    set F := field (chartAct G x) a with hF
    have hA := contDiffAt_chartAct (V := V) (G := G) hact x
    have ti : ContDiffAt ℝ 2 (fun u : E6 => ((0, u) : V × E6)) (chartAt E6 x x) :=
      contDiffAt_const.prodMk contDiffAt_id
    have hF2 : ContDiffAt ℝ 2 F (chartAt E6 x x) :=
      (ContDiffAt.comp (chartAt E6 x x)
        ((hA.of_le MathlibExt.three_le_infty).fderiv_right (m := 2) (by norm_num)) ti).clm_apply
        contDiffAt_const
    have c1 : Tendsto (chartAt E6 x) (𝓝 x) (𝓝 (chartAt E6 x x)) :=
      (chartAt E6 x).continuousAt (mem_chart_source E6 x)
    have h1 := c1.eventually (ti.continuousAt.eventually
      (eventually_chart (V := V) (G := G) hact x)).eventually_nhds
    have hfr : ∃ᶠ y in 𝓝 x, F =ᶠ[𝓝 (chartAt E6 x y)] 0 := by
      refine ((mem_closure_iff_frequently.mp hx).and_eventually (h1.and
        ((chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x)))).mono ?_
      rintro y ⟨k1, k2, k3⟩
      filter_upwards [((chartAt E6 x).tendsto_symm k3).eventually k1, k2] with u m1 m2
      rw [hF, field_chartAct hact m2.1 m2.2.2, m1]
      exact (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) :
        E6 →L[ℝ] E6).map_zero
    have z1 : F (chartAt E6 x x) = 0 := tendsto_nhds_unique_of_frequently_eq
      (hF2.continuousAt.tendsto.comp c1) (tendsto_const_nhds (x := (0 : E6)))
      (hfr.mono fun y hy => hy.self_of_nhds)
    have z2 : fderiv ℝ F (chartAt E6 x x) = 0 := tendsto_nhds_unique_of_frequently_eq
      ((hF2.fderiv_right (m := 1) le_rfl).continuousAt.tendsto.comp c1)
      (tendsto_const_nhds (x := (0 : E6 →L[ℝ] E6)))
      (hfr.mono fun y hy => by
        change fderiv ℝ F (chartAt E6 x y) = 0
        rw [hy.fderiv_eq]; exact fderiv_const_apply 0)
    refine (field_eventually_zero_iff hact x a).mp (field_eq_zero (hA.of_le MathlibExt.three_le_infty)
      (chartAct_zero x) ((contDiffAt_metricAt S x).of_le MathlibExt.two_le_infty)
      (Eventually.of_forall fun u v w => metricAt_symm S x u v w)
      (fun v hv => by rw [metricAt_center]; exact S.g_pos x v hv)
      (metricAt_invariant hact haut x) z1 fun v => ?_)
    rw [← fderiv_field (hA.of_le MathlibExt.two_le_infty), ← hF, z2]; rfl
  have hZ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨x, h⟩
  have : y ∈ Z := by rw [hZ]; trivial
  exact this.self_of_nhds

end QOU.Eightfold.ButruilleNK
