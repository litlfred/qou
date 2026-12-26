import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-!
# Smooth approximation of a map of the plane into a compact manifold

A continuous map `f : ℂ → M` is approximated by a `C¹` map, with an error below a given positive
continuous function (`exists_smooth_near`). The map is made smooth in finitely many steps, one for
each chart of a finite cover (`smooth_step`).

Archimedean step: T1 a partition of unity on the plane
-/

set_option autoImplicit false

open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The vectors `v` such that the ball around `c` through `v` is mapped into a small ball. -/
def roundSet (k : OpenPartialHomeomorph M R3) (c : R3) (x : M) (e : ℝ) : Set R3 :=
  {v | ∀ w : R3, ‖w - c‖ ≤ ‖v - c‖ → dist (k.symm w) x < e}

lemma convex_roundSet (k : OpenPartialHomeomorph M R3) (c : R3) (x : M) (e : ℝ) :
    Convex ℝ (roundSet k c x e) := by
  intro v hv v' hv' a b ha hb hab w hw
  have h1 : a • v + b • v' - c = a • (v - c) + b • (v' - c) := by
    have : c = (a + b) • c := by rw [hab, one_smul]
    conv_lhs => rw [this]
    simp only [smul_sub, add_smul]; abel
  have h2 : ‖w - c‖ ≤ a * ‖v - c‖ + b * ‖v' - c‖ := by
    refine hw.trans ?_
    rw [h1]
    refine (norm_add_le _ _).trans ?_
    rw [norm_smul, norm_smul, Real.norm_of_nonneg ha, Real.norm_of_nonneg hb]
  rcases le_total ‖v - c‖ ‖v' - c‖ with h | h
  · refine hv' w (h2.trans ?_)
    calc a * ‖v - c‖ + b * ‖v' - c‖ ≤ a * ‖v' - c‖ + b * ‖v' - c‖ := by gcongr
      _ = ‖v' - c‖ := by rw [← add_mul, hab, one_mul]
  · refine hv w (h2.trans ?_)
    calc a * ‖v - c‖ + b * ‖v' - c‖ ≤ a * ‖v - c‖ + b * ‖v - c‖ := by gcongr
      _ = ‖v - c‖ := by rw [← add_mul, hab, one_mul]

