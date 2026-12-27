import QOU.Transcendental.MathlibExt.CompactSurface.Orders.DerivNeZeroOfInverse

/-!
# Orders do not depend on the coordinate: `ordAt_comp`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 ordAt_comp
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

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

end CompactSurface
