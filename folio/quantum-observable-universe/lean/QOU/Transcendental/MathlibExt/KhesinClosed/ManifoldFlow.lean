import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField

/-!
# The flow of a field near a point of a 3-manifold

`g` is the flow of a field `ξ` with a potential, on a `3`-manifold without boundary points. Integral
curves of `ξ` are unique (`curve_eq`), so `g` has the group law (`IsFlow.add`). Near each point `g`
is, for short times, the local flow in the chart (`exists_flow_box`).

Archimedean step: T2 uniqueness of integral curves
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- An integral curve of `ξ`. -/
def IsCurve (ξ : Field I M) (c : ℝ → M) : Prop :=
  ∀ t, HasMFDerivAt 𝓘(ℝ, ℝ) I c t ((1 : ℝ →L[ℝ] ℝ).smulRight (ξ (c t)))

omit [IsManifold I ∞ M] in
lemma IsCurve.continuous {ξ : Field I M} {c : ℝ → M} (h : IsCurve ξ c) : Continuous c :=
  continuous_iff_continuousAt.2 fun t => (h t).continuousAt

/-- An integral curve in a chart. -/
lemma IsCurve.hasDerivAt {ξ : Field I M} {c : ℝ → M} (h : IsCurve ξ c) {x₀ : M} {t : ℝ}
    (ht : c t ∈ (extChartAt I x₀).source) :
    HasDerivAt (fun s => extChartAt I x₀ (c s)) (coord ξ x₀ (extChartAt I x₀ (c t))) t := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableAt I 𝓘(ℝ, E3) (extChartAt I x₀) (c t) :=
    mdifferentiableAt_extChartAt (by simpa using ht)
  have h2 := (h1.hasMFDerivAt.comp t (h t)).hasFDerivAt.hasDerivAt
  convert h2 using 1
  have e : (extChartAt I x₀).symm (extChartAt I x₀ (c t)) = c t := (extChartAt I x₀).left_inv ht
  have e2 : ∀ p : M, p = c t → mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) p (ξ p) =
      mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) (c t) (ξ (c t)) := by
    rintro p rfl; rfl
  refine (e2 _ e).trans ?_
  change _ = mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) (c t) ((1 : ℝ) • ξ (c t))
  rw [one_smul]

/-- The data of a local flow in the chart at `x₀`. -/
structure IsChartFlow (μ : ThreeForm I M) (ξ : Field I M) (x₀ : M) (r : ℝ) (Y : E3 → E3) (K : ℝ≥0)
    (Ξ : ℝ) (G : ℝ → E3 → E3) (w : E3 → ℝ) : Prop where
  pos : 0 < r
  ball : Metric.ball (extChartAt I x₀ x₀) r ⊆ (extChartAt I x₀).target
  flow : IsLocalFlow (coord ξ x₀) (density μ x₀) (extChartAt I x₀ x₀) r Y K Ξ G w

section

variable {μ : ThreeForm I M} {ξ : Field I M} {x₀ : M} {r : ℝ} {Y : E3 → E3} {K : ℝ≥0} {Ξ : ℝ}
  {G : ℝ → E3 → E3} {w : E3 → ℝ}

/-- An integral curve that is in the ball of the chart at the time `t` follows the local flow. -/
lemma IsChartFlow.eventually_eq (F : IsChartFlow μ ξ x₀ r Y K Ξ G w) {c : ℝ → M} (h : IsCurve ξ c)
    {t : ℝ} (ht : c t ∈ (extChartAt I x₀).source)
    (hb : extChartAt I x₀ (c t) ∈ Metric.ball (extChartAt I x₀ x₀) r) {f : ℝ → E3}
    (hf : ∀ s, HasDerivAt f (Y (f s)) s) (h0 : f t = extChartAt I x₀ (c t)) :
    ∀ᶠ s in 𝓝 t, c s ∈ (extChartAt I x₀).source ∧ extChartAt I x₀ (c s) = f s := by
  have h1 : ∀ᶠ s in 𝓝 t, c s ∈ (extChartAt I x₀).source :=
    h.continuous.continuousAt.eventually_mem ((isOpen_extChartAt_source x₀).mem_nhds ht)
  have hc : ContinuousAt (fun s => extChartAt I x₀ (c s)) t := (h.hasDerivAt ht).continuousAt
  have h2 : ∀ᶠ s in 𝓝 t, extChartAt I x₀ (c s) ∈ Metric.ball (extChartAt I x₀ x₀) r :=
    hc.eventually_mem (Metric.isOpen_ball.mem_nhds hb)
  have h3 : (fun s => extChartAt I x₀ (c s)) =ᶠ[𝓝 t] f := by
    refine ODE_solution_unique_of_eventually (v := fun _ => Y) (s := fun _ => univ) (K := K)
      (Eventually.of_forall fun _ => F.flow.lipschitz.lipschitzOnWith) ?_
      (Eventually.of_forall fun s => ⟨hf s, trivial⟩) h0.symm
    filter_upwards [h1, h2] with s a b
    refine ⟨?_, trivial⟩
    have := h.hasDerivAt a
    rwa [← F.flow.eqOn b] at this
  filter_upwards [h1, h3] with s a b
  exact ⟨a, b⟩

