/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.LocalRatio

set_option autoImplicit false

/-!
# The Airy scale: `Local.gap_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Local.gap_close (H : Local C c ρ T e t a a₁ a₂ a₃ Ψ) (h : t ≤ ρ) {y R : ℝ} (hy : 0 < y) (yR : y ≤ R)
    (h2 : pt e t a₁ y < ρ) (δ1 : unit e t a₁ ≤ 1) :
    |1 - a (pt e t a₁ y) - unit e t a₁ ^ 2 * y / 2| ≤ C / c ^ 2 * R ^ 2 * unit e t a₁ ^ 4 ∧
    |gap a (pt e t a₁ y) / unit e t a₁ ^ 2 - y| ≤ (2 * (C / c ^ 2 * R ^ 2) + (R + C / c ^ 2 * R ^ 2) ^ 2) * unit e t a₁ ^ 2 := by
  have hC := H.turn.hC
  have hc := H.turn.hc
  have u := H.unit_pos h
  obtain ⟨s1, s2⟩ := H.slp_mem h
  have hr := H.ratio h
  set δ := unit e t a₁ with hδ
  set w := slp t a₁ with hw
  have w0 : 0 < w := by linarith
  have ps : pt e t a₁ y - t = δ ^ 2 / w * y := by rw [pt, ← hδ, hr]; ring
  have p0 : 0 ≤ pt e t a₁ y - t := by rw [ps]; positivity
  have q := taylor_one (f := a) (f' := a₁) (f'' := a₂) (s := t) (t := pt e t a₁ y - t) (E := C) (by linarith) (fun x hx => ?_) (fun x hx => ?_) (fun x hx => ?_)
  rotate_left
  iterate 3
    rw [add_sub_cancel, uIcc_of_le (by linarith)] at hx
    have m : x ∈ Icc t ρ := ⟨hx.1, hx.2.trans h2.le⟩
    first
      | exact H.turn.coef.d0 x m
      | exact H.turn.coef.d1 x m
      | exact H.turn.coef.b2 x m
  rw [add_sub_cancel, H.turn.one, ps] at q
  have e1 : δ ^ 2 / w * y * a₁ t = -(δ ^ 2 * y / 2) := by
    have : a₁ t = -(w / 2) := by rw [hw, slp]; ring
    rw [this]; field_simp
  rw [e1] at q
  have B : C * (δ ^ 2 / w * y) ^ 2 ≤ C / c ^ 2 * R ^ 2 * δ ^ 4 := by
    have i1 : (δ ^ 2 / w) ^ 2 ≤ δ ^ 4 / c ^ 2 := by
      rw [div_pow]
      have : c ^ 2 ≤ w ^ 2 := pow_le_pow_left₀ hc.le (by linarith) 2
      calc _ ≤ (δ ^ 2) ^ 2 / c ^ 2 := div_le_div_of_nonneg_left (by positivity) (by positivity) this
        _ = _ := by ring
    have i2 : y ^ 2 ≤ R ^ 2 := pow_le_pow_left₀ hy.le yR 2
    calc _ = C * ((δ ^ 2 / w) ^ 2 * y ^ 2) := by ring
      _ ≤ C * (δ ^ 4 / c ^ 2 * R ^ 2) := mul_le_mul_of_nonneg_left (mul_le_mul i1 i2 (sq_nonneg _) (by positivity)) (by linarith)
      _ = _ := by ring
  have r1 : |1 - a (pt e t a₁ y) - δ ^ 2 * y / 2| ≤ C / c ^ 2 * R ^ 2 * δ ^ 4 := by
    refine le_trans (le_of_eq ?_) (q.trans B)
    rw [← abs_neg]; congr 1; ring
  refine ⟨r1, ?_⟩
  set b := 1 - a (pt e t a₁ y) with hb
  set L := C / c ^ 2 * R ^ 2 with hL
  have L0 : 0 ≤ L := by positivity
  have g : gap a (pt e t a₁ y) = 2 * b - b ^ 2 := by rw [hb, gap]; ring
  have d4 : δ ^ 4 ≤ δ ^ 2 := pow_le_pow_of_le_one u.le δ1 (by norm_num)
  have b1 : |b| ≤ (R + L) * δ ^ 2 := by
    have := abs_add_le (b - δ ^ 2 * y / 2) (δ ^ 2 * y / 2)
    rw [sub_add_cancel, abs_of_pos (by positivity : 0 < δ ^ 2 * y / 2)] at this
    have : δ ^ 2 * y / 2 ≤ R * δ ^ 2 := by nlinarith [sq_nonneg δ]
    have := mul_le_mul_of_nonneg_left d4 L0
    linarith
  have e2 : gap a (pt e t a₁ y) / δ ^ 2 - y = (2 * (b - δ ^ 2 * y / 2) - b ^ 2) / δ ^ 2 := by rw [g]; field_simp; ring
  rw [e2, abs_div, abs_of_pos (by positivity : 0 < δ ^ 2), div_le_iff₀ (by positivity)]
  refine (abs_sub _ _).trans ?_
  rw [abs_mul, abs_two, abs_of_nonneg (sq_nonneg b), ← sq_abs b]
  have := pow_le_pow_left₀ (abs_nonneg _) b1 2
  calc _ ≤ 2 * (L * δ ^ 4) + ((R + L) * δ ^ 2) ^ 2 := by linarith
    _ = _ := by ring

end

end QOU.TaylorWoodward.TurningPoint
