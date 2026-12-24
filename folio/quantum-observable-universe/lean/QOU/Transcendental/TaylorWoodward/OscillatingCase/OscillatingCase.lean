/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.Amplitude

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `oscillating_case`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

/-- **Taylor and Woodward, Theorem 9.0.6 (a)** -/
theorem oscillating_case {r : ℝ} (hr : 2 < r) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) {τ : Fin 4 → H3} (hτ : HasEdges (edge r n) τ) :
    CaseA r n := by
  intro hG
  have s : ∀ a b, edge r n a b = edge r n b a := fun a b => by unfold edge; rw [h.symm a b]
  have z : ∀ a, edge r n a a = 0 := fun a => by unfold edge; rw [h.diag a]; simp
  have G := gramDet_eq s z
  have m : toSpace (edge r n) ∈ EdgeSpace.tetDom := by
    rw [← edges_eq hτ]
    refine edges_mem fun e => hG ?_
    rw [G, ← edges_eq hτ, e, neg_zero]
  have t := tendsto_edgeAt hr n
  have ev := t.eventually (EdgeSpace.isOpen_tetDom.mem_nhds m)
  have R0 : ∀ k, 0 < level r k := fun k => MathlibExt.level_pos hr k
  refine ⟨ev.mono fun k hk => ?_, fun p hp => ?_⟩
  · obtain ⟨p, e⟩ := exists_points hk
    exact ⟨p, hasEdges_of (edgeAt_symm h.symm k) (edgeAt_diag r n k) e⟩
  · have h0 : Tendsto (fun k => Real.pi / level r k) atTop (𝓝[>] 0) :=
      tendsto_nhdsWithin_iff.2 ⟨(level_limits hr).1.const_div_atTop _, Eventually.of_forall fun k => div_pos Real.pi_pos (R0 k)⟩
    have P : Tendsto (fun k => Lab.pos (Real.pi / level r k) (labelsAt n k)) atTop (𝓝 (toSpace (edge r n))) := by
      simpa only [pos_labelsAt] using t
    have key := (good_phase m).comp h0 P (Eventually.of_forall fun k => ⟨trivial, adm_labelsAt h k⟩)
    have cg : Continuous EdgeSpace.gram := EdgeSpace.continuous_gram
    have A := amplitude (v := fun k => Lab.labValue (Real.pi / level r k) (labelsAt n k)) (g := fun k => (toSpace (edgeAt r n k)).gram)
      (φ := fun k => (toSpace (edgeAt r n k)).phase / (2 * (Real.pi / level r k)) + Real.pi / 4) m.2.2 ((cg.tendsto _).comp t)
      (key.congr fun k => by rw [Lab.serr, pos_labelsAt])
    refine A.congr' ?_
    filter_upwards [ev, hp] with k hk hpk
    have E := edges_eq hpk
    rw [symbolAt_eq h.symm h.diag r k (R0 k)]
    have e1 : phase (level r k) (edgeAt r n k) (p k) = (toSpace (edgeAt r n k)).phase / (2 * (Real.pi / level r k)) := by
      have := (R0 k).ne'
      have := Real.pi_pos.ne'
      rw [phase, angleSum_eq (edgeAt_symm h.symm k), vol_points (by rw [E]; exact hk.2.2), E, EdgeSpace.phase]
      field_simp
    have e2 : |gramDet (edge r n)| ^ (1 / 4 : ℝ) = √√(toSpace (edge r n)).gram := by
      rw [G, abs_neg, abs_of_pos m.2.2, Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul m.2.2.le]; norm_num
    rw [e1, e2]

end

end QOU.TaylorWoodward
