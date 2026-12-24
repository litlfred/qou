import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-!
# Smoothing maps into a Lie group

Let `M` be a σ-compact Hausdorff finite-dimensional manifold and `G` a Lie group, not necessarily
of finite dimension. A *smoothness condition* on maps `g : M → G` is one that, near each point,
says that `g · k` is `C^n` for a fixed continuous `k` (`Twisted`). `exists_twisted` gives a
continuous `g` that satisfies the condition everywhere. Sections of a smooth principal bundle are of
this form, relative to a continuous section (`PrincipalBundle/SmoothSection.lean`).

## The argument

Near a point `x₀` compose `g k k(x₀)⁻¹` with the chart of `G` at `1`. The result is a continuous map
into a vector space, so a partition of unity gives a smooth map `f` as close to it as wanted. Move
towards `f` inside the chart, with a bump function as parameter. The new map is smooth where the bump
function is `1`, and it is still smooth wherever the old one was (`exists_local`). Finitely many
steps treat a compact set (`exists_compact`), and an exhaustion by compact sets treats `M`: step `n`
changes nothing on the `n`-th set, so the limit exists.

Archimedean step: T3 exists_twisted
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

variable (IM I n) in
/-- A condition on a map `g : M → G` at a point which, near each point, says that `g · k` is `C^n`
for some continuous `k`. -/
def Twisted (S : (M → G) → M → Prop) : Prop :=
  ∀ x₀, ∃ V, IsOpen V ∧ x₀ ∈ V ∧ ∃ k : M → G, ContinuousOn k V ∧
    ∀ g x, x ∈ V → (S g x ↔ ContMDiffAt IM I n (fun y => g y * k y) x)

omit [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M] [I.Boundaryless]
  [LieGroup I n G] in
