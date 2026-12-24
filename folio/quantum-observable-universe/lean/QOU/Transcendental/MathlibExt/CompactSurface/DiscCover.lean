import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.FDeriv.Extend
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm

/-!
# Finite covers of a compact Riemann surface by coordinate discs

`exists_discCover`: a compact Riemann surface has a finite cover by discs of radius `1/2`, each
contained in a coordinate disc of radius `4`, and one of the discs has its centre at a given point.
`ext e φ` extends a function on a coordinate disc by zero.

Archimedean step: T3 exists_discCover
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Finitely many holomorphic coordinates `e i` whose images contain the closed disc of radius 4,
such that the discs of radius `1/2` cover `X`. -/
structure DiscCover (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] (ι : Type*) where
  e : ι → OpenPartialHomeomorph X ℂ
  md : ∀ i, (e i).MDifferentiable 𝓘(ℂ) 𝓘(ℂ)
  ball : ∀ i, closedBall 0 4 ⊆ (e i).target
  cover : ∀ x, ∃ i, x ∈ (e i).source ∧ ‖e i x‖ < 1 / 2

section existence

variable [IsManifold 𝓘(ℂ) 1 X]

/-- A holomorphic coordinate centred at `p` whose image contains the closed disc of radius 4. -/
theorem exists_disc (p : X) : ∃ e : OpenPartialHomeomorph X ℂ, e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ) ∧
    closedBall 0 4 ⊆ e.target ∧ p ∈ e.source ∧ e p = 0 := by
  set c := chartAt ℂ p with hc
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 c.open_target (c p) (mem_chart_target ℂ p)
  set ρ : ℝ := r / 5 with hρ
  have hρ0 : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (by positivity)
  let a : ℂ ≃ₜ ℂ := (Homeomorph.subRight (c p)).trans (Homeomorph.mulRight₀ (ρ : ℂ)⁻¹
      (inv_ne_zero hρ0))
  have ha : ∀ z, a z = (z - c p) * (ρ : ℂ)⁻¹ := fun z => rfl
  have ha' : ∀ w, a.symm w = w * ρ + c p := fun w => by
    
    refine a.injective ?_
    rw [a.apply_symm_apply, ha]; field_simp; ring
  have hmd : a.toOpenPartialHomeomorph.MDifferentiable 𝓘(ℂ) 𝓘(ℂ) := by
    constructor
    · intro z _
      refine (mdifferentiableAt_iff_differentiableAt.2 ?_).mdifferentiableWithinAt
      change DifferentiableAt ℂ (fun z => (z - c p) * (ρ : ℂ)⁻¹) z
      fun_prop
    · intro z _
      refine (mdifferentiableAt_iff_differentiableAt.2 ?_).mdifferentiableWithinAt
      have : (a.toOpenPartialHomeomorph.symm : ℂ → ℂ) = fun w => w * ρ + c p := funext ha'
      rw [this]
      fun_prop
  refine ⟨c.trans a.toOpenPartialHomeomorph, (mdifferentiable_chart p).trans hmd, ?_, ?_, ?_⟩
  · intro w hw
    rw [OpenPartialHomeomorph.trans_target]
    refine ⟨mem_univ _, ?_⟩
    change a.symm w ∈ c.target
    refine hb ?_
    rw [ha', mem_ball_iff_norm, add_sub_cancel_right, norm_mul, Complex.norm_real,
      Real.norm_of_nonneg (by positivity)]
    rw [mem_closedBall_zero_iff] at hw
    calc ‖w‖ * ρ ≤ 4 * ρ := by gcongr
      _ < r := by rw [hρ]; linarith
  · rw [OpenPartialHomeomorph.trans_source]
    exact ⟨mem_chart_source ℂ p, mem_univ _⟩
  · change a (c p) = 0
    rw [ha, sub_self, zero_mul]

theorem exists_discCover [CompactSpace X] (p : X) :
    ∃ (ι : Type u) (_ : Fintype ι) (C : DiscCover X ι) (i : ι),
      p ∈ (C.e i).source ∧ C.e i p = 0 := by
  choose e h1 h2 h3 h4 using exists_disc (X := X)
  let U : X → Set X := fun x => (e x).source ∩ e x ⁻¹' ball 0 (1 / 2)
  have hU : ∀ x, IsOpen (U x) := fun x =>
    (e x).continuousOn.isOpen_inter_preimage (e x).open_source isOpen_ball
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU fun x _ =>
    mem_iUnion.2 ⟨x, h3 x, by rw [mem_preimage, h4]; exact mem_ball_self (by norm_num)⟩
  let c : Option t → X := fun i => i.elim p Subtype.val
  refine ⟨Option t, inferInstance,
    ⟨fun i => e (c i), fun i => h1 _, fun i => h2 _, fun x => ?_⟩, none, h3 p, h4 p⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  exact ⟨some ⟨y, hy⟩, hx.1, mem_ball_zero_iff.1 hx.2⟩