/-- **One step**: the map becomes smooth on a closed set that is mapped into one chart. -/
theorem smooth_step {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {f : ℂ → M}
    (hf : Continuous f) {A : Set ℂ} (hA : IsClosed A) (hAk : A ⊆ f ⁻¹' k.source) {e : ℂ → ℝ}
    (he : Continuous e) (he0 : ∀ z, 0 < e z) :
    ∃ f' : ℂ → M, Continuous f' ∧ (∀ z, dist (f' z) (f z) < e z) ∧
      ∀ z, ContMDiffAt 𝓘(ℝ, ℂ) I 1 f z ∨ z ∈ A → ContMDiffAt 𝓘(ℝ, ℂ) I 1 f' z := by
  have hS : IsOpen (f ⁻¹' k.source) := k.open_source.preimage hf
  obtain ⟨V, hV, hAV, hVS⟩ := normal_exists_closure_subset hA hS hAk
  obtain ⟨U, hU, hAU, hUV⟩ := normal_exists_closure_subset hA hV hAV
  obtain ⟨θ, θ0, θ1, θI⟩ := exists_smooth_zero_one_of_isClosed 𝓘(ℝ, ℂ)
    (s := Vᶜ) (t := closure U) hV.isClosed_compl isClosed_closure
    (disjoint_left.2 fun z hz hz' => hz (hUV hz'))
  have hc : ContinuousOn (fun z => k (f z)) (f ⁻¹' k.source) :=
    k.continuousOn.comp hf.continuousOn fun z hz => hz
  obtain ⟨u, hu⟩ := exists_smooth_forall_mem_convex_of_local_const (I := 𝓘(ℝ, ℂ)) (M := ℂ)
    (F := R3) (t := fun z => {v | z ∈ closure V → v ∈ roundSet k (k (f z)) (f z) (e z)})
    (fun z v hv v' hv' a b ha hb hab hz => convex_roundSet k _ _ _ (hv hz) (hv' hz) ha hb hab)
    fun z₀ => by
      by_cases hz : z₀ ∈ closure V
      swap
      · exact ⟨0, by filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hz] with y hy h
          using absurd h hy⟩
      have hz' : z₀ ∈ f ⁻¹' k.source := hVS hz
      refine ⟨k (f z₀), ?_⟩
      have h1 : ContinuousAt (fun z => k (f z)) z₀ := hc.continuousAt (hS.mem_nhds hz')
      have h2 : Tendsto (fun p : R3 × ℂ => dist (k.symm p.1) (f p.2) - e p.2)
          (𝓝 (k (f z₀), z₀)) (𝓝 (dist (k.symm (k (f z₀))) (f z₀) - e z₀)) := by
        have h3 : Continuous fun p : R3 × ℂ => dist (k.symm p.1) (f p.2) - e p.2 :=
          ((hk.smooth_symm.continuous.comp continuous_fst).dist (hf.comp continuous_snd)).sub
            (he.comp continuous_snd)
        exact h3.tendsto _
      rw [k.left_inv hz', dist_self, zero_sub] at h2
      have h4 := h2.eventually (gt_mem_nhds (neg_lt_zero.2 (he0 z₀)))
      rw [nhds_prod_eq, eventually_prod_iff] at h4
      obtain ⟨p, hp, q, hq, hpq⟩ := h4
      obtain ⟨r, hr, hrp⟩ := Metric.eventually_nhds_iff.1 hp
      have h5 : ∀ᶠ y in 𝓝 z₀, dist (k (f y)) (k (f z₀)) < r / 2 :=
        h1.eventually (Metric.ball_mem_nhds _ (by linarith))
      filter_upwards [hq, h5] with y hy h6 _ w hw
      have h7 : dist w (k (f z₀)) < r := by
        rw [← dist_eq_norm, ← dist_eq_norm, dist_comm (k (f z₀))] at hw
        linarith [dist_triangle w (k (f y)) (k (f z₀))]
      linarith [hpq (hrp h7) hy]
  have hf' : ∀ z, ∃ x : M, (z ∈ f ⁻¹' k.source →
      x = k.symm (k (f z) + θ z • (u z - k (f z)))) ∧ (z ∉ closure V → x = f z) := fun z => by
    by_cases hz : z ∈ f ⁻¹' k.source
    · refine ⟨_, fun _ => rfl, fun h => ?_⟩
      have : θ z = 0 := θ0 fun h' => h (subset_closure h')
      rw [this, zero_smul, add_zero, k.left_inv hz]
    · exact ⟨f z, fun h => absurd h hz, fun _ => rfl⟩
  choose f' f1 f2 using hf'
  have e1 : ∀ z ∈ f ⁻¹' k.source, f' =ᶠ[𝓝 z] fun z => k.symm (k (f z) + θ z • (u z - k (f z))) :=
    fun z hz => by filter_upwards [hS.mem_nhds hz] with y hy using f1 y hy
  have e2 : ∀ z ∉ closure V, f' =ᶠ[𝓝 z] f := fun z hz => by
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hz] with y hy using f2 y hy
  have hθ : ContDiff ℝ 1 θ := (contMDiff_iff_contDiff.1 θ.contMDiff).of_le (by simp)
  have hu' : ContDiff ℝ 1 u := (contMDiff_iff_contDiff.1 u.contMDiff).of_le (by simp)
  refine ⟨f', continuous_iff_continuousAt.2 fun z => ?_, fun z => ?_, fun z hz => ?_⟩
  · by_cases hz : z ∈ f ⁻¹' k.source
    · refine ContinuousAt.congr ?_ (e1 z hz).symm
      have h1 : ContinuousAt (fun z => k (f z)) z := hc.continuousAt (hS.mem_nhds hz)
      exact hk.smooth_symm.continuous.continuousAt.comp
        (h1.add (hθ.continuous.continuousAt.smul (hu'.continuous.continuousAt.sub h1)))
    · exact hf.continuousAt.congr (e2 z fun h => hz (hVS h)).symm
  · by_cases hz : z ∈ closure V
    · rw [f1 z (hVS hz)]
      refine hu z hz _ ?_
      rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg (θI z).1]
      exact mul_le_of_le_one_left (norm_nonneg _) (θI z).2
    · rw [f2 z hz, dist_self]; exact he0 z
  · by_cases hzS : z ∈ f ⁻¹' k.source
    swap
    · rcases hz with hz | hz
      · exact hz.congr_of_eventuallyEq (e2 z fun h => hzS (hVS h))
      · exact absurd (hAk hz) hzS
    refine ContMDiffAt.congr_of_eventuallyEq ?_ (e1 z hzS)
    refine hk.smooth_symm.contMDiffAt.comp z (contMDiffAt_iff_contDiffAt.2 ?_)
    rcases hz with hz | hz
    · have h1 : ContDiffAt ℝ 1 (fun z => k (f z)) z := contMDiffAt_iff_contDiffAt.1
        ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hzS)).comp z hz)
      exact h1.add (hθ.contDiffAt.smul (hu'.contDiffAt.sub h1))
    · refine hu'.contDiffAt.congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds (hAU hz)] with y hy
      have : θ y = 1 := θ1 (subset_closure hy)
      rw [this, one_smul, add_sub_cancel]

/-- **Smooth approximation** of a continuous map of the plane into a compact manifold. -/
theorem exists_smooth_near [CompactSpace M] [IsManifold I ∞ M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {f : ℂ → M} (hf : Continuous f)
    {e : ℂ → ℝ} (he : Continuous e) (he0 : ∀ z, 0 < e z) :
    ∃ f' : ℂ → M, ContMDiff 𝓘(ℝ, ℂ) I 1 f' ∧ ∀ z, dist (f' z) (f z) < e z := by
  obtain ⟨δ, hδ, hch⟩ := exists_chart_radius (I := I) (M := M) hI one_pos
  have h2 : 0 < δ / 2 := by linarith
  have key : ∀ s : Finset M, ∀ e : ℂ → ℝ, Continuous e → (∀ z, 0 < e z) →
      ∃ f' : ℂ → M, Continuous f' ∧ (∀ z, dist (f' z) (f z) < e z) ∧
        ∀ z, (∃ x ∈ s, dist (f z) x ≤ δ / 2) → ContMDiffAt 𝓘(ℝ, ℂ) I 1 f' z := fun s => by
    induction s using Finset.cons_induction with
    | empty =>
      exact fun e _ he0 => ⟨f, hf, fun z => by rw [dist_self]; exact he0 z,
        fun z ⟨x, hx, _⟩ => absurd hx (Finset.notMem_empty x)⟩
    | cons x s _ ih =>
      intro e he he0
      obtain ⟨f₁, c₁, d₁, s₁⟩ := ih (fun z => min (e z / 2) (δ / 4))
        ((he.div_const 2).min continuous_const) fun z =>
          lt_min (by linarith [he0 z]) (by linarith)
      obtain ⟨k, hk, hks, -⟩ := hch x
      obtain ⟨f₂, c₂, d₂, s₂⟩ := smooth_step hk c₁ (A := {z | dist (f z) x ≤ δ / 2})
        (isClosed_le (hf.dist continuous_const) continuous_const) (fun z hz => hks (by
          have h3 : dist (f z) x ≤ δ / 2 := hz
          have h4 := (d₁ z).trans_le (min_le_right _ _)
          rw [Metric.mem_ball]
          linarith [dist_triangle (f₁ z) (f z) x]))
        (e := fun z => e z / 2) (he.div_const 2) fun z => by linarith [he0 z]
      refine ⟨f₂, c₂, fun z => ?_, fun z ⟨y, hy, hd⟩ => s₂ z ?_⟩
      · have h4 := (d₁ z).trans_le (min_le_left _ _)
        linarith [d₂ z, dist_triangle (f₂ z) (f₁ z) (f z)]
      · rcases Finset.mem_cons.1 hy with rfl | hy
        · exact Or.inr hd
        · exact Or.inl (s₁ z ⟨y, hy, hd⟩)
  obtain ⟨s, -, hs⟩ := (isCompact_univ (X := M)).elim_nhds_subcover (fun x => Metric.ball x (δ / 2))
    fun x _ => Metric.ball_mem_nhds x h2
  obtain ⟨f', -, d, hs'⟩ := key s e he he0
  refine ⟨f', fun z => hs' z ?_, d⟩
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.1 (hs (mem_univ (f z)))
  exact ⟨x, hx, (Metric.mem_ball.1 h).le⟩

end MathlibExt.KhesinClosed