theorem Twisted.congr {S : (M → G) → M → Prop} (hS : Twisted IM I n S) {g g' : M → G} {x : M}
    (h : g' =ᶠ[𝓝 x] g) (hg : S g x) : S g' x := by
  obtain ⟨V, -, hx, k, -, hk⟩ := hS x
  exact (hk g' x hx).2 (((hk g x hx).1 hg).congr_of_eventuallyEq
    (h.mono fun y hy => by simp only [hy]))

omit [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M] [I.Boundaryless]
  [LieGroup I n G] in
theorem Twisted.mul_right (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) {u : M → G} (hu : Continuous u) :
    Twisted IM I n fun g => S (g * u) := by
  intro x₀
  obtain ⟨V, hV, hx, k, ck, hk⟩ := hS x₀
  refine ⟨V, hV, hx, u * k, hu.continuousOn.mul ck, fun g x hxV => ?_⟩
  change S (g * u) x ↔ _
  rw [hk _ x hxV]
  simp only [Pi.mul_apply, mul_assoc]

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
  obtain ⟨f, hf⟩ := exists_smooth_forall_mem_convex_of_local_const (I := IM) (F := E)
    (t := fun y => {v | y ∈ tsupport b → v ∈ Metric.ball (h y) δ})
    (fun y => by
      by_cases hy : y ∈ tsupport b
      · simpa [hy] using convex_ball (h y) δ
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
  refine ⟨fun y => m y * g y, continuous_iff_continuousAt.2 fun x => ?_, fun x => ?_, fun x hx => ?_,
    fun x hx => ?_, fun x hx => ?_⟩
  · by_cases hx : x ∈ tsupport b
    · have cc : ContinuousAt c x :=
        (ch x hx).add (b.continuous.continuousAt.smul (f.contMDiff.continuous.continuousAt.sub (ch x hx)))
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

/-- The step for a compact set. -/
theorem exists_compact [SigmaCompactSpace M] (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) {O K : Set M} (hO : IsOpen O) (hK : IsCompact K) (hKO : K ⊆ O)
    {u : M → G} (hu : Continuous u) :
    ∃ u' : M → G, Continuous u' ∧ (∀ x ∉ O, u' x = u x) ∧ (∀ x, S u x → S u' x) ∧
      ∀ x ∈ K, S u' x := by
  have key : ∀ N ∈ 𝓝 (1 : G), ∃ N' ∈ 𝓝 (1 : G), ∀ g : M → G, Continuous g → (∀ x, g x ∈ N') →
      ∃ g' : M → G, Continuous g' ∧ (∀ x, g' x ∈ N) ∧ (∀ x ∉ O, g' x = g x) ∧
        (∀ x, S (g * u) x → S (g' * u) x) ∧ ∀ x ∈ K, S (g' * u) x := by
    refine hK.induction_on (p := fun t => ∀ N ∈ 𝓝 (1 : G), ∃ N' ∈ 𝓝 (1 : G), ∀ g : M → G,
      Continuous g → (∀ x, g x ∈ N') → ∃ g' : M → G, Continuous g' ∧ (∀ x, g' x ∈ N) ∧
        (∀ x ∉ O, g' x = g x) ∧ (∀ x, S (g * u) x → S (g' * u) x) ∧ ∀ x ∈ t, S (g' * u) x) ?_ ?_ ?_ ?_
    · exact fun N hN => ⟨N, hN, fun g cg hg => ⟨g, cg, hg, fun _ _ => rfl, fun _ h => h, by simp⟩⟩
    · intro s t hst ht N hN
      obtain ⟨N', hN', h⟩ := ht N hN
      refine ⟨N', hN', fun g cg hg => ?_⟩
      obtain ⟨g', a, b, c, d, e⟩ := h g cg hg
      exact ⟨g', a, b, c, d, fun x hx => e x (hst hx)⟩
    · intro s t hs ht N hN
      obtain ⟨N₁, hN₁, h₁⟩ := ht N hN
      obtain ⟨N₂, hN₂, h₂⟩ := hs N₁ hN₁
      refine ⟨N₂, hN₂, fun g cg hg => ?_⟩
      obtain ⟨g₁, a, b, c, d, e⟩ := h₂ g cg hg
      obtain ⟨g₂, a', b', c', d', e'⟩ := h₁ g₁ a b
      exact ⟨g₂, a', b', fun x hx => (c' x hx).trans (c x hx), fun x hx => d' x (d x hx),
        fun x hx => hx.elim (fun h => d' x (e x h)) (e' x)⟩
    · intro x hx
      obtain ⟨t, ht, h⟩ := exists_local hG (hS.mul_right hG hu) hO (hKO hx)
      exact ⟨t, mem_nhdsWithin_of_mem_nhds ht, h⟩
  obtain ⟨N', hN', h⟩ := key univ univ_mem
  obtain ⟨g', a, -, c, d, e⟩ := h 1 continuous_const fun _ => mem_of_mem_nhds hN'
  exact ⟨g' * u, a.mul hu, fun x hx => by simp [c x hx], fun x hx => d x (by simpa using hx), e⟩

/-- **Smoothing.** For every smoothness condition there is a continuous map that satisfies it
everywhere. -/
theorem exists_twisted [SigmaCompactSpace M] (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) : ∃ g : M → G, Continuous g ∧ ∀ x, S g x := by
  haveI : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional IM
  let K := CompactExhaustion.choice M
  -- step `j` changes nothing on `K j`
  have step : ∀ (j : ℕ) (u : {u : M → G // Continuous u ∧ ∀ x ∈ K (j + 1), S u x}),
      ∃ u' : {u : M → G // Continuous u ∧ ∀ x ∈ K (j + 2), S u x}, ∀ x ∈ K j, u'.1 x = u.1 x := by
    rintro j ⟨u, cu, hu⟩
    obtain ⟨u', cu', h1, h2, h3⟩ := exists_compact hG hS (O := (K j)ᶜ)
      (K := K (j + 2) \ interior (K (j + 1))) (K.isCompact j).isClosed.isOpen_compl
      ((K.isCompact (j + 2)).diff isOpen_interior)
      (fun x hx hxj => hx.2 (K.subset_interior_succ j hxj)) cu
    refine ⟨⟨u', cu', fun x hx => ?_⟩, fun x hx => h1 x fun h => h hx⟩
    by_cases hx' : x ∈ interior (K (j + 1))
    · exact h2 x (hu x (interior_subset hx'))
    · exact h3 x ⟨hx, hx'⟩
  obtain ⟨u₀, cu₀, -, -, hu₀⟩ := exists_compact hG hS isOpen_univ (K.isCompact 1)
    (subset_univ _) (u := 1) continuous_const
  choose next hnext using step
  let u : ∀ j, {u : M → G // Continuous u ∧ ∀ x ∈ K (j + 1), S u x} :=
    fun j => Nat.rec ⟨u₀, cu₀, hu₀⟩ next j
  have hu : ∀ j, ∀ x ∈ K j, (u (j + 1)).1 x = (u j).1 x := fun j => hnext j (u j)
  have hu' : ∀ j i, ∀ x ∈ K j, (u (j + i)).1 x = (u j).1 x := by
    intro j i x hx
    induction i with
    | zero => rfl
    | succ i ih => rw [← ih]; exact hu (j + i) x (K.subset (Nat.le_add_right j i) hx)
  let v : M → G := fun x => (u (K.find x)).1 x
  have hv : ∀ j, ∀ x ∈ K j, v x = (u j).1 x := by
    intro j x hx
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (K.mem_iff_find_le.1 hx)
    exact (hu' _ i x (K.mem_find x)).symm
  have hev : ∀ x, v =ᶠ[𝓝 x] (u (K.find x + 1)).1 := fun x => by
    filter_upwards [mem_interior_iff_mem_nhds.1 (K.subset_interior_succ _ (K.mem_find x))] with y hy
    exact hv _ y hy
  refine ⟨v, continuous_iff_continuousAt.2 fun x =>
    (u (K.find x + 1)).2.1.continuousAt.congr (hev x).symm, fun x => hS.congr (hev x) ((u (K.find x + 1)).2.2 x ?_)⟩
  exact K.subset (by omega) (K.mem_find x)

end LieSmoothing