end existence

/-- The change of coordinates is holomorphic. -/
theorem transition {e e' : OpenPartialHomeomorph X ℂ} (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {w : ℂ} (hw : w ∈ e.target)
    (hx : e.symm w ∈ e'.source) : DifferentiableAt ℂ (fun w => e' (e.symm w)) w :=
  mdifferentiableAt_iff_differentiableAt.1
    ((h'.mdifferentiableAt hx).comp w (h.mdifferentiableAt_symm hw))

theorem transition_eventually {e e' : OpenPartialHomeomorph X ℂ} {w : ℂ}
    (hw : w ∈ e.target) (hx : e.symm w ∈ e'.source) :
    ∀ᶠ v in 𝓝 w, v ∈ e.target ∧ e.symm v ∈ e'.source :=
  (e.open_target.eventually_mem hw).and
    ((e.continuousAt_symm hw).eventually (e'.open_source.eventually_mem hx))

/-- Hence it is smooth over `ℝ`. -/
theorem transition_contDiffAt {e e' : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {w : ℂ}
    (hw : w ∈ e.target) (hx : e.symm w ∈ e'.source) :
    ContDiffAt ℝ 2 (fun w => e' (e.symm w)) w := by
  have h1 : AnalyticAt ℂ (fun w => e' (e.symm w)) w := by
    rw [Complex.analyticAt_iff_eventually_differentiableAt]
    filter_upwards [transition_eventually hw hx] with v hv
    exact transition h h' hv.1 hv.2
  exact (h1.contDiffAt (n := 2)).restrict_scalars ℝ

/-- `φ ∘ e`, extended by `0`. -/
noncomputable def ext (e : OpenPartialHomeomorph X ℂ) (φ : ℂ → ℂ) : X → ℂ :=
  e.source.indicator fun x => φ (e x)

theorem ext_of_mem {e : OpenPartialHomeomorph X ℂ} {φ : ℂ → ℂ} {x : X} (hx : x ∈ e.source) :
    ext e φ x = φ (e x) := indicator_of_mem hx _

theorem ext_of_notMem {e : OpenPartialHomeomorph X ℂ} {φ : ℂ → ℂ} {x : X} (hx : x ∉ e.source) :
    ext e φ x = 0 := indicator_of_notMem hx _

/-- Outside the source, `ext` vanishes on a neighbourhood. -/
theorem ext_eventually [T2Space X] {e : OpenPartialHomeomorph X ℂ} (hb : closedBall 0 4 ⊆ e.target)
    {r : ℝ} (hr : r ≤ 4) {x : X}
    (hx : x ∈ e.source → r < ‖e x‖) : ∀ᶠ y in 𝓝 x, y ∈ e.source → r < ‖e y‖ := by
  have hK : IsCompact (e.symm '' closedBall 0 r) :=
    (isCompact_closedBall 0 r).image_of_continuousOn
      (e.continuousOn_symm.mono ((closedBall_subset_closedBall hr).trans hb))
  have hxK : x ∉ e.symm '' closedBall 0 r := by
    rintro ⟨w, hw, rfl⟩
    have hwt := hb (closedBall_subset_closedBall hr hw)
    have := hx (e.map_target hwt)
    rw [e.right_inv hwt] at this
    exact absurd (mem_closedBall_zero_iff.1 hw) (not_le.2 this)
  filter_upwards [hK.isClosed.isOpen_compl.eventually_mem hxK] with y hy hys
  by_contra hle
  exact hy ⟨e y, mem_closedBall_zero_iff.2 (not_lt.1 hle), e.left_inv hys⟩

/-- A smooth function with support in a disc extends smoothly. -/
theorem ext_contDiffAt [T2Space X] {e e' : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (hb : closedBall 0 4 ⊆ e'.target) {φ : ℂ → ℂ} (hφ : ContDiff ℝ 2 φ) {r : ℝ} (hr : r ≤ 4)
    (h0 : ∀ w, r < ‖w‖ → φ w = 0) {w : ℂ} (hw : w ∈ e.target) :
    ContDiffAt ℝ 2 (fun w => ext e' φ (e.symm w)) w := by
  by_cases hx : e.symm w ∈ e'.source
  · refine (hφ.contDiffAt.comp w (transition_contDiffAt h h' hw hx)).congr_of_eventuallyEq ?_
    filter_upwards [transition_eventually hw hx] with v hv
    exact ext_of_mem hv.2
  · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
    have h1 := ext_eventually hb hr (x := e.symm w) fun h => absurd h hx
    filter_upwards [(e.continuousAt_symm hw).eventually h1] with v hv
    by_cases hv' : e.symm v ∈ e'.source
    · rw [ext_of_mem hv', h0 _ (hv hv')]
    · exact ext_of_notMem hv'

end CompactSurface
