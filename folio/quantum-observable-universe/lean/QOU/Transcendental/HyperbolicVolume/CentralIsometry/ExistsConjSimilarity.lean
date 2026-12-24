import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolEqTopOfSmulH
import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHTmPrime

/-!
# Groups with a common commuting isometry: `exists_conj_similarity`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `exists_conj_similarity`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- Every `g ∈ SL₂(ℂ)` is conjugate to a similarity `(z, t) ↦ (m z + c, |m| t)` of `H³`, with `m = 1` or `c = 0`. -/
theorem exists_conj_similarity (g : SL2) : ∃ (h : SL2) (m c : ℂ), m ≠ 0 ∧ (m = 1 ∨ c = 0) ∧
    ∀ p, (smulH (h * g * h⁻¹) p).z = m * p.z + c ∧ (smulH (h * g * h⁻¹) p).t = ‖m‖ * p.t := by
  have exists_conj_upper : ∃ h : SL2, e10 (ent (h * g * h⁻¹)) = 0 := by
    by_cases hγ : e10 (ent g) = 0
    · exact ⟨1, by rw [one_mul, inv_one, mul_one]; exact hγ⟩
    · obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq
        ((e11 (ent g) - e00 (ent g)) ^ 2 + 4 * e10 (ent g) * e01 (ent g)) two_pos
      refine ⟨Jm * Tm (-((s - (e11 (ent g) - e00 (ent g))) / (2 * e10 (ent g)))), ?_⟩
      simp only [ent_mul, ent_inv, adj, Tm, Jm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
        e10_ofE, e11_ofE]
      field_simp
      linear_combination hs
  obtain ⟨h, hh⟩ := exists_conj_upper
  set k := h * g * h⁻¹ with hk
  have hα : e00 (ent k) ≠ 0 := fun h0 => by
    have := det_SL k; rw [h0, hh] at this; simp at this
  set m := (e00 (ent k)) ^ 2 with hm
  set c := m * (e01 (ent k) * (e00 (ent k))⁻¹) with hc
  have hm0 : m ≠ 0 := pow_ne_zero 2 hα
  have hact : ∀ p, (smulH k p).z = m * p.z + c ∧ (smulH k p).t = ‖m‖ * p.t := fun p => by
    conv => enter [1]; rw [factor_upper k hh hα, smulH_mul, smulH_Tm, smulH_Dm]
    conv => enter [2]; rw [factor_upper k hh hα, smulH_mul, smulH_Tm, smulH_Dm]
    refine ⟨?_, ?_⟩
    · change m * (p.z + e01 (ent k) * (e00 (ent k))⁻¹) = _
      rw [hc]; ring
    · rw [hm, norm_pow]; rfl
  by_cases hm1 : m = 1
  · exact ⟨h, m, c, hm0, Or.inl hm1, hact⟩
  · have h1 : 1 - m ≠ 0 := sub_ne_zero.2 fun e => hm1 e.symm
    refine ⟨Tm (-(c / (1 - m))) * h, m, 0, hm0, Or.inr rfl, fun p => ?_⟩
    have e1 : Tm (-(c / (1 - m))) * h * g * (Tm (-(c / (1 - m))) * h)⁻¹
        = Tm (-(c / (1 - m))) * (k * (Tm (-(c / (1 - m))))⁻¹) := by rw [hk]; group
    have e2 : smulH (Tm (-(c / (1 - m))))⁻¹ p = ⟨p.z + c / (1 - m), p.t, p.pos⟩ := by
      have e3 : smulH (Tm (-(c / (1 - m)))) ⟨p.z + c / (1 - m), p.t, p.pos⟩ = p := by
        rw [smulH_Tm']; exact H3.ext (add_neg_cancel_right _ _) rfl
      conv_lhs => rw [← e3, ← smulH_mul, inv_mul_cancel, smulH_one]
    rw [e1, smulH_mul, smulH_mul, e2, smulH_Tm']
    refine ⟨?_, (hact _).2⟩
    change (smulH k _).z + -(c / (1 - m)) = _
    rw [(hact _).1]; field_simp; ring

end QOU.HyperbolicVolume
