/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringResidueForm
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.DerivProportional
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderSimpleZero

set_option autoImplicit false

/-!
# The residue of any lift of a curve

Let `F` be homogeneous coordinates of `X` in `ℙ⁴`, let `γ` be a holomorphic map to `X`, and let `G` be any holomorphic lift of `γ` to
`ℂ⁵`. The residue of `(G, G')` is the residue `r` of the coordinates at the point `γ u`, times the derivative of `γ`, divided by the
factor between `G` and `F`. So the residue transforms as a differential with values in a line bundle.

Archimedean step: T3 `isResidue_lift`
-/

open Filter Topology MathlibExt.BringResidueForm

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The derivative of the homogeneous coordinates `F p` at `p`, in the chart at `p`. -/
noncomputable def tangent {ι : Type*} (F : X → X → ι → ℂ) (p : X) (i : ι) : ℂ :=
  deriv (coordFun p fun x => F p x i) (chartAt ℂ p p)

theorem isResidue_lift {F : X → X → Fin 5 → ℂ} (hF : IsEmbedding F) {γ : ℂ → X} {u d : ℂ} (hγ : ContinuousAt γ u)
    (hd : HasDerivAt (fun z => chartAt ℂ (γ u) (γ z)) d u) {G : ℂ → Fin 5 → ℂ} (hG : ∀ i, DifferentiableAt ℂ (fun z => G z i) u)
    {c₀ : ℂ} (hc₀ : c₀ ≠ 0) (h0 : G u = c₀ • F (γ u) (γ u)) (h : ∀ᶠ z in 𝓝 u, ∃ c : ℂ, G z = c • F (γ z) (γ z)) {r : ℂ}
    (hr : IsResidue (F (γ u) (γ u)) (tangent F (γ u)) r) :
    IsResidue (G u) (fun i => deriv (fun z => G z i) u) (c₀⁻¹ * (d * r)) := by
  have hne : F (γ u) (γ u) ≠ 0 := fun e => by
    obtain ⟨-, j, hj, -⟩ := hF.immersion (γ u)
    exact hj (congrFun e j)
  -- the lift by the coordinates at the point `γ u`
  have hH : ∀ i, HasDerivAt (fun z => F (γ u) (γ z) i) (tangent F (γ u) i * d) u := fun i => by
    have h1 : HasDerivAt (coordFun (γ u) fun x => F (γ u) x i) (tangent F (γ u) i) (chartAt ℂ (γ u) (γ u)) :=
      (hF.holo (γ u) i).differentiableAt.hasDerivAt
    refine (h1.comp u hd).congr_of_eventuallyEq ?_
    filter_upwards [hγ.eventually ((chartAt ℂ (γ u)).open_source.mem_nhds (mem_chart_source ℂ (γ u)))] with z hz
    exact congrArg (fun x => F (γ u) x i) ((chartAt ℂ (γ u)).left_inv hz).symm
  obtain ⟨c', hc'⟩ := exists_deriv_proportional (H := fun z => F (γ u) (γ z)) hG (fun i => (hH i).differentiableAt) (by
    filter_upwards [h, hγ.eventually (hF.scale (γ u))] with z hz hz'
    obtain ⟨a, ha⟩ := hz
    obtain ⟨b, hb, hb'⟩ := hz'
    exact ⟨a * b⁻¹, by rw [ha, hb', smul_smul, mul_assoc, inv_mul_cancel₀ hb, mul_one]⟩) h0 hne
  have h3 := (hr.smul d).scale (Units.mk0 c₀ hc₀) c'
  have e1 : G u = fun i => (Units.mk0 c₀ hc₀ : ℂˣ) * F (γ u) (γ u) i := h0
  have e2 : (fun i => deriv (fun z => G z i) u) = fun i => (Units.mk0 c₀ hc₀ : ℂˣ) * (d * tangent F (γ u) i) + c' * F (γ u) (γ u) i :=
    funext fun i => by rw [hc' i, (hH i).deriv, Units.val_mk0, mul_comm d]
  rw [e1, e2]
  have e3 : ((Units.mk0 c₀ hc₀)⁻¹ : ℂˣ) = Units.mk0 c₀⁻¹ (inv_ne_zero hc₀) := Units.ext rfl
  rw [e3, Units.val_mk0] at h3
  exact h3

end RiemannSurfaceField
