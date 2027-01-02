import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.HasFDerivAtFlatGauge

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Cocycle transport along a smooth path is ODE transport

Let `ω` be a flat connection form on an open set `D ⊆ E`.  The local cocycle `flatCocycle hD hfl`
(`FlatCocycle`) transports along every continuous path in `D` by lifting it to the associated
covering space (`QOU.MathlibExt.LocalCocycleTransport`).  For a `C¹` path `γ` this transport is
the value at `1` of the fundamental solution of `U' = ω(γ)(γ') U`, `U 0 = 1`
(`transport_flatCocycle_eq`).

So the monodromy of the covering-space construction is the ODE monodromy used to define
`kzBraidRep`, and the gauge of `FlatGauge` intertwines the ODE transports of the two connections.

The proof: on a convex ball `B` on which `ω` is flat, `Φ_c(γ t)⁻¹ · U t` is constant in `t`
(`radialTransport` from a centre `c ∈ B`), because both factors solve the same linear ODE.  This
gives the local form of the lift, which `LocalCocycle.transport_eq_of_local` recognises.

Archimedean step: T3 `inverse_radial_mul_transport_eq`. The remaining 1 statement(s) of this file are one per module in the `ODETransport/` chain; import `QOU.Transcendental.MassTheory.KZHolonomy.ODETransport.TransportFlatCocycleEq` for all of them.

-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set Metric _root_.MathlibExt

variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]

/-- **Transport against radial transport.**  On a convex open set `B` on which `ω` is flat,
`Φ_c(γ t)⁻¹ · U t` takes the same value at both ends of any interval `[a, b] ⊆ [0,1]` on which
`γ` stays in `B`. -/
theorem inverse_radial_mul_transport_eq {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    {B : Set E} (hB : IsOpen B) (hconv : Convex ℝ B) (hfl : IsFlatOn ω ω' B) {c : E}
    (hc : c ∈ B) {γ γ' : ℝ → E}
    (hγd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt γ (γ' t) (Icc 0 1) t)
    {U : ℝ → A} (hU : IsTransport ω γ γ' U) {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1)
    (hγB : ∀ t ∈ Icc a b, γ t ∈ B) :
    Ring.inverse (radialTransport ω c (γ b)) * U b =
      Ring.inverse (radialTransport ω c (γ a)) * U a := by
  set Z : ℝ → A := fun t => Ring.inverse (radialTransport ω c (γ t)) * U t with hZ
  have hsub : Icc a b ⊆ Icc (0:ℝ) 1 := Icc_subset_Icc ha hb
  have hd : ∀ t ∈ Icc a b, HasDerivWithinAt Z 0 (Icc 0 1) t := by
    intro t ht
    have ht01 := hsub ht
    have hseg : ∀ s ∈ Icc (0:ℝ) 1, c + s • (γ t - c) ∈ B := fun s hs =>
      seg_mem_of_starConvex (hconv.starConvex hc) (hγB t ht) hs
    have hΦ : HasDerivWithinAt (fun s => radialTransport ω c (γ s))
        (ω (γ t) (γ' t) * radialTransport ω c (γ t)) (Icc 0 1) t := by
      have := (hasFDerivAt_radialTransport hB hfl hseg).comp_hasDerivWithinAt t (hγd t ht01)
      simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
        ContinuousLinearMap.mul_apply'] at this
      exact this
    obtain ⟨u, hu⟩ := isUnit_radialTransport_of_convex hconv hfl hc (hγB t ht)
    have hinv : HasFDerivAt (Ring.inverse : A → A)
        (-ContinuousLinearMap.mulLeftRight ℝ A ↑u⁻¹ ↑u⁻¹) (radialTransport ω c (γ t)) := by
      rw [← hu]; exact hasFDerivAt_ringInverse u
    have hprod := (hinv.comp_hasDerivWithinAt t hΦ).mul (hU.2 t ht01)
    convert hprod using 1
    · rfl
    simp only [Function.comp_apply, ContinuousLinearMap.neg_apply,
      ContinuousLinearMap.mulLeftRight_apply, ← hu, Ring.inverse_unit]
    simp only [mul_assoc, Units.mul_inv, mul_one, neg_mul]
    abel
  have hcont : ContinuousOn Z (Icc a b) := fun t ht =>
    ((hd t ht).continuousWithinAt).mono hsub
  have hconst := constant_of_has_deriv_right_zero hcont (fun t ht =>
    hasDerivWithinAt_Ici_of_Icc ⟨(hsub (Ico_subset_Icc_self ht)).1, lt_of_lt_of_le ht.2 hb⟩
      (hd t (Ico_subset_Icc_self ht))) b ⟨hab, le_rfl⟩
  exact hconst

/-- A unit of `A`, viewed in `Aˣᵐᵒᵖ` (and `1` for a non-unit). -/
noncomputable def opUnit (a : A) : Aˣᵐᵒᵖ := by
  classical
  exact if h : IsUnit a then MulOpposite.op h.unit else 1

theorem opUnit_val {a : A} (h : IsUnit a) : ((opUnit a).unop : A) = a := by
  rw [opUnit, dif_pos h]; rfl


end KZHolonomy
