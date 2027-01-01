import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCone
import QOU.BraidsAndKnots.NeumannFrames.HoroTube
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SimplexIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import Mathlib.Analysis.Convex.Contractible

/-!
# Horoballs and tubes are open and contractible

Archimedean step: T1 idealNbhd_space
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **The topology of the neighbourhoods.** -/
theorem idealNbhd_space {κ s : ℝ} (hκ : 0 ≤ κ) (hs : 0 ≤ s) (h : SL2) :
    (∀ p, p ∈ idealNbhd h (horoTube κ s) ↔ p ∈ upperHalfSpace ∧ κ * ((toSL2C h • p) 0 ^ 2 + (toSL2C h • p) 1 ^ 2) + s < (toSL2C h • p) 2 ^ 2) ∧
      IsOpen (idealNbhd h (horoTube κ s)) ∧ ContractibleSpace (idealNbhd h (horoTube κ s)) := by
  obtain ⟨hC, hm⟩ := isIdealCone_horoTube hκ hs
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  have key : ∀ p, p ∈ idealNbhd h (horoTube κ s) ↔ p ∈ upperHalfSpace ∧ κ * ((toSL2C h • p) 0 ^ 2 + (toSL2C h • p) 1 ^ 2) + s < (toSL2C h • p) 2 ^ 2 := fun p => by
    refine and_congr_right fun hp => ?_
    rw [← hm _ (hsu _ p hp)]
    obtain ⟨y, rfl⟩ := exists_coordPt hp
    have hact : toSL2C h • coordPt y = coordPt (smulH h y) := (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH h y)
    obtain ⟨r, hr, e⟩ := liftH_smulH h y
    rw [hact, vol_integral_straightPt.1, vol_integral_straightPt.1, e]
    refine ⟨fun h1 => hC.smul hr h1, fun h1 => ?_⟩
    have := hC.smul (inv_pos.2 hr) h1
    rwa [smul_smul, inv_mul_cancel₀ hr.ne', one_smul] at this
  let M₀ : Set (Fin 3 → ℝ) := {p | p ∈ upperHalfSpace ∧ κ * (p 0 ^ 2 + p 1 ^ 2) + s < p 2 ^ 2}
  have hM₀ : ContractibleSpace M₀ := by
    refine StarConvex.contractibleSpace (x := ![0, 0, s + 1]) (fun p hp a b ha hb hab => ?_) ⟨![0, 0, s + 1], show (0 : ℝ) < s + 1 by linarith, ?_⟩
    swap
    · show κ * ((0 : ℝ) ^ 2 + 0 ^ 2) + s < (s + 1) ^ 2
      nlinarith
    obtain ⟨h1, h2⟩ := hp
    have h1' : 0 < p 2 := h1
    have e0 : (a • ![0, 0, s + 1] + b • p) 0 = b * p 0 := by simp
    have e1 : (a • ![0, 0, s + 1] + b • p) 1 = b * p 1 := by simp
    have e2 : (a • ![0, 0, s + 1] + b • p) 2 = a * (s + 1) + b * p 2 := by simp
    have h3 : s ≤ (s + 1) * p 2 := by
      by_contra hn
      push_neg at hn
      have h4 : s < p 2 ^ 2 := by nlinarith [mul_nonneg hκ (add_nonneg (sq_nonneg (p 0)) (sq_nonneg (p 1)))]
      nlinarith
    refine ⟨?_, ?_⟩
    · show 0 < (a • ![0, 0, s + 1] + b • p) 2
      rw [e2]
      rcases ha.eq_or_lt with rfl | ha
      · rw [zero_add] at hab; rw [hab]; linarith
      · have := mul_nonneg hb h1'.le; positivity
    · rw [e0, e1, e2]
      have h5 : s = a ^ 2 * s + 2 * (a * b) * s + b ^ 2 * s := by linear_combination (-(s * (a + b + 1))) * hab
      have h6 := mul_le_mul_of_nonneg_left h3 (mul_nonneg ha hb)
      have h7 : a ^ 2 * s ≤ a ^ 2 * (s + 1) ^ 2 := mul_le_mul_of_nonneg_left (by nlinarith) (sq_nonneg a)
      rcases hb.eq_or_lt with rfl | hb
      · rw [add_zero] at hab; subst hab; nlinarith
      · have h8 := mul_lt_mul_of_pos_left h2 (pow_pos hb 2)
        nlinarith
  have hcont : ∀ g : SL2C, ContinuousOn (fun p : Fin 3 → ℝ => g • p) upperHalfSpace := fun g p hp => by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt g p hp
    refine (hM.continuousAt.congr ?_).continuousWithinAt
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp] with r hr using (mobiusSMul_of_mem hr).symm
  have hopen : IsOpen (idealNbhd h (horoTube κ s)) := by
    have : idealNbhd h (horoTube κ s) = upperHalfSpace ∩ (fun p => toSL2C h • p) ⁻¹' {p | κ * (p 0 ^ 2 + p 1 ^ 2) + s < p 2 ^ 2} := Set.ext key
    rw [this]
    exact (hcont _).isOpen_inter_preimage isOpen_upperHalfSpace (isOpen_lt (by fun_prop) (by fun_prop))
  refine ⟨key, hopen, ?_⟩
  let e : idealNbhd h (horoTube κ s) ≃ₜ M₀ :=
    { toFun := fun p => ⟨toSL2C h • p.1, hsu _ _ p.2.1, ((key p).1 p.2).2⟩
      invFun := fun p => ⟨(toSL2C h)⁻¹ • p.1, (key _).2 ⟨hsu _ _ p.2.1, by rw [smul_inv_smul]; exact p.2.2⟩⟩
      left_inv := fun p => Subtype.ext (inv_smul_smul _ _)
      right_inv := fun p => Subtype.ext (smul_inv_smul _ _)
      continuous_toFun := Continuous.subtype_mk ((hcont _).comp_continuous continuous_subtype_val fun p => p.2.1) _
      continuous_invFun := Continuous.subtype_mk ((hcont _).comp_continuous continuous_subtype_val fun p => p.2.1) _ }
  exact e.contractibleSpace

end QOU.HyperbolicVolume.Neumann
