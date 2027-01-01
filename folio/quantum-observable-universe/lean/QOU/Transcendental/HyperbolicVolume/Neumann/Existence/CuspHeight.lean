import QOU.BraidsAndKnots.NeumannFrames.CuspDataUnique
import QOU.BraidsAndKnots.NeumannFrames.CoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.HeightLe
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt

/-!
# The height function of the cusps

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 CuspData.exists_height
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The height function of the cusps.** It is continuous and invariant, it is the height in the coordinates of a cusp divided by the level in the
horoball of the cusp, and `1` outside the horoballs. -/
theorem CuspData.exists_height {Γ : Subgroup SL2C} (C : CuspData Γ) : ∃ H : (Fin 3 → ℝ) → ℝ, ContinuousOn H upperHalfSpace ∧
    (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, H (γ • p) = H p) ∧
    (∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace, C.T i < q 2 → H (γ • C.g i • q) = q 2 / C.T i) ∧
    (∀ p, 1 < H p → ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, C.T i < q 2 ∧ p = γ • C.g i • q) ∧ ∀ p, 1 ≤ H p := by
  have hex : ∀ p, ∃ s : ℝ, (∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace, C.T i < q 2 → p = γ • C.g i • q → s = q 2 / C.T i) ∧
      (1 < s → ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, C.T i < q 2 ∧ p = γ • C.g i • q) ∧ 1 ≤ s := fun p => by
    by_cases h : ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, C.T i < q 2 ∧ p = γ • C.g i • q
    · obtain ⟨i, γ, hγ, q, hq, h1, e⟩ := id h
      refine ⟨q 2 / C.T i, fun j γ' hγ' q' hq' h1' e' => ?_, fun _ => h, (one_le_div (C.T_pos i)).2 h1.le⟩
      obtain ⟨rfl, -, -, -, h2⟩ := C.coord_unique hγ hγ' hq hq' h1 h1' (e.symm.trans e')
      rw [h2]
    · exact ⟨1, fun i γ hγ q hq h1 e => (h ⟨i, γ, hγ, q, hq, h1, e⟩).elim, fun h => (lt_irrefl _ h).elim, le_rfl⟩
  choose H hH1 hH2 hH3 using hex
  have hval : ∀ i, ∀ γ ∈ Γ, ∀ q ∈ upperHalfSpace, C.T i < q 2 → H (γ • C.g i • q) = q 2 / C.T i := fun i γ hγ q hq h1 => hH1 _ i γ hγ q hq h1 rfl
  have hlip : ∀ y y' : H3, H (coordPt y) ≤ Real.exp (dist y y') * H (coordPt y') := fun y y' => by
    have hexp : 1 ≤ Real.exp (dist y y') := Real.one_le_exp dist_nonneg
    rcases (hH3 (coordPt y)).eq_or_lt with h1 | h1
    · rw [← h1]; exact one_le_mul_of_one_le_of_one_le hexp (hH3 _)
    · obtain ⟨i, γ, hγ, q, hq, h2, e⟩ := hH2 _ h1
      obtain ⟨S, hS1, hS2⟩ := exists_smul_coordPt (γ * C.g i)⁻¹
      have e1 : coordPt (S y) = q := by rw [← hS2, e, ← mul_smul γ, inv_smul_smul]
      have e2 : coordPt y' = γ • C.g i • coordPt (S y') := by rw [← hS2, ← mul_smul γ, smul_inv_smul]
      have h3 := (height_le_exp_dist (S y) (S y')).1
      rw [hS1] at h3
      have h4 : q 2 ≤ Real.exp (dist y y') * coordPt (S y') 2 := by rw [← e1]; exact h3
      rw [e, hval i γ hγ q hq h2, div_le_iff₀ (C.T_pos i), mul_assoc]
      refine h4.trans (mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le)
      rcases lt_or_ge (C.T i) (coordPt (S y') 2) with h5 | h5
      · rw [e2, hval i γ hγ _ (coordPt_mem _) h5, div_mul_cancel₀ _ (C.T_pos i).ne']
      · exact h5.trans (le_mul_of_one_le_left (C.T_pos i).le (hH3 _))
  refine ⟨H, ?_, fun γ hγ p hp => ?_, hval, hH2, hH3⟩
  · have hpos : ∀ p, 0 < H p := fun p => one_pos.trans_le (hH3 p)
    have h1 : LipschitzWith 1 fun y => Real.log (H (coordPt y)) := LipschitzWith.of_le_add fun y y' => by
      have := Real.log_le_log (hpos _) (hlip y y')
      rwa [Real.log_mul (Real.exp_pos _).ne' (hpos _).ne', Real.log_exp, add_comm] at this
    have h2 : Continuous fun y => H (coordPt y) := (Real.continuous_exp.comp h1.continuous).congr fun y => Real.exp_log (hpos _)
    rw [continuousOn_iff_continuous_restrict]
    refine (h2.comp vecHomeo.symm.continuous).congr fun p => ?_
    show H (vecHomeo (vecHomeo.symm p)).1 = H p.1
    rw [Homeomorph.apply_symm_apply]
  · have key : ∀ δ ∈ Γ, ∀ p, 1 < H p → H (δ • p) = H p := fun δ hδ p h1 => by
      obtain ⟨i, γ', hγ', q, hq, h2, e⟩ := hH2 p h1
      rw [e, ← mul_smul, hval i _ (mul_mem hδ hγ') q hq h2, hval i _ hγ' q hq h2]
    rcases (hH3 p).eq_or_lt with h1 | h1
    · rcases (hH3 (γ • p)).eq_or_lt with h2 | h2
      · rw [← h1, ← h2]
      · have := key γ⁻¹ (inv_mem hγ) _ h2
        rwa [inv_smul_smul, eq_comm] at this
    · exact key γ hγ p h1

end QOU.HyperbolicVolume.Neumann
