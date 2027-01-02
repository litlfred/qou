import QOU.Transcendental.HyperbolicVolume.Smearing.ActQuotient
import MathlibExt.StraightDegree.OrientationSign
import QOU.Transcendental.HyperbolicVolume.Smearing.Connected
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2PiDivThreePos

/-!
# Two hyperbolic structures on one closed manifold: comparison of the volumes

Let a closed manifold `M` be a quotient `Γ\H³` and a quotient `Γ'\H³`, both by subgroups of `SL₂(ℂ)`. The two
orientations agree up to one sign, so the two fundamental classes do too, and they have the same `ℓ¹` seminorm. This
is the volume divided by `v₃`. So the first volume is at most the second.

Archimedean step: T3 closed_volume_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.LinearSimplices MathlibExt.StraightDegree
  MathlibExt.CycleClass MathlibExt.FundamentalClass MathlibExt.GromovSingularChains

/-- **The volume of one structure is at most the volume of the other.** -/
theorem closed_volume_le {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [MeasurableSpace M]
    [BorelSpace M] {p p' : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p) (Γ : Subgroup SL2)
    (hΓ : ∀ x y, p x = p y ↔ ∃ γ ∈ Γ, smulH γ x = y) (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (Γ' : Subgroup SL2) (hΓ' : ∀ x y, p' x = p' y ↔ ∃ γ ∈ Γ', smulH γ x = y) {μ μ' : Measure M}
    (hμ : Descends p H3.vol μ) (hμ' : Descends p' H3.vol μ') : μ univ ≤ μ' univ := by
  haveI : PreconnectedSpace M := ⟨by rw [← hs.range_eq]; exact isPreconnected_range p.continuous⟩
  haveI : Nonempty M := (inferInstance : Nonempty H3).map p
  have hcov := (Hyperbolic.quot hc hs Γ hΓ).cover
  have hcov' := (Hyperbolic.quot hc' hs' Γ' hΓ').cover
  obtain ⟨o, ho, -⟩ := hcov.exists_orientation (k := ℝ) Hyperbolic.full
  obtain ⟨o', ho', -⟩ := hcov'.exists_orientation (k := ℝ) Hyperbolic.full
  obtain ⟨z', hz'⟩ := absCls_surjective 2 (hcov'.fund Hyperbolic.full o')
  obtain ⟨s, hs1, hso⟩ : ∃ s : ℝ, |s| = 1 ∧ o.μ = s • o'.μ := by
    rcases eq_or_eq_neg_of_marks Hyperbolic.full Hyperbolic.full hcov hcov' ho ho' with e | e
    · exact ⟨1, abs_one, by rw [e, one_smul]⟩
    · exact ⟨-1, by simp, by rw [e, neg_smul, one_smul]⟩
  have hz : absCls 2 (s • z') = hcov.fund Hyperbolic.full o := by
    refine eq_of_toPoint (E := EuclideanSpace ℝ (Fin 3)) (by simp)
      (Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) fun x => ?_
    rw [toPoint_fundamentalClass, map_smul, map_smul, hz', toPoint_fundamentalClass, hso]
    rfl
  rw [volume_eq_mul_simplicialVolume hc hs Γ hΓ hμ ho hz, volume_eq_mul_simplicialVolume hc' hs' Γ' hΓ' hμ' ho' hz']
  have h3 := QOU.Knot.Cl_2_pi_div_three_pos
  refine ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left ?_ h3.le)
  have hs0 : s ≠ 0 := fun e => by rw [e, abs_zero] at hs1; exact zero_ne_one hs1
  have h1 := (abs_mul_gromovNorm_le (toGromov ℝ M 3 (s • z').1) (toGromov ℝ M 3 z'.1) (a := s⁻¹) (c := 1)
    (inv_ne_zero hs0) zero_le_one fun b hb => ⟨b, hb, by
      rw [one_mul, Submodule.coe_smul, map_smul, smul_smul, inv_mul_cancel₀ hs0, one_smul]⟩).2
  rwa [abs_inv, hs1, inv_one, one_mul, one_mul] at h1

end QOU.HyperbolicVolume
