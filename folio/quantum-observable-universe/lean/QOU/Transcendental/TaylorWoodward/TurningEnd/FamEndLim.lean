/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningEnd.ProfWr

set_option autoImplicit false

/-!
# The Wronskian at the end of the range: `Fam.end_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

/-- the coordinates of the end point: the Wronskian of the exact and the approximate solution -/
theorem Fam.end_lim (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ) {u : ι → ℕ → ℝ} {N : ι → ℕ} {σ : ℝ} (hσ : 0 < σ) (hN : Tendsto (fun i => N i * e i) l (𝓝 σ))
    (hσρ : σ < ρ)
    (h0 : Tendsto (fun i => u i (N i) - ampl (a i) (N i * e i) * Real.cos (Ψ i (N i * e i) - Real.pi / 4)) l (𝓝 0))
    (h1 : Tendsto (fun i => u i (N i + 1) - ampl (a i) ((N i + 1 : ℕ) * e i) * Real.cos (Ψ i ((N i + 1 : ℕ) * e i) - Real.pi / 4)) l (𝓝 0)) :
    Tendsto (fun i => wrs (u i) (fun n => wave (a i) (Ψ i) (n * e i)) (N i)) l (𝓝 (I * exp (-(I * (Real.pi / 4 : ℝ))))) := by
  have hN1 : Tendsto (fun i => ((N i + 1 : ℕ) : ℝ) * e i) l (𝓝 σ) := by
    have := hN.add H.lim
    rw [add_zero] at this
    refine this.congr fun i => ?_
    push_cast; ring
  have hc := H.hc
  set g := c * (σ / 2) with hg
  have g0 : 0 < g := by positivity
  -- the phase difference
  have ev : ∀ᶠ i in l, 0 < e i ∧ g ≤ gap (a i) (N i * e i) ∧ g ≤ gap (a i) ((N i + 1 : ℕ) * e i) ∧
      0 ≤ Real.sin (Ψ i ((N i + 1 : ℕ) * e i) - Ψ i (N i * e i)) ∧ |Real.sin (Ψ i ((N i + 1 : ℕ) * e i) - Ψ i (N i * e i)) ^ 2 - gap (a i) (N i * e i)| ≤ 2 * C * e i ∧
        |gap (a i) ((N i + 1 : ℕ) * e i) - gap (a i) (N i * e i)| ≤ 2 * C * e i := by
    filter_upwards [H.loc, H.t_lim.eventually (gt_mem_nhds (by linarith : (0 : ℝ) < σ / 4)), hN.eventually (lt_mem_nhds (by linarith : 3 / 4 * σ < σ)),
      hN1.eventually (gt_mem_nhds hσρ)] with i h1 h2 h3 h4
    have e1 : ((N i + 1 : ℕ) : ℝ) * e i = N i * e i + e i := by push_cast; ring
    rw [e1] at h4 ⊢
    have e0 := h1.e0
    have m0 : (N i : ℝ) * e i ∈ Icc (t i) ρ := ⟨by linarith, by linarith⟩
    have m1 : (N i : ℝ) * e i + e i ∈ Icc (t i) ρ := ⟨by linarith, by linarith⟩
    have hC := H.hC
    obtain ⟨x, hx, hs⟩ := sin_phase h1.phase e0 (by linarith : t i < N i * e i) h4
    have l0 := h1.turn.lower m0
    have l1 := h1.turn.lower m1
    have gx : 0 ≤ gap (a i) x := by
      have := (h1.turn.coef.b0 x ⟨by linarith [hx.1], by linarith [hx.2]⟩)
      rw [gap, sub_nonneg]; exact (sq_le_one_iff_abs_le_one _).2 this
    have hs2 : Real.sin (Ψ i (N i * e i + e i) - Ψ i (N i * e i)) ^ 2 = gap (a i) x := by
      rw [hs, ← Real.rpow_natCast, ← Real.rpow_mul gx]; norm_num
    refine ⟨e0, ?_, ?_, by rw [hs]; exact Real.rpow_nonneg gx _, ?_, ?_⟩
    · refine le_trans (mul_le_mul_of_nonneg_left ?_ hc.le) l0; linarith
    · refine le_trans (mul_le_mul_of_nonneg_left ?_ hc.le) l1; linarith
    · rw [hs2]
      refine (h1.turn.lip m0 ⟨by linarith [hx.1], by linarith [hx.2]⟩).trans (mul_le_mul_of_nonneg_left ?_ (by linarith))
      rw [abs_of_pos (by linarith [hx.1])]; linarith [hx.2]
    · refine (h1.turn.lip m0 m1).trans (le_of_eq ?_)
      rw [add_sub_cancel_left, abs_of_pos e0]
  -- the main term
  have main : Tendsto (fun i => ampl (a i) (N i * e i) * ampl (a i) ((N i + 1 : ℕ) * e i) *
      Real.sin (Ψ i ((N i + 1 : ℕ) * e i) - Ψ i (N i * e i))) l (𝓝 1) := by
    have ratio : ∀ q : ι → ℝ, (∀ᶠ i in l, 0 < e i ∧ g ≤ gap (a i) (N i * e i) ∧ |q i - gap (a i) (N i * e i)| ≤ 2 * C * e i) →
        Tendsto (fun i => q i / gap (a i) (N i * e i)) l (𝓝 1) := fun q hq => by
      refine tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero' (g := fun i => 2 * C * e i / g) (Eventually.of_forall fun _ => norm_nonneg _) ?_ ?_)
      · filter_upwards [hq] with i ⟨h1, h2, h3⟩
        have p : 0 < gap (a i) (N i * e i) := g0.trans_le h2
        rw [div_sub_one p.ne', norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos p]
        exact div_le_div₀ ((abs_nonneg _).trans h3) h3 g0 h2
      · simpa using (H.lim.const_mul (2 * C)).div_const g
    have r1 := (ratio _ (ev.mono fun i h => ⟨h.1, h.2.1, h.2.2.2.2.2⟩)).rpow_const (p := -(1 / 4)) (Or.inl one_ne_zero)
    have r2 := (ratio _ (ev.mono fun i h => ⟨h.1, h.2.1, h.2.2.2.2.1⟩)).rpow_const (p := 1 / 2) (Or.inl one_ne_zero)
    have r := r1.mul r2
    rw [Real.one_rpow, Real.one_rpow, one_mul] at r
    refine r.congr' ?_
    filter_upwards [ev] with i ⟨h1, h2, h3, h4, h5, h6⟩
    have p : 0 < gap (a i) (N i * e i) := g0.trans_le h2
    have p1 : 0 < gap (a i) ((N i + 1 : ℕ) * e i) := g0.trans_le h3
    set s := Real.sin (Ψ i ((N i + 1 : ℕ) * e i) - Ψ i (N i * e i))
    have hs : (s ^ 2) ^ (1 / 2 : ℝ) = s := by rw [← Real.sqrt_eq_rpow, Real.sqrt_sq h4]
    rw [Real.div_rpow p1.le p.le, Real.div_rpow (sq_nonneg s) p.le, hs, ampl, ampl]
    have q : gap (a i) (N i * e i) ^ (-(1 / 4) : ℝ) * gap (a i) (N i * e i) ^ (-(1 / 4) : ℝ) * gap (a i) (N i * e i) ^ (1 / 2 : ℝ) = 1 := by
      rw [← Real.rpow_add p, ← Real.rpow_add p]; norm_num
    have n1 := (Real.rpow_pos_of_pos p (-(1 / 4))).ne'
    have n2 := (Real.rpow_pos_of_pos p (1 / 2)).ne'
    rw [div_mul_div_comm, div_eq_iff (mul_ne_zero n1 n2)]
    linear_combination -(gap (a i) ((N i + 1 : ℕ) * e i) ^ (-(1 / 4) : ℝ) * s) * q
  -- the errors
  have bd : ∀ (f : ι → ℝ), (∀ᶠ i in l, g ≤ gap (a i) (f i)) → ∀ {r : ι → ℝ}, Tendsto r l (𝓝 0) →
      Tendsto (fun i => (r i : ℂ) * wave (a i) (Ψ i) (f i)) l (𝓝 0) := fun f hf r hr => by
    refine squeeze_zero_norm' (a := fun i => |r i| * g ^ (-(1 / 4) : ℝ)) ?_ (by simpa using hr.abs.mul_const (g ^ (-(1 / 4) : ℝ)))
    filter_upwards [hf] with i h
    rw [norm_mul, norm_real, Real.norm_eq_abs, norm_wave (g0.trans_le h)]
    exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_nonpos g0 h (by norm_num)) (abs_nonneg _)
  have E1 := bd (fun i => N i * e i) (ev.mono fun i h => h.2.1) h1
  have E0 := bd (fun i => (N i + 1 : ℕ) * e i) (ev.mono fun i h => h.2.2.1) h0
  have M := ((continuous_ofReal.tendsto _).comp main).mul_const (I * exp (-(I * (Real.pi / 4 : ℝ))))
  have tot := (M.add E1).sub E0
  simp only [ofReal_one, one_mul, add_zero, sub_zero] at tot
  refine tot.congr fun i => ?_
  simp only [wrs, wr, MathlibExt.discreteWronskian, Function.comp_apply]
  set A := ampl (a i) (N i * e i)
  set B := ampl (a i) ((N i + 1 : ℕ) * e i)
  have w0 : wave (a i) (Ψ i) (N i * e i) = A * exp (-(I * Ψ i (N i * e i))) := rfl
  have w1 : wave (a i) (Ψ i) ((N i + 1 : ℕ) * e i) = B * exp (-(I * Ψ i ((N i + 1 : ℕ) * e i))) := rfl
  rw [w0, w1]
  set p := Ψ i (N i * e i)
  set q := Ψ i ((N i + 1 : ℕ) * e i)
  have id : ((Real.sin (q - p) : ℝ) : ℂ) * (I * exp (-(I * (Real.pi / 4 : ℝ)))) =
      (Real.cos (q - Real.pi / 4) : ℝ) * exp (-(I * p)) - (Real.cos (p - Real.pi / 4) : ℝ) * exp (-(I * q)) := by
    rw [ofReal_sin, ofReal_cos, ofReal_cos, Complex.sin, Complex.cos, Complex.cos]
    have x1 : exp (-((q - p : ℝ) : ℂ) * I) * exp (-(I * (Real.pi / 4 : ℝ))) = exp (-((q - Real.pi / 4 : ℝ) : ℂ) * I) * exp (-(I * p)) * exp (I * ((2 * p - Real.pi / 2 : ℝ) : ℂ)) := by
      rw [← exp_add, ← exp_add, ← exp_add]; congr 1; push_cast; ring
    have x2 : exp (((q - p : ℝ) : ℂ) * I) * exp (-(I * (Real.pi / 4 : ℝ))) = exp (((q - Real.pi / 4 : ℝ) : ℂ) * I) * exp (-(I * p)) := by
      rw [← exp_add, ← exp_add]; congr 1; push_cast; ring
    have x3 : exp (-((q - p : ℝ) : ℂ) * I) * exp (-(I * (Real.pi / 4 : ℝ))) = exp (((p - Real.pi / 4 : ℝ) : ℂ) * I) * exp (-(I * q)) := by
      rw [← exp_add, ← exp_add]; congr 1; push_cast; ring
    have x4 : exp (-((q - Real.pi / 4 : ℝ) : ℂ) * I) * exp (-(I * p)) = exp (-((p - Real.pi / 4 : ℝ) : ℂ) * I) * exp (-(I * q)) := by
      rw [← exp_add, ← exp_add]; congr 1; push_cast; ring
    linear_combination (-1 / 2 : ℂ) * x3 * (-1) * (-1) + 1 / 2 * x2 - 1 / 2 * x4 + (1 / 2 : ℂ) * (exp (-((q - p : ℝ) : ℂ) * I) - exp (((q - p : ℝ) : ℂ) * I)) * exp (-(I * (Real.pi / 4 : ℝ))) * I_sq
  push_cast at id ⊢
  linear_combination (A * B : ℂ) * id

end

end QOU.TaylorWoodward.TurningPoint
