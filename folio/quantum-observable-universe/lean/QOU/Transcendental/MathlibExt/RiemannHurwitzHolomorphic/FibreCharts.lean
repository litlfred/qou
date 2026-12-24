import Mathlib.Topology.Separation.Hausdorff
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.LocalForm

/-!
# Coordinates around a whole fibre

Let `π : S → Y` be a holomorphic map of Riemann surfaces with finite multiplicities, with `S` compact.
Each fibre `π⁻¹(y)` is finite, and there are a neighbourhood `U` of `y` and disjoint coordinate
neighbourhoods of the points `x` of the fibre which cover `π⁻¹(U)`, on each of which `π - y` is the power
`αᵉ` with `e = mult π x` (`exists_fibreCharts`).

Archimedean step: T3 exists_fibreCharts
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold

variable {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

/-- Coordinates `α` around the fibre `F` of `π` over `y`, valid over the set `U`, whose image in the
chart at `y` is within `r` of `y`. -/
structure FibreCharts (π : S → Y) (y : Y) (F : Finset S) (α : S → OpenPartialHomeomorph S ℂ) (r : ℝ)
    (U : Set Y) : Prop where
  fibre : ∀ x, x ∈ F ↔ π x = y
  sub : U ⊆ (chartAt ℂ y).source
  near : ∀ y' ∈ U, ‖chartAt ℂ y y' - chartAt ℂ y y‖ < r
  mult_ne : ∀ x ∈ F, mult π x ≠ 0
  mem : ∀ x ∈ F, x ∈ (α x).source
  zero : ∀ x ∈ F, α x x = 0
  target : ∀ x ∈ F, ∀ w : ℂ, ‖w ^ mult π x‖ < r → w ∈ (α x).target
  source : ∀ x ∈ F, ∀ z ∈ (α x).source, π z ∈ (chartAt ℂ y).source
  power : ∀ x ∈ F, ∀ z ∈ (α x).source, chartAt ℂ y (π z) - chartAt ℂ y y = α x z ^ mult π x
  one : ∀ x ∈ F, ∀ z ∈ (α x).source, z ≠ x → mult π z = 1
  disj : ∀ x ∈ F, ∀ x' ∈ F, x ≠ x' → Disjoint (α x).source (α x').source
  cover : ∀ z, π z ∈ U → ∃ x ∈ F, z ∈ (α x).source

/-- **Coordinates around a whole fibre.** -/
theorem exists_fibreCharts [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] [CompactSpace S] [T2Space S]
    [T2Space Y] {π : S → Y} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π)
    (hfin : ∀ x, analyticOrderAt (coord π x) (chartAt ℂ x x) ≠ ⊤) (y : Y) :
    ∃ F α r, ∃ U ∈ 𝓝 y, FibreCharts π y F α r U := by
  -- the fibre is finite
  have hF : (π ⁻¹' {y}).Finite := by
    choose he α hxα _ hα0 hα using fun x => exists_local_form hπ x (hfin x) univ_mem
    have hcomp : IsCompact (π ⁻¹' {y}) := (isClosed_singleton.preimage hπ.continuous).isCompact
    obtain ⟨t, ht, htc⟩ := hcomp.elim_nhds_subcover (fun x => (α x).source)
      fun x _ => (α x).open_source.mem_nhds (hxα x)
    refine t.finite_toSet.subset fun z hz => ?_
    obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (htc hz)
    have h1 := (hα x z hzx).2.1
    rw [show π z = π x from (mem_singleton_iff.1 hz).trans (mem_singleton_iff.1 (ht x hxt)).symm,
      sub_self] at h1
    have h2 : α x z = α x x := by rw [hα0, (pow_eq_zero_iff (he x)).1 h1.symm]
    rw [(α x).injOn hzx (hxα x) h2]; exact hxt
  obtain ⟨V, hV, hVd⟩ := hF.t2_separation
  choose he α hxα hαV hα0 hα using fun x =>
    exists_local_form hπ x (hfin x) ((hV x).2.mem_nhds (hV x).1)
  let F : Finset S := hF.toFinset
  have hmem : ∀ x, x ∈ F ↔ π x = y := fun x => by simp [F]
  -- a radius that fits in all targets
  have hr : ∀ x, ∃ ρ > 0, ∀ w : ℂ, ‖w ^ mult π x‖ < ρ → w ∈ (α x).target := fun x => by
    have h0 : (0 : ℂ) ∈ (α x).target := hα0 x ▸ (α x).map_source (hxα x)
    obtain ⟨ρ, hρ, hb⟩ := Metric.isOpen_iff.1 (α x).open_target 0 h0
    refine ⟨ρ ^ mult π x, by positivity, fun w hw => hb ?_⟩
    rw [norm_pow] at hw
    rw [mem_ball_zero_iff]
    exact lt_of_pow_lt_pow_left₀ _ hρ.le hw
  choose ρ hρ hρt using hr
  obtain ⟨r, hr0, hr⟩ : ∃ r > 0, ∀ x ∈ F, r ≤ ρ x := by
    rcases F.eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, by simp [h]⟩
    · exact ⟨F.inf' h ρ, (Finset.lt_inf'_iff h).2 fun x _ => hρ x, fun x hx => Finset.inf'_le _ hx⟩
  -- the rest of `S` maps to a closed set that misses `y`
  let K : Set S := (⋃ x ∈ F, (α x).source)ᶜ
  have hK : IsClosed (π '' K) :=
    ((isOpen_biUnion fun x _ => (α x).open_source).isClosed_compl.isCompact.image
      hπ.continuous).isClosed
  have hyK : y ∉ π '' K := by
    rintro ⟨x, hx, hxy⟩
    exact hx (mem_iUnion₂.2 ⟨x, (hmem x).2 hxy, hxα x⟩)
  have hys := mem_chart_source ℂ y
  let U : Set Y := ((chartAt ℂ y).source ∩ chartAt ℂ y ⁻¹' Metric.ball (chartAt ℂ y y) r) ∩ (π '' K)ᶜ
  have hU : U ∈ 𝓝 y := by
    refine inter_mem (inter_mem ((chartAt ℂ y).open_source.mem_nhds hys) ?_)
      (hK.isOpen_compl.mem_nhds hyK)
    exact ((chartAt ℂ y).continuousAt hys).preimage_mem_nhds (Metric.ball_mem_nhds _ hr0)
  have hloc : ∀ x ∈ F, ∀ z ∈ (α x).source, π z ∈ (chartAt ℂ y).source ∧
      chartAt ℂ y (π z) - chartAt ℂ y y = α x z ^ mult π x ∧ (z ≠ x → mult π z = 1) :=
    fun x hx z hz => by
      have := hα x z hz
      rwa [(hmem x).1 hx] at this
  refine ⟨F, α, r, U, hU, ⟨hmem, fun z hz => hz.1.1, fun z hz => ?_, fun x _ => he x, fun x _ => hxα x,
    fun x _ => hα0 x, fun x hx w hw => hρt x w (hw.trans_le (hr x hx)),
    fun x hx z hz => (hloc x hx z hz).1, fun x hx z hz => (hloc x hx z hz).2.1,
    fun x hx z hz => (hloc x hx z hz).2.2, fun x hx x' hx' hne => ?_, fun z hz => ?_⟩⟩
  · have := hz.1.2
    rwa [mem_preimage, Metric.mem_ball, dist_eq_norm] at this
  · exact (hVd ((hmem x).1 hx) ((hmem x').1 hx') hne).mono (hαV x) (hαV x')
  · by_contra h
    push_neg at h
    exact hz.2 ⟨z, fun hz' => by
      obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 hz'
      exact h x hx hzx, rfl⟩

end MathlibExt.RiemannHurwitzHolomorphic
