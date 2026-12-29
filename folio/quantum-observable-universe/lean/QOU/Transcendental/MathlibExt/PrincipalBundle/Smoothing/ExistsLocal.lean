import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing.Twisted

/-!
# Smoothing near one point

Archimedean step: T3 exists_local
-/

set_option autoImplicit false

namespace LieSmoothing

open Set Topology Filter Manifold
open scoped ContDiff

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  [IsManifold IM ∞ M] [T2Space M]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [I.Boundaryless] [TopologicalSpace G] [ChartedSpace H G] [Group G]
  {n : ℕ∞} [LieGroup I n G]

/-- The step near one point: there is a neighbourhood `t` of `x₀` such that every `g` close to `1`
can be changed, by as little as wanted and only inside `O`, to satisfy the condition on `t`. -/
theorem exists_local [SigmaCompactSpace M] (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) {O : Set M} (hO : IsOpen O) {x₀ : M} (h₀ : x₀ ∈ O) :
    ∃ t ∈ 𝓝 x₀, ∀ N ∈ 𝓝 (1 : G), ∃ N' ∈ 𝓝 (1 : G), ∀ g : M → G, Continuous g →
      (∀ x, g x ∈ N') → ∃ g' : M → G, Continuous g' ∧ (∀ x, g' x ∈ N) ∧ (∀ x ∉ O, g' x = g x) ∧
        (∀ x, S g x → S g' x) ∧ ∀ x ∈ t, S g' x := by
  obtain ⟨V, hV, hxV, k, ck, hk⟩ := hS x₀
  set φ := extChartAt I (1 : G) with hφ
  have hso : IsOpen φ.source := isOpen_extChartAt_source 1
  have hto : IsOpen φ.target := isOpen_extChartAt_target 1
  have hsφ : φ.source = (chartAt H (1 : G)).source := extChartAt_source I 1
  -- neighbourhoods `N₀`, `W₁` of `1` with `N₀ W₁` in the chart
  have hmul : (fun p : G × G => p.1 * p.2) ⁻¹' φ.source ∈ 𝓝 ((1 : G), (1 : G)) :=
    continuous_mul.continuousAt.preimage_mem_nhds
      (by simpa using hso.mem_nhds (mem_extChartAt_source (I := I) (1 : G)))
  obtain ⟨N₀, hN₀, W₁, hW₁, hNW⟩ := mem_nhds_prod_iff.1 hmul
  -- a bump function at `x₀`, supported where `k k(x₀)⁻¹` lies in `W₁`
  have hkc : ContinuousAt (fun y => k y * (k x₀)⁻¹) x₀ :=
    (ck.continuousAt (hV.mem_nhds hxV)).mul continuousAt_const
  have hU : V ∩ O ∩ {y | k y * (k x₀)⁻¹ ∈ W₁} ∈ 𝓝 x₀ :=
    inter_mem (inter_mem (hV.mem_nhds hxV) (hO.mem_nhds h₀))
      (hkc.preimage_mem_nhds (by simpa using hW₁))
  obtain ⟨b, -, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := IM) x₀).mem_iff.1 hU
  have hbV : tsupport b ⊆ V := fun y hy => (hb hy).1.1
  refine ⟨interior {y | b y = 1}, interior_mem_nhds.2 b.eventuallyEq_one, fun N hN => ?_⟩
  obtain ⟨N₁, hN₁, N₂, hN₂, hNN⟩ := mem_nhds_prod_iff.1
    (continuous_mul.continuousAt.preimage_mem_nhds
      (by simpa using hN) : (fun p : G × G => p.1 * p.2) ⁻¹' N ∈ 𝓝 ((1 : G), (1 : G)))
  refine ⟨N₀ ∩ N₂, inter_mem hN₀ hN₂, fun g cg hg => ?_⟩
  -- the map in the chart
  set w : M → G := fun y => g y * k y * (k x₀)⁻¹ with hw
  have hws : ∀ y ∈ tsupport b, w y ∈ φ.source := fun y hy => by
    have := @hNW (g y, k y * (k x₀)⁻¹) ⟨(hg y).1, (hb hy).2⟩
    simpa [hw, mul_assoc] using this
  have cw : ∀ y ∈ tsupport b, ContinuousAt w y := fun y hy =>
    (cg.continuousAt.mul (ck.continuousAt (hV.mem_nhds (hbV hy)))).mul continuousAt_const
  set h : M → E := fun y => φ (w y) with hh
  have ch : ∀ y ∈ tsupport b, ContinuousAt h y := fun y hy =>
    (continuousAt_extChartAt' (hsφ ▸ hws y hy)).comp (cw y hy)
  have hht : ∀ y ∈ tsupport b, h y ∈ φ.target := fun y hy => φ.map_source (hws y hy)
  have cφs : ∀ z ∈ φ.target, ContinuousAt φ.symm z := fun z hz =>
    (continuousOn_extChartAt_symm (1 : G)).continuousAt (hto.mem_nhds hz)
  -- a uniform tolerance on the compact set `h (tsupport b)`
  have hcpt : IsCompact (h '' tsupport b) :=
    b.hasCompactSupport.isCompact.image_of_continuousOn fun y hy => (ch y hy).continuousWithinAt
  have hunif : ∀ᶠ d in 𝓝 (0 : E), ∀ z ∈ h '' tsupport b,
      z + d ∈ φ.target ∧ φ.symm (z + d) * (φ.symm z)⁻¹ ∈ N₁ := by
    refine hcpt.eventually_forall_of_forall_eventually ?_
    rintro _ ⟨y, hy, rfl⟩
    have c1 : ContinuousAt (fun p : E × E => p.2 + p.1) (0, h y) := by fun_prop
    have m1 : (fun p : E × E => p.2 + p.1) (0, h y) ∈ φ.target := by simpa using hht y hy
    refine Filter.Eventually.and (c1.preimage_mem_nhds (hto.mem_nhds m1)) ?_
    have c2 : ContinuousAt (fun p : E × E => φ.symm (p.2 + p.1) * (φ.symm p.2)⁻¹) (0, h y) :=
      (ContinuousAt.comp (f := fun p : E × E => p.2 + p.1) (cφs _ m1) c1).mul
        (ContinuousAt.comp (f := fun p : E × E => p.2) (x := (0, h y)) (cφs _ (hht y hy))
          continuousAt_snd).inv
    exact c2.preimage_mem_nhds (by simpa using hN₁)
  obtain ⟨δ, hδ, hunif⟩ := Metric.eventually_nhds_iff_ball.1 hunif
  -- the smooth approximation
  obtain ⟨f, hf⟩ := exists_contMDiffMap_forall_mem_convex_of_local_const (n := (⊤ : ℕ∞)) (I := IM) (F := E)
    (t := fun y => {v | y ∈ tsupport b → v ∈ Metric.ball (h y) δ})
    (fun y => by
      by_cases hy : y ∈ tsupport b
      · simp only [hy, forall_const]; exact convex_ball (h y) δ
      · simpa [hy] using convex_univ)
    (fun y => by
      by_cases hy : y ∈ tsupport b
      · refine ⟨h y, ?_⟩
        filter_upwards [(ch y hy).preimage_mem_nhds (Metric.ball_mem_nhds _ hδ)] with z hz _
        exact Metric.mem_ball_comm.1 hz
      · refine ⟨0, ?_⟩
        filter_upwards [(isClosed_tsupport b).isOpen_compl.mem_nhds hy] with z hz hz'
        exact absurd hz' hz)
  have hball : ∀ y ∈ tsupport b, b y • (f y - h y) ∈ Metric.ball (0 : E) δ := fun y hy => by
    have h1 := mem_ball_iff_norm.1 (hf y hy)
    rw [mem_ball_zero_iff, norm_smul, Real.norm_of_nonneg b.nonneg]
    exact (mul_le_of_le_one_left (norm_nonneg _) b.le_one).trans_lt h1
  -- the new map
  set c : M → E := fun y => h y + b y • (f y - h y) with hc
  set m : M → G := fun y => φ.symm (c y) * (φ.symm (h y))⁻¹ with hm
  have hm1 : ∀ y, b y = 0 → m y = 1 := fun y hy => by simp [hm, hc, hy]
  have hmout : ∀ y ∉ tsupport b, m y = 1 := fun y hy =>
    hm1 y (Function.notMem_support.1 fun h' => hy (subset_tsupport _ h'))
  have hct : ∀ y ∈ tsupport b, c y ∈ φ.target := fun y hy =>
    (hunif _ (hball y hy) _ (mem_image_of_mem _ hy)).1
  have hev : ∀ x ∈ tsupport b, ∀ᶠ y in 𝓝 x, w y ∈ φ.source := fun x hx =>
    (cw x hx).preimage_mem_nhds (hso.mem_nhds (hws x hx))
  have hnew : ∀ x ∈ tsupport b,
      (fun y => m y * g y * k y) =ᶠ[𝓝 x] fun y => φ.symm (c y) * k x₀ := fun x hx => by
    filter_upwards [hev x hx] with y hy
    change φ.symm (c y) * (φ.symm (φ (w y)))⁻¹ * g y * k y = _
    rw [φ.left_inv hy, mul_assoc, mul_assoc]
    congr 1
    simp only [hw]
    group
  have hout : ∀ x ∉ tsupport b, (fun y => m y * g y) =ᶠ[𝓝 x] g := fun x hx => by
    filter_upwards [(isClosed_tsupport b).isOpen_compl.mem_nhds hx] with y hy
    rw [hmout y hy, one_mul]
  have sφs : ∀ x ∈ tsupport b, ContMDiffAt IM 𝓘(ℝ, E) n c x →
      ContMDiffAt IM I n (fun y => φ.symm (c y) * k x₀) x := fun x hx hcx =>
    ((((contMDiffOn_extChartAt_symm (I := I) (n := n) (1 : G)).contMDiffAt
      (hto.mem_nhds (hct x hx))).comp x hcx).mul contMDiffAt_const)
  have sb : ∀ x, ContMDiffAt IM 𝓘(ℝ) n b x := fun x => b.contMDiffAt.of_le (mod_cast le_top)
  have sf : ∀ x, ContMDiffAt IM 𝓘(ℝ, E) n f x := fun x =>
    f.contMDiff.contMDiffAt.of_le (mod_cast le_top)
  refine ⟨fun y => m y * g y, continuous_iff_continuousAt.2 fun x => ?_, fun x => ?_,
    fun x hx => ?_, fun x hx => ?_, fun x hx => ?_⟩
  · by_cases hx : x ∈ tsupport b
    · have cc : ContinuousAt c x :=
        (ch x hx).add (b.continuous.continuousAt.smul
          (f.contMDiff.continuous.continuousAt.sub (ch x hx)))
      exact (((cφs _ (hct x hx)).comp cc).mul ((cφs _ (hht x hx)).comp (ch x hx)).inv).mul
        cg.continuousAt
    · exact cg.continuousAt.congr (hout x hx).symm
  · refine @hNN (m x, g x) ⟨?_, (hg x).2⟩
    by_cases hx : x ∈ tsupport b
    · exact (hunif _ (hball x hx) _ (mem_image_of_mem _ hx)).2
    · rw [hmout x hx]; exact mem_of_mem_nhds hN₁
  · simp only [hmout x fun h' => hx (hb h').1.2, one_mul]
  · by_cases hx' : x ∈ tsupport b
    · refine (hk _ x (hbV hx')).2 (ContMDiffAt.congr_of_eventuallyEq ?_ (hnew x hx'))
      have sw : ContMDiffAt IM I n w x := ((hk g x (hbV hx')).1 hx).mul contMDiffAt_const
      have sh : ContMDiffAt IM 𝓘(ℝ, E) n h x :=
        (contMDiffAt_extChartAt' (hsφ ▸ hws x hx')).comp x sw
      exact sφs x hx' (sh.add ((sb x).smul ((sf x).sub sh)))
    · exact hS.congr (hout x hx') hx
  · have hx1 : b x = 1 := interior_subset (s := {y | b y = 1}) hx
    have hx' : x ∈ tsupport b := subset_tsupport _ (by simp [hx1])
    refine (hk _ x (hbV hx')).2 (ContMDiffAt.congr_of_eventuallyEq ?_ (hnew x hx'))
    refine sφs x hx' ((sf x).congr_of_eventuallyEq ?_)
    filter_upwards [mem_interior_iff_mem_nhds.1 hx] with y hy
    have : b y = 1 := hy
    simp [hc, this]

end LieSmoothing
