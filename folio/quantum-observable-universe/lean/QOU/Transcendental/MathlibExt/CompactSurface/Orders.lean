import Mathlib.Analysis.Meromorphic.NormalForm
import QOU.Transcendental.MathlibExt.CompactSurface.PoleFunctions

/-!
# Orders do not depend on the coordinate

`ordAt e f x` is the order of `f` at `x` in the coordinate `e`. `ordAt_comp`: it does not change
under a change of coordinate or under a map that is holomorphic in both directions.

Archimedean step: T3 ordAt_comp
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

section plane

/-- Where the order is not negative, a meromorphic function tends to the value of its normal form. -/
theorem tendsto_normalForm {g : ℂ → ℂ} {z : ℂ} (hg : MeromorphicAt g z)
    (h0 : 0 ≤ meromorphicOrderAt g z) :
    Tendsto g (𝓝[≠] z) (𝓝 (toMeromorphicNFAt g z z)) := by
  have h1 := hg.eq_nhdsNE_toMeromorphicNFAt
  have h2 := (meromorphicNFAt_toMeromorphicNFAt (f := g) (x := z)
    ).meromorphicOrderAt_nonneg_iff_analyticAt.1 (meromorphicOrderAt_congr h1 ▸ h0)
  exact (h2.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' h1.symm

/-- **The order of a function in another coordinate.** -/
theorem order_comp {f τ : ℂ → ℂ} {w₀ : ℂ} (hτ : AnalyticAt ℂ τ w₀) (hd : deriv τ w₀ ≠ 0)
    (hf : MeromorphicAt f (τ w₀)) : MeromorphicAt (fun w => f (τ w)) w₀ ∧
      meromorphicOrderAt (fun w => f (τ w)) w₀ = meromorphicOrderAt f (τ w₀) := by
  -- `τ w - τ w₀ = (w - w₀) k w`
  obtain ⟨k, hk, hk0, hkτ⟩ : ∃ k : ℂ → ℂ, AnalyticAt ℂ k w₀ ∧ k w₀ ≠ 0 ∧
      ∀ w, τ w - τ w₀ = (w - w₀) * k w := by
    obtain ⟨p, hp⟩ := hτ
    exact ⟨dslope τ w₀, ⟨_, hp.has_fpower_series_dslope_fslope⟩, by rwa [dslope_same],
      fun w => (sub_smul_dslope τ w₀ w).symm⟩
  have hne : ∀ᶠ w in 𝓝[≠] w₀, τ w ≠ τ w₀ := by
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (hk.continuousAt.eventually_ne hk0)] with w h1 h3 h4
    have h2 := hkτ w
    rw [h4, sub_self] at h2
    exact (mul_ne_zero (sub_ne_zero.2 h1) h3) h2.symm
  have htend : Tendsto τ (𝓝[≠] w₀) (𝓝[≠] (τ w₀)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      (hτ.continuousAt.tendsto.mono_left nhdsWithin_le_nhds) hne
  have hm : MeromorphicAt (fun w => f (τ w)) w₀ := hf.comp_analyticAt hτ
  refine ⟨hm, ?_⟩
  cases ho : meromorphicOrderAt f (τ w₀) with
  | top =>
    rw [meromorphicOrderAt_eq_top_iff] at ho ⊢
    exact htend.eventually ho
  | coe n =>
    obtain ⟨h, hh, hh0, hfh⟩ := (meromorphicOrderAt_eq_int_iff hf).1 ho
    refine (meromorphicOrderAt_eq_int_iff hm).2 ⟨fun w => k w ^ n * h (τ w),
      (hk.zpow hk0).mul (hh.comp hτ), mul_ne_zero (zpow_ne_zero _ hk0) hh0, ?_⟩
    filter_upwards [htend.eventually hfh] with w h1
    simp only [smul_eq_mul] at h1 ⊢
    rw [h1, hkτ, mul_zpow, mul_assoc]

/-- A map with a differentiable inverse has a nonzero derivative. -/
theorem deriv_ne_zero_of_inverse {τ σ : ℂ → ℂ} {w₀ : ℂ} (hτ : DifferentiableAt ℂ τ w₀)
    (hσ : DifferentiableAt ℂ σ (τ w₀)) (h : ∀ᶠ w in 𝓝 w₀, σ (τ w) = w) : deriv τ w₀ ≠ 0 := by
  intro h0
  have h1 := (hσ.hasDerivAt.comp w₀ hτ.hasDerivAt)
  rw [h0, mul_zero] at h1
  have h2 : HasDerivAt (fun w : ℂ => w) 0 w₀ :=
    h1.congr_of_eventuallyEq (h.mono fun w hw => hw.symm)
  exact one_ne_zero ((hasDerivAt_id w₀).unique h2)

end plane

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] {Y : Type u} [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

/-- The order of `f` at `x`, in the coordinate `e`. -/
noncomputable def ordAt (e : OpenPartialHomeomorph X ℂ) (f : X → ℂ) (x : X) : WithTop ℤ :=
  meromorphicOrderAt (fun w => f (e.symm w)) (e x)

/-- `f` is meromorphic at `x`, in the coordinate `e`. -/
def MerAt (e : OpenPartialHomeomorph X ℂ) (f : X → ℂ) (x : X) : Prop :=
  MeromorphicAt (fun w => f (e.symm w)) (e x)

/-- **Orders and local isomorphisms.** `φ` is biholomorphic near `x`. -/
theorem ordAt_comp {e : OpenPartialHomeomorph X ℂ} {e' : OpenPartialHomeomorph Y ℂ}
    (he : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) (he' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {φ : X → Y}
    {φ' : Y → X} (hφ : ∀ x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) φ x)
    (hφ' : ∀ y, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) φ' y) (hinv : ∀ x, φ' (φ x) = x) {x : X}
    (hx : x ∈ e.source) (hx' : φ x ∈ e'.source) {f : Y → ℂ} (hf : MerAt e' f (φ x)) :
    MerAt e (fun x => f (φ x)) x ∧ ordAt e (fun x => f (φ x)) x = ordAt e' f (φ x) := by
  let τ : ℂ → ℂ := fun w => e' (φ (e.symm w))
  let σ : ℂ → ℂ := fun z => e (φ' (e'.symm z))
  have hτ₀ : τ (e x) = e' (φ x) := by simp only [τ, e.left_inv hx]
  have hτev : ∀ᶠ w in 𝓝 (e x), w ∈ e.target ∧ φ (e.symm w) ∈ e'.source := by
    refine (e.open_target.eventually_mem (e.map_source hx)).and ?_
    have h1 : ContinuousAt (fun w => φ (e.symm w)) (e x) :=
      ContinuousAt.comp (g := φ) (by rw [e.left_inv hx]; exact (hφ x).continuousAt)
        (e.continuousAt_symm (e.map_source hx))
    refine h1.eventually (e'.open_source.eventually_mem ?_)
    simpa only [e.left_inv hx] using hx'
  have hτd : ∀ w, w ∈ e.target ∧ φ (e.symm w) ∈ e'.source → DifferentiableAt ℂ τ w := fun w hw =>
    mdifferentiableAt_iff_differentiableAt.1 ((he'.mdifferentiableAt hw.2).comp w
      ((hφ _).comp w (he.mdifferentiableAt_symm hw.1)))
  have hτa : AnalyticAt ℂ τ (e x) :=
    Complex.analyticAt_iff_eventually_differentiableAt.2 (hτev.mono hτd)
  have hσd : DifferentiableAt ℂ σ (τ (e x)) := by
    rw [hτ₀]
    refine mdifferentiableAt_iff_differentiableAt.1 (MDifferentiableAt.comp (g := e) _ ?_
      (MDifferentiableAt.comp (g := φ') _ (hφ' _)
        (he'.mdifferentiableAt_symm (e'.map_source hx'))))
    refine he.mdifferentiableAt ?_
    rwa [e'.left_inv hx', hinv]
  have hd : deriv τ (e x) ≠ 0 := deriv_ne_zero_of_inverse hτa.differentiableAt hσd (by
    filter_upwards [hτev] with w hw
    simp only [τ, σ, e'.left_inv hw.2, hinv, e.right_inv hw.1])
  have h1 := order_comp hτa hd (f := fun z => f (e'.symm z)) (by rw [hτ₀]; exact hf)
  have h2 : (fun w => f (e'.symm (τ w))) =ᶠ[𝓝 (e x)] fun w => f (φ (e.symm w)) := by
    filter_upwards [hτev] with w hw
    simp only [τ, e'.left_inv hw.2]
  have h3 := h2.filter_mono (nhdsWithin_le_nhds (s := {e x}ᶜ))
  rw [hτ₀] at h1
  exact ⟨h1.1.congr h3, (meromorphicOrderAt_congr h3).symm.trans h1.2⟩

/-- The order does not depend on the coordinate. -/
theorem ordAt_eq {e e' : OpenPartialHomeomorph X ℂ} (he : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (he' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {x : X} (hx : x ∈ e.source) (hx' : x ∈ e'.source)
    {f : X → ℂ} (hf : MerAt e' f x) : MerAt e f x ∧ ordAt e f x = ordAt e' f x :=
  ordAt_comp he he' (φ := id) (φ' := id) (fun _ => mdifferentiableAt_id)
    (fun _ => mdifferentiableAt_id) (fun _ => rfl) hx hx' hf

/-- Punctured neighbourhoods in a coordinate. -/
theorem tendsto_coordinate {e : OpenPartialHomeomorph X ℂ} {x : X} (hx : x ∈ e.source) :
    Tendsto e (𝓝[≠] x) (𝓝[≠] (e x)) :=
  tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
    ((e.continuousAt hx).tendsto.mono_left nhdsWithin_le_nhds) (by
      filter_upwards [self_mem_nhdsWithin,
        mem_nhdsWithin_of_mem_nhds (e.open_source.mem_nhds hx)] with y hy hys h
      exact hy (e.injOn hys hx h))

theorem tendsto_coordinate_symm {e : OpenPartialHomeomorph X ℂ} {x : X} (hx : x ∈ e.source) :
    Tendsto e.symm (𝓝[≠] (e x)) (𝓝[≠] x) := by
  refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
  · have := (e.continuousAt_symm (e.map_source hx)).tendsto
    rw [e.left_inv hx] at this
    exact this.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (e.open_target.mem_nhds (e.map_source hx))] with w hw hwt h
    exact hw (by rw [← e.right_inv hwt, h]; rfl)

theorem eventually_coordinate {e : OpenPartialHomeomorph X ℂ} {x : X} (hx : x ∈ e.source)
    {p : X → Prop} : (∀ᶠ w in 𝓝[≠] (e x), p (e.symm w)) ↔ ∀ᶠ y in 𝓝[≠] x, p y := by
  refine ⟨fun h => ?_, fun h => (tendsto_coordinate_symm hx).eventually h⟩
  filter_upwards [(tendsto_coordinate hx).eventually h,
    mem_nhdsWithin_of_mem_nhds (e.open_source.mem_nhds hx)] with y hy hys
  rwa [e.left_inv hys] at hy

theorem neBot_punctured (x : X) : Filter.NeBot (𝓝[≠] x) :=
  (tendsto_coordinate_symm (mem_chart_source ℂ x)).neBot

end CompactSurface