end

/-- The standing assumptions: a volume form, a field with a potential, no boundary points. -/
structure IsFieldOn (I : ModelWithCorners ℝ E3 H) {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] (μ : ThreeForm I M) (ξ : Field I M) : Prop where
  volume : IsVolumeForm μ
  smooth : SmoothField ∞ ξ
  potential : ∃ α, IsPotential μ ξ α
  interior : ∀ x : M, extChartAt I x x ∈ interior (range I)

variable {μ : ThreeForm I M} {ξ : Field I M}

lemma IsFieldOn.exists_chartFlow (h : IsFieldOn I μ ξ) (x₀ : M) :
    ∃ r Y K Ξ G w, IsChartFlow μ ξ x₀ r Y K Ξ G w := by
  obtain ⟨α, hα⟩ := h.potential
  obtain ⟨r, Y, K, Ξ, G, w, h1, h2, h3⟩ := exists_chart_flow h.volume h.smooth hα (h.interior x₀)
  exact ⟨r, Y, K, Ξ, G, w, h1, h2, h3⟩

/-- **Integral curves are unique.** -/
theorem curve_eq [T2Space M] (h : IsFieldOn I μ ξ) {c d : ℝ → M} (hc : IsCurve ξ c)
    (hd : IsCurve ξ d) {t₀ : ℝ} (h0 : c t₀ = d t₀) : c = d := by
  have hcl : IsClosed {t | c t = d t} := isClosed_eq hc.continuous hd.continuous
  have ho : IsOpen {t | c t = d t} := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨r, Y, K, Ξ, G, w, F⟩ := h.exists_chartFlow (c t)
    have hs := mem_extChartAt_source (I := I) (c t)
    have hf : ∀ s, HasDerivAt (fun s => G (s - t) (extChartAt I (c t) (c t)))
        (Y (G (s - t) (extChartAt I (c t) (c t)))) s := fun s =>
      (F.flow.deriv _ (s - t)).comp_sub_const s t
    have h1 := F.eventually_eq hc hs (Metric.mem_ball_self F.pos) hf (by simp [F.flow.zero])
    have ht' : d t = c t := (show c t = d t from ht).symm
    have h2 := F.eventually_eq hd (by rw [ht']; exact hs)
      (by rw [ht']; exact Metric.mem_ball_self F.pos) hf (by simp [F.flow.zero, ht'])
    filter_upwards [h1, h2] with s a b
    exact (extChartAt I (c t)).injOn a.1 b.1 (a.2.trans b.2.symm)
  have := IsClopen.eq_univ ⟨hcl, ho⟩ ⟨t₀, h0⟩
  funext t
  exact (this ▸ mem_univ t : t ∈ {t | c t = d t})

omit [IsManifold I ∞ M] in
lemma isCurve_flow {g : ℝ → M → M} (hg : IsFlow ξ g) (x : M) : IsCurve ξ fun s => g s x :=
    hg.deriv x

/-- The group law. -/
theorem flow_add_manifold [T2Space M] (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
    (s t : ℝ) (x : M) : g (s + t) x = g s (g t x) := by
  have h1 : IsCurve ξ fun r => g (r + t) x := fun r => by
    have h2 : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun r : ℝ => r + t) r (ContinuousLinearMap.id ℝ ℝ) :=
      ((hasFDerivAt_id r).add_const t).hasMFDerivAt
    exact (hg.deriv x (r + t)).comp r h2
  exact congrFun (curve_eq h h1 (isCurve_flow hg (g t x)) (t₀ := 0) (by simp [hg.zero])) s

/-- **A flow box.** On the open set `V` around `x₀`, and for times shorter than `ε`, the flow is the
local flow in the chart. -/
theorem exists_flow_box [T2Space M] (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
    (x₀ : M) : ∃ r Y K Ξ G w, IsChartFlow μ ξ x₀ r Y K Ξ G w ∧ ∃ V : Set M, IsOpen V ∧ x₀ ∈ V ∧
      V ⊆ (extChartAt I x₀).source ∧ ∃ ε > 0, ∀ y ∈ V, ∀ s, |s| < ε →
        g s y ∈ (extChartAt I x₀).source ∧ extChartAt I x₀ (g s y) = G s (extChartAt I x₀ y) ∧
          G s (extChartAt I x₀ y) ∈ Metric.ball (extChartAt I x₀ x₀) r := by
  obtain ⟨r, Y, K, Ξ, G, w, F⟩ := h.exists_chartFlow x₀
  have hr := F.pos
  have hΞ : 0 ≤ Ξ := (norm_nonneg _).trans (F.flow.bound 0)
  set e := extChartAt I x₀
  have hV : IsOpen (e.source ∩ e ⁻¹' Metric.ball (e x₀) (r / 2)) :=
    (continuousOn_extChartAt x₀).isOpen_inter_preimage (isOpen_extChartAt_source x₀)
      Metric.isOpen_ball
  refine ⟨r, Y, K, Ξ, G, w, F, _, hV,
      ⟨mem_extChartAt_source x₀, Metric.mem_ball_self (by linarith)⟩,
    inter_subset_left, r / (2 * (Ξ + 1)), by positivity, fun y hy => ?_⟩
  set ε := r / (2 * (Ξ + 1))
  have hε : 0 < ε := by positivity
  have hin : ∀ s, |s| < ε → G s (e y) ∈ Metric.ball (e x₀) r := fun s hs => by
    have h1 := (lipschitz_time F.flow.deriv F.flow.bound (e y)).dist_le_mul s 0
    simp only [F.flow.zero, Real.coe_toNNReal _ hΞ, Real.dist_eq, sub_zero] at h1
    have h2 : Ξ * |s| ≤ r / 2 := by
      have h3 : (Ξ + 1) * ε = r / 2 := by simp only [ε]; field_simp
      nlinarith [abs_nonneg s]
    have h4 : dist (e y) (e x₀) < r / 2 := hy.2
    exact Metric.mem_ball.2 ((dist_triangle _ _ _).trans_lt (by linarith))
  let S : Set ℝ := {s | g s y ∈ e.source ∧ e (g s y) = G s (e y)}
  have hcy := isCurve_flow hg y
  have hGc : Continuous fun s => G s (e y) :=
    continuous_iff_continuousAt.2 fun s => (F.flow.deriv (e y) s).continuousAt
  have hsub : Ioo (-ε) ε ⊆ S := by
    refine (isPreconnected_Ioo).subset_of_closure_inter_subset (u := interior S) isOpen_interior
      ⟨0, ⟨by linarith, hε⟩, ?_⟩ ?_ |>.trans interior_subset
    · have h0 : g 0 y = y := hg.zero y
      have hG0 : G 0 (e y) = e y := F.flow.zero _
      have h1 := hin 0 (by simpa using hε)
      have := F.eventually_eq hcy (t := 0) (show g 0 y ∈ e.source by rw [h0]; exact hy.1)
        (show e (g 0 y) ∈ Metric.ball (e x₀) r by rw [h0, ← hG0]; exact h1) (F.flow.deriv (e y))
        (show G 0 (e y) = e (g 0 y) by rw [h0, hG0])
      exact mem_interior_iff_mem_nhds.2 this
    · rintro s ⟨hs, hs'⟩
      have hsb := hin s (abs_lt.2 hs')
      have h1 : g s y = e.symm (G s (e y)) := by
        have hcw : ContinuousWithinAt (fun s => e.symm (G s (e y))) (interior S) s := by
          have : ContinuousAt e.symm (G s (e y)) := (continuousOn_extChartAt_symm x₀).continuousAt
            (mem_of_superset (Metric.isOpen_ball.mem_nhds hsb) F.ball)
          exact (ContinuousAt.comp (f := fun s => G s (e y)) this
            hGc.continuousAt).continuousWithinAt
        haveI : (𝓝[interior S] s).NeBot := mem_closure_iff_nhdsWithin_neBot.1 hs
        refine tendsto_nhds_unique (hcy.continuous.continuousAt.continuousWithinAt
          (s := interior S)) (hcw.congr' ?_)
        filter_upwards [self_mem_nhdsWithin] with z hz
        have hz' := interior_subset hz
        rw [← hz'.2, e.left_inv hz'.1]
      have h2 : g s y ∈ e.source := by rw [h1]; exact e.map_target (F.ball hsb)
      have h3 : e (g s y) = G s (e y) := by rw [h1, e.right_inv (F.ball hsb)]
      exact mem_interior_iff_mem_nhds.2 (F.eventually_eq hcy h2 (by rw [h3]; exact hsb)
        (F.flow.deriv (e y)) h3.symm)
  exact fun s hs => ⟨(hsub (abs_lt.1 hs)).1, (hsub (abs_lt.1 hs)).2, hin s hs⟩

end

end MathlibExt.KhesinClosed
