/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.DistLabels

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b): `flat_case`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

/-- **Taylor and Woodward, Theorem 9.0.6 (b)** -/
theorem flat_case {r : ℝ} (hr : 2 < r) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) : CaseB r n := by
  intro hG nf
  have s : ∀ a b, edge r n a b = edge r n b a := fun a b => by unfold edge; rw [h.symm a b]
  have z : ∀ a, edge r n a a = 0 := fun a => by unfold edge; rw [h.diag a]; simp
  have F := faces_edge hr h nf
  have g : gram (toSpace (edge r n)) = 0 := by have := gramDet_eq s z; linarith
  obtain ⟨p, q, r', S⟩ := flat_signs F g
  have mk : ∀ k, ∃ m : ℕ, _ := fun k => foldTwice_labels S.hp S.hq S.hr (adm_labelsAt h k)
  choose m hm using mk
  have R0 : ∀ k, 0 < level r k := fun k => MathlibExt.level_pos hr k
  have h0 : Tendsto (fun k => Real.pi / level r k) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.2 ⟨(level_limits hr).1.const_div_atTop _, Eventually.of_forall fun k => div_pos Real.pi_pos (R0 k)⟩
  have P : Tendsto (fun k => Lab.pos (Real.pi / level r k) (labelsAt n k)) atTop (𝓝 (toSpace (edge r n))) := by
    simpa only [pos_labelsAt] using tendsto_edgeAt hr n
  obtain ⟨D, hD, hd⟩ := dist_labels hr n
  have H : Flat atTop p q r' (toSpace (edge r n)) (fun k => Real.pi / level r k) (fun k => (labelsAt n k).1) m fun k => (labelsAt n k).2 :=
    ⟨h0, P, adm_labelsAt h, hm⟩
  have key := H.airy S F g hD (Eventually.of_forall hd)
  have fp : faceDet (edge r n) 0 1 2 * faceDet (edge r n) 0 1 3 * faceDet (edge r n) 0 2 3 * faceDet (edge r n) 1 2 3 =
      triDet (toSpace (edge r n)).1 (toSpace (edge r n)).2.2.1 (toSpace (edge r n)).2.2.2.1 * triDet (toSpace (edge r n)).1 (toSpace (edge r n)).2.2.2.2.1 (toSpace (edge r n)).2.2.2.2.2 *
        triDet (toSpace (edge r n)).2.1 (toSpace (edge r n)).2.2.1 (toSpace (edge r n)).2.2.2.2.1 * triDet (toSpace (edge r n)).2.1 (toSpace (edge r n)).2.2.2.1 (toSpace (edge r n)).2.2.2.2.2 := by
    simp only [faceDet, triDet, toSpace]; ring
  have c := key.const_mul (2 * Real.pi ^ (5 / 6 : ℝ))
  rw [unit_const F, ← mul_div_assoc, gamma_const, mul_div_mul_left _ _ (Real.rpow_pos_of_pos two_pos _).ne', ← fp] at c
  have c' := c.sub_const (Real.pi ^ (4 / 3 : ℝ) * 2 ^ (2 / 3 : ℝ) * 3 ^ (-2 / 3 : ℝ) / Real.Gamma (2 / 3) /
    (faceDet (edge r n) 0 1 2 * faceDet (edge r n) 0 1 3 * faceDet (edge r n) 0 2 3 * faceDet (edge r n) 1 2 3) ^ (1 / 12 : ℝ))
  rw [sub_self, tendsto_zero_iff_abs_tendsto_zero] at c'
  rw [tendsto_zero_iff_abs_tendsto_zero]
  refine c'.congr fun k => ?_
  have ps : |(-1 : ℝ) ^ m k| = 1 := by rw [abs_pow, abs_neg, abs_one, one_pow]
  have sq1 : ((-1 : ℝ) ^ m k) * (-1) ^ m k = 1 := by rw [← mul_pow]; norm_num
  -- the sign
  have cs : Real.cos (k * angleSum (edge r n) fun a b => n a b / 2) = (-1) ^ m k := by
    rw [angleSum_apply s]
    unfold edgeAngle
    rw [S.c01, S.c02, S.c12, S.c03, S.c13, S.c23, arccos_sign S.hp, arccos_sign S.hq, arccos_sign S.hr, arccos_sign (sign_mul S.hp S.hq), arccos_sign (sign_mul S.hp S.hr),
      arccos_sign (sign_mul S.hq S.hr), show (-1 : ℝ) ^ m k = Real.cos (m k * Real.pi) by simpa using (Real.cos_add_nat_mul_pi 0 (m k)).symm]
    congr 1
    have := hm k
    simp only [foldTwice] at this
    push_cast at this
    unfold half
    linear_combination (Real.pi / 4) * this
  -- the power of the level
  have pw : symbolAt r n k * level r k ^ (4 / 3 : ℝ) = 2 * Real.pi ^ (5 / 6 : ℝ) * (√((Real.pi / level r k) ^ (1 / 3 : ℝ)) * Lab.labValue (Real.pi / level r k) (labelsAt n k)) := by
    have e := symbolAt_eq h.symm h.diag r k (R0 k)
    have L := R0 k
    have p0 := Real.pi_pos
    have h1 : √((Real.pi / level r k) ^ (1 / 3 : ℝ)) = Real.pi ^ (1 / 6 : ℝ) / level r k ^ (1 / 6 : ℝ) := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (div_pos p0 L).le, Real.div_rpow p0.le L.le]; norm_num
    have h2 : Real.pi ^ (5 / 6 : ℝ) * Real.pi ^ (1 / 6 : ℝ) = Real.pi := by rw [← Real.rpow_add p0]; norm_num
    have h3 : level r k ^ (3 / 2 : ℝ) = level r k ^ (4 / 3 : ℝ) * level r k ^ (1 / 6 : ℝ) := by rw [← Real.rpow_add L]; norm_num
    have L6 := Real.rpow_pos_of_pos L (1 / 6)
    rw [h3] at e
    rw [h1]
    field_simp
    linear_combination e - 2 * Lab.labValue (Real.pi / level r k) (labelsAt n k) * h2
  simp only [Function.comp_apply]
  rw [pw, cs]
  have k0 : ∀ a b : ℝ, |a - b| = |(-1 : ℝ) ^ m k * a - (-1) ^ m k * b| := fun a b => by rw [← mul_sub, abs_mul, ps, one_mul]
  rw [k0]
  congr 1
  linear_combination (2 * Real.pi ^ (5 / 6 : ℝ) * (√((Real.pi / level r k) ^ (1 / 3 : ℝ)) * Lab.labValue (Real.pi / level r k) (labelsAt n k))) * sq1

end

end QOU.TaylorWoodward
