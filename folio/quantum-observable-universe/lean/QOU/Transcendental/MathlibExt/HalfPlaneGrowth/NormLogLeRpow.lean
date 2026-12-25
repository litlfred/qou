import Mathlib.Analysis.Complex.Hadamard
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Convexity for the logarithm

Hadamard's three lines theorem for `L(w) exp((w - s)²)`: the logarithm is bounded on the right
line and `O(log |t|)` on the left one, so it is `O((log |t|)^p)` with `p < 1` in between.

Step of `QOU.Transcendental.MathlibExt.HalfPlaneGrowth`; bean qou-pddf.

Archimedean step: T2 norm_log_le_rpow
-/

set_option autoImplicit false

namespace HalfPlaneGrowth

open Filter Topology Set Complex Metric

open Complex.HadamardThreeLines in
/-- Convexity improves the bound to a power of `log |t|` below the first. -/
theorem norm_log_le_rpow {L : ℂ → ℂ} {r σ₁ σ : ℝ} (hσ : r < σ) (hσ₁ : σ ≤ σ₁)
    (hL : DifferentiableOn ℂ L {s | r < s.re})
    (hb : ∀ s : ℂ, σ₁ < s.re → ‖L s‖ ≤ 1)
    (hK : ∀ σ, r < σ →
      ∃ K : ℝ, 1 ≤ K ∧ ∀ s : ℂ, σ ≤ s.re → ‖L s‖ ≤ K * (1 + Real.log (1 + |s.im|))) :
    ∃ B p : ℝ, p < 1 ∧ 0 ≤ B ∧
      ∀ s : ℂ, σ ≤ s.re → ‖L s‖ ≤ B * (1 + Real.log (1 + |s.im|)) ^ p := by
  set l := (r + σ) / 2
  set u := σ₁ + 1
  have hl : r < l := by simp only [l]; linarith
  have hlσ : l < σ := by simp only [l]; linarith
  have hul : l < u := by simp only [u]; linarith
  obtain ⟨K, hK1, hK⟩ := hK l hl
  set E := Real.exp ((u - l) ^ 2)
  have hE : 1 ≤ E := Real.one_le_exp (sq_nonneg _)
  set B := 2 * K * E
  have hB : 1 ≤ B := by simp only [B]; nlinarith
  set θ := (σ - l) / (u - l)
  have hθ : 0 < θ := div_pos (by linarith) (by linarith)
  have hθ1 : θ < 1 := (div_lt_one (by linarith)).2 (by simp only [u]; linarith)
  have hlog : ∀ t : ℝ, 0 ≤ Real.log (1 + |t|) := fun t =>
    Real.log_nonneg (by linarith [abs_nonneg t])
  refine ⟨B, 1 - θ, by linarith, by linarith, fun s hs => ?_⟩
  set ℓ := 1 + Real.log (1 + |s.im|)
  have hℓ : 1 ≤ ℓ := by have := hlog s.im; simp only [ℓ]; linarith
  rcases lt_or_ge u s.re with hsu | hsu
  · refine (hb s (by simp only [u] at hsu; linarith)).trans ?_
    have := Real.one_le_rpow hℓ (by linarith : 0 ≤ 1 - θ)
    nlinarith
  -- the localised function
  have hexp : ∀ w : ℂ, l ≤ w.re → w.re ≤ u →
      ‖exp ((w - s) ^ 2)‖ ≤ E * Real.exp (-(w.im - s.im) ^ 2) := fun w h1 h2 => by
    rw [norm_exp, ← Real.exp_add]
    refine Real.exp_le_exp.2 ?_
    have : ((w - s) ^ 2).re = (w.re - s.re) ^ 2 - (w.im - s.im) ^ 2 := by
      simp [sq]
    rw [this]
    have : (w.re - s.re) ^ 2 ≤ (u - l) ^ 2 := sq_le_sq' (by linarith) (by linarith)
    linarith
  have hG : ∀ w : ℂ, l ≤ w.re → w.re ≤ u → ‖L w * exp ((w - s) ^ 2)‖ ≤ B * ℓ := fun w h1 h2 => by
    set v := |w.im - s.im|
    have hv : 0 ≤ v := abs_nonneg _
    have e1 : 1 + Real.log (1 + |w.im|) ≤ ℓ + v := by
      have a : 1 + |w.im| ≤ (1 + |s.im|) * (1 + v) := by
        have := abs_sub_abs_le_abs_sub w.im s.im
        nlinarith [abs_nonneg s.im, mul_nonneg (abs_nonneg s.im) hv]
      have b := Real.log_le_log (by positivity) a
      rw [Real.log_mul (by positivity) (by positivity)] at b
      have c := Real.log_le_sub_one_of_pos (x := 1 + v) (by positivity)
      simp only [ℓ]; linarith
    have e2 : (ℓ + v) * Real.exp (-(w.im - s.im) ^ 2) ≤ 2 * ℓ := by
      rw [← sq_abs (w.im - s.im)]
      change (ℓ + v) * Real.exp (-v ^ 2) ≤ _
      rw [Real.exp_neg, ← div_eq_mul_inv, div_le_iff₀ (Real.exp_pos _)]
      have := Real.add_one_le_exp (v ^ 2)
      nlinarith [sq_nonneg (v - 1), mul_le_mul_of_nonneg_left this (by linarith : 0 ≤ 2 * ℓ),
        mul_nonneg (by linarith : 0 ≤ ℓ - 1) (sq_nonneg v)]
    rw [norm_mul]
    calc ‖L w‖ * ‖exp ((w - s) ^ 2)‖
        ≤ (K * (ℓ + v)) * (E * Real.exp (-(w.im - s.im) ^ 2)) := by
          refine mul_le_mul ((hK w h1).trans (by gcongr)) (hexp w h1 h2) (norm_nonneg _) ?_
          exact mul_nonneg (by linarith) (by linarith)
      _ = K * E * ((ℓ + v) * Real.exp (-(w.im - s.im) ^ 2)) := by ring
      _ ≤ K * E * (2 * ℓ) := by gcongr
      _ = B * ℓ := by simp only [B]; ring
  have hd : DifferentiableOn ℂ (fun w => L w * exp ((w - s) ^ 2)) {s | r < s.re} :=
    hL.mul (by fun_prop)
  have h3 := norm_le_interp_of_mem_verticalClosedStrip' (z := s) (a := B * ℓ) (b := B) hul
    ⟨by linarith, hsu⟩ (f := fun w => L w * exp ((w - s) ^ 2)) ?_ ?_ ?_ ?_
  · simp only [sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Complex.exp_zero,
      mul_one] at h3
    refine h3.trans ?_
    set θ' := (s.re - l) / (u - l)
    have hθ' : θ ≤ θ' := by 
      exact div_le_div_of_nonneg_right (by linarith) (by linarith)
    rw [Real.mul_rpow (by linarith) (by linarith), mul_right_comm, ← Real.rpow_add (by linarith)]
    simp only [sub_add_cancel, Real.rpow_one]
    gcongr
    try exact hℓ
  · refine DifferentiableOn.diffContOnCl (hd.mono fun w hw => ?_)
    have : closure (verticalStrip l u) ⊆ verticalClosedStrip l u :=
      closure_minimal (preimage_mono Ioo_subset_Icc_self) (isClosed_Icc.preimage continuous_re)
    exact hl.trans_le (this hw).1
  · refine ⟨B * ℓ, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hG w hw.1 hw.2
  · intro w hw
    have hw : w.re = l := hw
    exact hG w hw.ge (hw.le.trans hul.le)
  · intro w hw
    have hw : w.re = u := hw
    rw [norm_mul]
    calc _ ≤ 1 * (E * 1) := by
          refine mul_le_mul (hb w (by rw [hw]; simp [u])) ((hexp w (by linarith) hw.le).trans ?_)
            (norm_nonneg _) one_pos.le
          gcongr
          exact Real.exp_le_one_iff.2 (by nlinarith [sq_nonneg (w.im - s.im)])
      _ ≤ B := by simp only [B]; nlinarith

end HalfPlaneGrowth
