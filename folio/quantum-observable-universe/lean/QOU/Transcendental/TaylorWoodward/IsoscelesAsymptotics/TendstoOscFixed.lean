/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoFixed

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_osc_fixed`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

variable {Φ : IsoSpace → ℝ}

/-- **The oscillating function for a fixed first label.** -/
theorem tendsto_osc_fixed (H : IsoSeq l h n A B F f a b)
    (hΦ : ∀ y ∈ isoDom, HasDerivAt (fun s => Φ (shift y s)) (arcAngle ic y) 0)
    (hΦ0 : ∀ p : ℝ × ℝ × ℝ, Φ (0, p) = Real.pi * (p.1 + p.2.1 + p.2.2)) (j : ℕ) :
    Tendsto (fun i => sgn A B F i * osc ic Φ (h i) (pt (h i) (isoP (h i) (A i) (B i) (F i)) j)) l
      (𝓝 (waveAmp ic (0, (f, a, b)) * Real.cos ((j + 1 / 2) * arcAngle ic (0, (f, a, b)) - Real.pi / 4))) := by
  have dm := H.mem_dom
  set y₀ : IsoSpace := (0, (f, a, b)) with hy₀
  obtain ⟨C, hC, δ, hδ, tay⟩ := second_order_primitive (isCompact_singleton (x := y₀)) isOpen_isoDom
    (singleton_subset_iff.2 dm) (fun y hy => contDiffAt_ang (contDiffAt_ic (n := 3) hy) (ic_sq_lt hy)) hΦ
  rw [nhdsSet_singleton] at tay
  have cang : ContinuousAt (arcAngle ic) y₀ := (contDiffAt_ang (contDiffAt_ic (n := 0) dm) (ic_sq_lt dm)).continuousAt
  have cdx : ContinuousAt (dx (arcAngle ic)) y₀ := continuousAt_dx (contDiffAt_ang (contDiffAt_ic (n := 3) dm) (ic_sq_lt dm))
  have camp : ContinuousAt (waveAmp ic) y₀ := (contDiffAt_amp (contDiffAt_ic (n := 0) dm) (ic_sq_lt dm)).continuousAt
  set c : ℝ := 2 * j + 1 with hc
  have P0 := H.tendsto_pt 0
  simp only [zero_mul] at P0
  have sm : Tendsto (fun i => c * h i) l (𝓝 0) := by simpa using H.lim.const_mul c
  -- the phase
  set R : ι → ℝ := fun i => (Φ (c * h i, isoP (h i) (A i) (B i) (F i)) - Φ (0, isoP (h i) (A i) (B i) (F i))) / (2 * h i)
  have hR : Tendsto R l (𝓝 ((j + 1 / 2) * arcAngle ic y₀)) := by
    have m1 := (cang.tendsto.comp P0).const_mul (c / 2)
    have m2 := ((cdx.tendsto.comp P0).const_mul (c ^ 2 / 4)).mul H.lim
    have main := m1.add m2
    rw [mul_zero, add_zero, show c / 2 = (j : ℝ) + 1 / 2 by rw [hc]; ring] at main
    have err : Tendsto (fun i => C * c ^ 3 / 2 * h i ^ 2) l (𝓝 0) := by
      have := (H.lim.pow 2).const_mul (C * c ^ 3 / 2); simpa using this
    refine main.congr_dist (squeeze_zero' (.of_forall fun i => dist_nonneg) ?_ err)
    filter_upwards [P0.eventually tay, sm.abs.eventually (gt_mem_nhds (show |(0 : ℝ)| < δ by simpa using hδ))] with i e1 e2
    have hp := H.pos i
    have c0 : 0 < c := by rw [hc]; positivity
    have e3 := e1 (c * h i) e2
    have e4 : shift ((0, isoP (h i) (A i) (B i) (F i)) : IsoSpace) (c * h i) = (c * h i, isoP (h i) (A i) (B i) (F i)) := by
      simp [shift]
    rw [e4, abs_of_pos (mul_pos c0 hp)] at e3
    rw [dist_comm, Real.dist_eq]
    simp only [Function.comp]
    have e5 : R i - ((j + 1 / 2) * arcAngle ic (0, isoP (h i) (A i) (B i) (F i)) +
        c ^ 2 / 4 * dx (arcAngle ic) (0, isoP (h i) (A i) (B i) (F i)) * h i) =
        (Φ (c * h i, isoP (h i) (A i) (B i) (F i)) - Φ (0, isoP (h i) (A i) (B i) (F i)) -
          c * h i * arcAngle ic (0, isoP (h i) (A i) (B i) (F i)) -
          (c * h i) ^ 2 * dx (arcAngle ic) (0, isoP (h i) (A i) (B i) (F i)) / 2) / (2 * h i) := by
      rw [show (j : ℝ) + 1 / 2 = c / 2 by rw [hc]; ring]
      simp only [R]
      field_simp; ring
    rw [e5, abs_div, abs_of_pos (show 0 < 2 * h i by linarith), div_le_iff₀ (by linarith)]
    calc _ ≤ C * (c * h i) ^ 3 := e3
      _ = _ := by ring
  have hosc := (camp.tendsto.comp (H.tendsto_pt c)).mul
    ((Real.continuous_cos.tendsto _).comp (hR.sub_const (Real.pi / 4)))
  refine hosc.congr fun i => ?_
  have hp := H.pos i
  obtain ⟨T, hT⟩ := H.even i
  simp only [Function.comp]
  unfold osc pt
  rw [← hc]
  have ph : Φ (c * h i, isoP (h i) (A i) (B i) (F i)) / (2 * h i) + Real.pi / 4 =
      (R i - Real.pi / 4) + (T : ℤ) * Real.pi + (1 : ℤ) * (2 * Real.pi) := by
    have e : Φ (0, isoP (h i) (A i) (B i) (F i)) = Real.pi * (2 * T + 3) * h i := by
      rw [hΦ0]
      have : (A i : ℝ) + F i + B i = T + T := by exact_mod_cast hT
      unfold isoP len
      dsimp only
      linear_combination (Real.pi * h i) * this
    simp only [R]
    rw [e]
    push_cast
    field_simp; ring
  have sg : sgn A B F i = (-1) ^ T := by rw [sgn, hT]; congr 1; omega
  rw [ph, Real.cos_add_int_mul_two_pi, Real.cos_add_int_mul_pi, sg, zpow_natCast]
  rw [show ∀ x y s : ℝ, s * (x * (s * y)) = (s * s) * (x * y) by intros; ring, ← mul_pow]
  norm_num

end IsoSeq

end

end QOU.TaylorWoodward
