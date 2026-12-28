import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCone
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.HoroTubeMargin
import QOU.Transcendental.HyperbolicVolume.Smearing.StraightSystem
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Symmetry

/-!
# Points near a smaller neighbourhood of an ideal point, and straight simplices in it

Archimedean step: T1 idealNbhd_margin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume MathlibExt.StraightDegree

/-- **The margin.** All points that are close to the smaller neighbourhood are in the larger one. A straight simplex with its vertices in the
neighbourhood is contained in it. -/
theorem idealNbhd_margin {κ s : ℝ} (hκ : 0 ≤ κ) (hs : 0 ≤ s) (H : SL2) :
    (∃ δ : ℝ, 0 < δ ∧ ∀ y y' : H3, dist y y' < δ → coordPt y ∈ idealNbhd H (horoTube (4 * κ) (4 * s)) → coordPt y' ∈ idealNbhd H (horoTube κ s)) ∧
      ∀ {n : ℕ} (v : Fin (n + 1) → H3), (∀ i, coordPt (v i) ∈ idealNbhd H (horoTube κ s)) → ∀ t : Bary (Fin (n + 1)),
        coordPt (straight v t) ∈ idealNbhd H (horoTube κ s) := by
  have hm : ∀ {κ s : ℝ}, 0 ≤ κ → 0 ≤ s → ∀ y : H3, coordPt y ∈ idealNbhd H (horoTube κ s) ↔ liftH (smulH H y) ∈ horoTube κ s := fun {κ s} hκ hs y => by
    obtain ⟨hC, -⟩ := isIdealCone_horoTube hκ hs
    obtain ⟨r, hr, e⟩ := liftH_smulH H y
    show coordPt y ∈ upperHalfSpace ∧ hermAct (ent H) (hermVec (coordPt y)) ∈ _ ↔ _
    rw [vol_integral_straightPt.1, e, and_iff_right (coordPt_mem y)]
    refine ⟨fun h => hC.smul hr h, fun h => ?_⟩
    have := hC.smul (inv_pos.2 hr) h
    rwa [smul_smul, inv_mul_cancel₀ hr.ne', one_smul] at this
  constructor
  · obtain ⟨δ, hδ, h⟩ := horoTube_margin hκ hs
    refine ⟨δ, hδ, fun y y' hd hy => (hm hκ hs y').2 (h _ _ (by rwa [dist_smulH]) ((hm (by linarith) (by linarith) y).1 hy))⟩
  · intro n v hv t
    obtain ⟨hC, -⟩ := isIdealCone_horoTube hκ hs
    have hL : ∀ X Y : ℝ × ℂ × ℝ, hermAct (ent H) (X + Y) = hermAct (ent H) X + hermAct (ent H) Y := fun X Y => map_add (Hyperbolic.hermLin H) X Y
    have hLs : ∀ (r : ℝ) (X : ℝ × ℂ × ℝ), hermAct (ent H) (r • X) = r • hermAct (ent H) X := fun r X => map_smul (Hyperbolic.hermLin H) r X
    have hv' : ∀ i, hermAct (ent H) (hypVec (v i)) ∈ horoTube κ s := fun i => by
      have h1 := (hv i).2
      rw [vol_integral_straightPt.1] at h1
      rw [hypVec, hLs]; exact hC.smul (inv_pos.2 (v i).pos) h1
    have hsum : ∀ (I : Finset (Fin (n + 1))), (∀ i ∈ I, ((t i : NNReal) : ℝ) = 0) ∨ hermAct (ent H) (∑ i ∈ I, ((t i : NNReal) : ℝ) • hypVec (v i)) ∈ horoTube κ s := fun I => by
      induction I using Finset.induction_on with
      | empty => left; simp
      | insert a I ha ih =>
        rw [Finset.sum_insert ha, hL, hLs]
        rcases eq_or_lt_of_le (t a).2 with h0 | h0
        · rcases ih with h1 | h1
          · left; intro i hi
            rcases Finset.mem_insert.1 hi with rfl | hi
            exacts [h0.symm, h1 i hi]
          · right; rw [show ((t a : NNReal) : ℝ) = 0 from h0.symm, zero_smul, zero_add]; exact h1
        · right
          have h2 := hC.smul h0 (hv' a)
          rcases ih with h1 | h1
          · rw [Finset.sum_eq_zero fun i hi => by rw [h1 i hi, zero_smul], show hermAct (ent H) (0 : ℝ × ℂ × ℝ) = 0 from map_zero (Hyperbolic.hermLin H), add_zero]
            exact h2
          · exact hC.add h2 h1
    refine ⟨coordPt_mem _, ?_⟩
    rw [vol_integral_straightPt.1]
    rw [straight, liftH_rayPt, hLs]
    refine hC.smul (inv_pos.2 (pos_of_Q_pos (causal_comb v t) (Q_comb_pos v t)).2) ((hsum Finset.univ).resolve_left fun h0 => ?_)
    have h1 : ((∑ i, t i : NNReal) : ℝ) = 1 := by rw [show ∑ i, t i = 1 from t.2]; rfl
    rw [NNReal.coe_sum, Finset.sum_eq_zero fun i hi => h0 i hi] at h1
    exact zero_ne_one h1

end QOU.HyperbolicVolume.Neumann
