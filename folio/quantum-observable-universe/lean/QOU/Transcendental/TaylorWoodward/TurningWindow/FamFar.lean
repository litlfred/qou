/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWindow.FamMxLim

set_option autoImplicit false

/-!
# Passage from the far range to the Airy window: `Fam.far`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ} {S S' : ℝ → ℂ} {ω : ℂ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

/-- the exponent of the error far from the turning point -/
def farE (C c K Z : ℝ) : ℝ := Real.exp (farC C c K * √(2 * C) * Z ^ (-(3 / 2) : ℝ)) - 1

theorem Fam.far (K0 : 0 ≤ K) {u : ι → ℕ → ℝ} {N : ι → ℕ} {σ : ℝ} (hσ : 0 < σ) (hN : Tendsto (fun i => N i * e i) l (𝓝 σ)) (hσρ : σ < ρ)
    (hu : ∀ᶠ i in l, Rec (e i) K (a i) (u i) (N i)) {Z : ℝ} (hZ : 0 < Z) :
    ∀ᶠ i in l, meet e t a₁ Z i ≤ N i ∧ ‖wrs (u i) (fun n => wave (a i) (Ψ i) (n * e i)) (meet e t a₁ Z i) - wrs (u i) (fun n => wave (a i) (Ψ i) (n * e i)) (N i)‖ ≤
      farE C c K Z * ‖wrs (u i) (fun n => wave (a i) (Ψ i) (n * e i)) (N i)‖ := by
  have hc := H.hc
  have hC := H.hC
  have hN1 : Tendsto (fun i => ((N i + 1 : ℕ) : ℝ) * e i) l (𝓝 σ) := by
    have := hN.add H.lim
    rw [add_zero] at this
    refine this.congr fun i => ?_
    push_cast; ring
  have k1 : Tendsto (fun i => K * e i ^ 2) l (𝓝 0) := by simpa using (H.lim.pow 2).const_mul K
  have k2 : Tendsto (fun i => 4 * C * un e t a₁ i) l (𝓝 0) := by simpa using H.un_lim.const_mul (4 * C)
  have pm : Tendsto (fun i => pn e t a₁ i (mx e t a₁ Z i)) l (𝓝 0) := H.pn_lim tendsto_id (H.mx_lim hZ)
  filter_upwards [H.loc, H.t_le, hu, H.mx_mem hZ, hN1.eventually (gt_mem_nhds hσρ), k1.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2)),
    k2.eventually (gt_mem_nhds (by positivity : 0 < c * Z)), H.un_lim.eventually (gt_mem_nhds hZ), pm.eventually (gt_mem_nhds (by linarith : 0 < σ / 2)),
    hN.eventually (lt_mem_nhds (by linarith : σ / 2 < σ))] with i h1 h2 h3 ⟨e0, δ0, x1, x2, _⟩ h5 h6 h7 h8 h9 h10
  set δ := un e t a₁ i with hδ
  have pe : pn e t a₁ i (mx e t a₁ Z i) = meet e t a₁ Z i * e i := by
    show t i + e i / δ * (δ * (meet e t a₁ Z i - t i / e i)) = meet e t a₁ Z i * e i
    have := e0.ne'
    have := δ0.ne'
    field_simp; ring
  have pe' : (meet e t a₁ Z i : ℝ) * e i - t i = e i / δ * mx e t a₁ Z i := by rw [← pe]; exact add_sub_cancel_left _ _
  have le : meet e t a₁ Z i ≤ N i := by
    rw [pe] at h9
    have : (meet e t a₁ Z i : ℝ) < N i := lt_of_mul_lt_mul_right (h9.trans h10) e0.le
    exact_mod_cast this.le
  have r0 : 0 < e i / δ := div_pos e0 δ0
  have lo : e i / δ * Z ≤ meet e t a₁ Z i * e i - t i := by rw [pe']; exact mul_le_mul_of_nonneg_left x1 r0.le
  have key := h1.turn.far h1.phase e0 K0 h6.le h3 h5 (m := meet e t a₁ Z i) (by
      refine le_trans ?_ (mul_le_mul_of_nonneg_left lo hc.le)
      rw [show c * (e i / δ * Z) = c * Z / δ * e i by ring]
      exact mul_le_mul_of_nonneg_right ((le_div_iff₀ δ0).2 h7.le) e0.le) (by
      refine le_trans ?_ lo
      rw [show e i / δ * Z = Z / δ * e i by ring]
      exact le_mul_of_one_le_left e0.le ((one_le_div δ0).2 h8.le)) le
  refine ⟨le, key.trans (mul_le_mul_of_nonneg_right (sub_le_sub_right (Real.exp_le_exp.2 ?_) _) (norm_nonneg _))⟩
  have F0 : 0 ≤ farC C c K := by unfold farC; have := Real.rpow_nonneg hc.le (-(5 / 2)); positivity
  rw [mul_assoc, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ F0
  have w := h1.slp_mem h2
  have w0 : 0 < slp (t i) (a₁ i) := by linarith
  have cube : δ ^ 3 = slp (t i) (a₁ i) * e i := h1.unit_cube h2
  have m1 : (meet e t a₁ Z i * e i - t i) ^ (-(3 / 2) : ℝ) ≤ (e i / δ * Z) ^ (-(3 / 2) : ℝ) :=
    Real.rpow_le_rpow_of_nonpos (by positivity) lo (by norm_num)
  have m2 : e i * (e i / δ) ^ (-(3 / 2) : ℝ) = √(slp (t i) (a₁ i)) := by
    have q : slp (t i) (a₁ i) = δ ^ 3 / e i := by rw [cube]; field_simp
    have q1 : e i ^ (-(3 / 2) : ℝ) = e i ^ (-(1 / 2) : ℝ) / e i := by rw [← Real.rpow_sub_one e0.ne']; norm_num
    rw [q, Real.sqrt_eq_rpow, Real.div_rpow (by positivity) e0.le, Real.div_rpow e0.le δ0.le, ← Real.rpow_natCast, ← Real.rpow_mul δ0.le, q1,
      Real.rpow_neg e0.le, Real.rpow_neg δ0.le]
    norm_num
    field_simp
  calc e i * (meet e t a₁ Z i * e i - t i) ^ (-(3 / 2) : ℝ) ≤ e i * (e i / δ * Z) ^ (-(3 / 2) : ℝ) := mul_le_mul_of_nonneg_left m1 e0.le
    _ = √(slp (t i) (a₁ i)) * Z ^ (-(3 / 2) : ℝ) := by rw [Real.mul_rpow r0.le hZ.le, ← mul_assoc, m2]
    _ ≤ _ := mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt w.2) (Real.rpow_nonneg hZ.le _)

end

end QOU.TaylorWoodward.TurningPoint
