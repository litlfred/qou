import QOU.Transcendental.Zeta.CarlsonTheorem.DifferentiableAtM
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 14 of 15: `carlson_shifted`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 carlson_shifted
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem carlson_shifted {f : ℂ → ℂ} {C τ : ℝ} (hC : 0 ≤ C) (hτ0 : 0 ≤ τ) (hτ : τ < Real.pi)
    (hf : DifferentiableOn ℂ f {w | -1 < w.re})
    (hb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C * Real.exp (τ * ‖w‖))
    (h0 : ∀ n : ℕ, f n = 0) : ∀ w : ℂ, 0 ≤ w.re → f w = 0 := by
  set a := Real.pi - τ with ha
  have ha0 : 0 < a := by linarith
  set κ := 2 * a / Real.pi with hκ
  have hκ0 : 0 < κ := by positivity
  have hκa : κ * (Real.pi / 2) = a := by rw [hκ]; field_simp
  have hopen : IsOpen {w : ℂ | -1 < w.re} := isOpen_lt continuous_const continuous_re
  have h0' : ∀ k : ℤ, (k : ℂ) ∈ {w : ℂ | -1 < w.re} → f k = 0 := by
    intro k hk
    simp only [mem_setOf_eq, intCast_re] at hk
    have hk0 : (0 : ℤ) ≤ k := by
      have : (-1 : ℤ) < k := by exact_mod_cast hk
      omega
    have := h0 k.toNat
    rwa [show ((k.toNat : ℕ) : ℂ) = (k : ℂ) by exact_mod_cast Int.toNat_of_nonneg hk0] at this
  have hq : DifferentiableOn ℂ (quot f) {w | -1 < w.re} := fun w hw =>
    (differentiableAt_quot hopen hf h0' hw).differentiableWithinAt
  set ψ : ℂ → ℂ := fun w => quot f w * exp (-(κ : ℂ) * X w) with hψ
  have hψd : DifferentiableOn ℂ ψ {w | -1 < w.re} := fun w hw =>
    (hq w hw).mul (differentiableAt_M κ hw).differentiableWithinAt
  have hcl : closure {z : ℂ | 0 < z.re} ⊆ {w : ℂ | -1 < w.re} := by
    rw [closure_setOf_lt_re]
    intro w hw
    simp only [mem_setOf_eq] at hw ⊢
    linarith
  have hd : DiffContOnCl ℂ ψ {z | 0 < z.re} := (hψd.mono hcl).diffContOnCl
  set A := 4 * C + C * Real.exp (2 * τ) with hA
  have hA0 : 0 ≤ A := by have := Real.exp_pos (2 * τ); rw [hA]; positivity
  have hqb : ∀ z : ℂ, 0 ≤ z.re → ‖quot f z‖ ≤ A * Real.exp (τ * ‖z‖) := by
    intro z hz
    rcases le_or_gt 1 |z.im| with h | h
    · have h1 := norm_quot_far hb hC (by linarith : -1 ≤ z.re) h
      have e : Real.exp (-(Real.pi * |z.im|)) ≤ 1 :=
        Real.exp_le_one_iff.2 (by have := abs_nonneg z.im; nlinarith [Real.pi_pos])
      calc ‖quot f z‖ ≤ 4 * C * Real.exp (τ * ‖z‖) * Real.exp (-(Real.pi * |z.im|)) := h1
        _ ≤ 4 * C * Real.exp (τ * ‖z‖) * 1 := by gcongr
        _ ≤ A * Real.exp (τ * ‖z‖) := by
          rw [mul_one]
          apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
          rw [hA]; have := Real.exp_pos (2 * τ); nlinarith
    · have h1 := norm_quot_near hb hC hτ0 hq hz h.le
      calc ‖quot f z‖ ≤ C * Real.exp (τ * (‖z‖ + 2)) := h1
        _ = C * Real.exp (2 * τ) * Real.exp (τ * ‖z‖) := by
          rw [show τ * (‖z‖ + 2) = τ * ‖z‖ + 2 * τ by ring, Real.exp_add]; ring
        _ ≤ A * Real.exp (τ * ‖z‖) := by
          apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
          rw [hA]; linarith
  have hexp : ∃ c < (2 : ℝ), ∃ B,
      ψ =O[cobounded ℂ ⊓ 𝓟 {z | 0 < z.re}] fun z => Real.exp (B * ‖z‖ ^ c) := by
    refine ⟨1, one_lt_two, Real.pi, IsBigO.of_bound A ?_⟩
    refine eventually_inf_principal.2 (Eventually.of_forall fun z hz => ?_)
    have hz' : 0 ≤ z.re := le_of_lt hz
    rw [Real.rpow_one, Real.norm_of_nonneg (Real.exp_pos _).le]
    simp only [hψ, norm_mul]
    have h1 := hqb z hz'
    have h2 := norm_M_le hκ0.le hz'
    have h3 : Real.exp (κ * (Real.pi / 2) * |z.im|) ≤ Real.exp (a * ‖z‖) := by
      rw [hκa]; gcongr; exact abs_im_le_norm z
    calc ‖quot f z‖ * ‖exp (-(κ : ℂ) * X z)‖
        ≤ (A * Real.exp (τ * ‖z‖)) * Real.exp (a * ‖z‖) :=
          mul_le_mul h1 (h2.trans h3) (norm_nonneg _) (mul_nonneg hA0 (Real.exp_pos _).le)
      _ = A * Real.exp (Real.pi * ‖z‖) := by
          rw [mul_assoc, ← Real.exp_add, ha]; ring_nf
  have hre : SuperpolynomialDecay atTop Real.exp (fun x : ℝ => ‖ψ x‖) := by
    intro n
    have hlim : Tendsto (fun x : ℝ => A * Real.exp (-x)) atTop (𝓝 0) := by
      simpa using (Real.tendsto_exp_neg_atTop_nhds_zero).const_mul A
    refine squeeze_zero' (Eventually.of_forall fun x => by positivity) ?_ hlim
    set X0 := Real.exp ((n + τ + 1) / κ)
    filter_upwards [eventually_ge_atTop (max X0 1)] with x hx
    have hx1 : 1 ≤ x := le_trans (le_max_right _ _) hx
    have hx0 : 0 ≤ x := by linarith
    have hlog : (n + τ + 1) / κ ≤ Real.log (1 + x) := by
      rw [Real.le_log_iff_exp_le (by linarith)]
      linarith [le_max_left X0 1]
    have hlog' : n + τ + 1 ≤ κ * Real.log (1 + x) := (div_le_iff₀' hκ0).1 hlog
    have hL0 : 0 ≤ Real.log (1 + x) := Real.log_nonneg (by linarith)
    have hq' := hqb x (by simp [hx0])
    rw [Complex.norm_of_nonneg hx0] at hq'
    have hM : ‖exp (-(κ : ℂ) * X x)‖ = Real.exp (-(κ * ((1 + x) * Real.log (1 + x)))) := by
      rw [norm_M, X_re_ofReal hx0]
    simp only [hψ, norm_mul]
    rw [hM]
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    calc Real.exp x ^ n * (‖quot f x‖ * Real.exp (-(κ * ((1 + x) * Real.log (1 + x)))))
        ≤ Real.exp x ^ n * (A * Real.exp (τ * x) *
            Real.exp (-(κ * ((1 + x) * Real.log (1 + x))))) := by gcongr
      _ = A * Real.exp (n * x + τ * x - κ * ((1 + x) * Real.log (1 + x))) := by
          rw [← Real.exp_nat_mul, sub_eq_add_neg, Real.exp_add, Real.exp_add]; ring
      _ ≤ A * Real.exp (-x) := by
          gcongr
          nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ 1 + x) (sub_nonneg.2 hlog')]
  have him : ∃ D, ∀ y : ℝ, ‖ψ (y * I)‖ ≤ D := by
    refine ⟨4 * C + C * Real.exp (3 * τ + a), fun y => ?_⟩
    have hre0 : (0 : ℝ) ≤ ((y : ℂ) * I).re := by simp
    have hyim : ((y : ℂ) * I).im = y := by simp
    have hyn : ‖(y : ℂ) * I‖ = |y| := by simp
    simp only [hψ, norm_mul]
    have hM := norm_M_le hκ0.le hre0
    rw [hyim, hκa] at hM
    have hCe : 0 ≤ C * Real.exp (3 * τ + a) := mul_nonneg hC (Real.exp_pos _).le
    rcases le_or_gt 1 |y| with h | h
    · have hq1 := norm_quot_far hb hC (by linarith : -1 ≤ ((y : ℂ) * I).re) (by rwa [hyim])
      rw [hyim, hyn] at hq1
      have e1 : Real.exp (τ * |y|) * Real.exp (-(Real.pi * |y|)) * Real.exp (a * |y|) = 1 := by
        rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_zero]; congr 1; rw [ha]; ring
      calc ‖quot f (↑y * I)‖ * ‖exp (-(κ : ℂ) * X (↑y * I))‖
          ≤ (4 * C * Real.exp (τ * |y|) * Real.exp (-(Real.pi * |y|))) * Real.exp (a * |y|) :=
            mul_le_mul hq1 hM (norm_nonneg _) (by
              have := Real.exp_pos (τ * |y|); have := Real.exp_pos (-(Real.pi * |y|)); positivity)
        _ = 4 * C * (Real.exp (τ * |y|) * Real.exp (-(Real.pi * |y|)) * Real.exp (a * |y|)) := by
            ring
        _ = 4 * C := by rw [e1, mul_one]
        _ ≤ _ := by linarith
    · have hq2 := norm_quot_near hb hC hτ0 hq hre0 (by rw [hyim]; exact h.le)
      rw [hyn] at hq2
      have hy0 := abs_nonneg y
      calc ‖quot f (↑y * I)‖ * ‖exp (-(κ : ℂ) * X (↑y * I))‖
          ≤ C * Real.exp (τ * (|y| + 2)) * Real.exp (a * |y|) :=
            mul_le_mul hq2 hM (norm_nonneg _) (mul_nonneg hC (Real.exp_pos _).le)
        _ ≤ C * Real.exp (3 * τ) * Real.exp a := by
            have e1 : Real.exp (τ * (|y| + 2)) ≤ Real.exp (3 * τ) := Real.exp_le_exp.2 (by nlinarith)
            have e2 : Real.exp (a * |y|) ≤ Real.exp a := Real.exp_le_exp.2 (by nlinarith)
            exact mul_le_mul (mul_le_mul_of_nonneg_left e1 hC) e2 (Real.exp_pos _).le
              (mul_nonneg hC (Real.exp_pos _).le)
        _ = C * Real.exp (3 * τ + a) := by rw [Real.exp_add]; ring
        _ ≤ _ := by linarith
  have hzero :=
    PhragmenLindelof.eq_zero_on_right_half_plane_of_superexponential_decay hd hexp hre him
  intro w hw
  have hψw : ψ w = 0 := hzero hw
  have hqw : quot f w = 0 := by
    simp only [hψ] at hψw
    exact (mul_eq_zero.1 hψw).resolve_right (exp_ne_zero _)
  by_cases hS : S w = 0
  · obtain ⟨k, rfl⟩ := S_eq_zero_iff.1 hS
    exact h0' k (by simp only [mem_setOf_eq] at hw ⊢; linarith)
  · rw [quot_eq_of_ne hS, div_eq_zero_iff] at hqw
    exact hqw.resolve_right hS

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
