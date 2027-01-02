import QOU.Transcendental.Observations.QCollatzConvergence.Backward
import QOU.Transcendental.Observations.QCollatzConvergence.Forward
import QOU.Transcendental.Observations.QCollatzConvergence.CurvePoint
import Mathlib.Analysis.Calculus.Deriv.Polynomial

/-!
# One bound for the whole orbit on the whole curve

On the arc in the outer region the orbit contracts forwards, on the arc in the inner region it
contracts backwards. Both bounds grow at most like `1 / |d|` at the crossing points, and the weight
`wt` absorbs this.

Archimedean step: T3 `curve_bound`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- On the curve every polynomial of the orbit is bounded, after weighting, by one constant. -/
theorem curve_bound (f : ℕ → Polynomial ℤ) (w : ℕ → Bool) (N : ℕ)
    (hf : ∀ j, if w j then (Polynomial.X + 1) * f (j + 1)
        = (Polynomial.X ^ 2 + Polynomial.X + 1) * f j + Polynomial.X ^ N
      else (Polynomial.X + 1) * f (j + 1) = f j) :
    ∃ C : ℝ, ∀ j, ∀ v : ℂ, ‖v‖ = 1 →
      ‖wt v‖ * ‖Polynomial.aeval (phi v / v - 1) (f j)‖ ≤ C := by
  obtain ⟨F, hFf⟩ : ∃ F : ℕ → ℂ → ℂ, F = fun j q => Polynomial.aeval q (f j) := ⟨_, rfl⟩
  have hF : ∀ j, Differentiable ℂ (F j) := fun j => by
    rw [hFf]; exact (f j).differentiable_aeval
  have h : ∀ j q, if w j then (q + 1) * F (j + 1) q = (q ^ 2 + q + 1) * F j q + q ^ N
      else (q + 1) * F (j + 1) q = F j q := by
    intro j q
    have := hf j
    rw [hFf]
    cases hb : w j <;> simp only [hb, ite_true, ite_false, Bool.false_eq_true] at this ⊢
    · simpa using congrArg (Polynomial.aeval q) this
    · simpa using congrArg (Polynomial.aeval q) this
  suffices ∃ C : ℝ, ∀ j, ∀ v : ℂ, ‖v‖ = 1 → ‖wt v‖ * ‖F j (phi v / v - 1)‖ ≤ C by
    rw [hFf] at this; exact this
  obtain ⟨K, hK⟩ := (isCompact_closedBall (0 : ℂ) 3).exists_bound_of_continuousOn
    (hF 0).continuous.continuousOn
  have hK0 : 0 ≤ K := (norm_nonneg _).trans (hK 0 (by simp))
  refine ⟨32 * (K + 3 ^ N) + 256 * 3 ^ N, fun j v hv => ?_⟩
  obtain ⟨q, r, s, d, hq, hr, hs, hwt, hdle, hdge, hr4, hout, hin⟩ := curve_facts v hv
  rw [← hq, hwt]
  have hr0 : 0 ≤ r := hr ▸ norm_nonneg _
  have hs0 : 0 ≤ s := hs ▸ norm_nonneg _
  have hrle : r ≤ 2 := by nlinarith
  have hq3 : ‖q‖ ≤ 3 := by
    calc ‖q‖ = ‖(q + 1) - 1‖ := by ring_nf
      _ ≤ ‖q + 1‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ ≤ 3 := by rw [← hr, norm_one]; linarith
  have hS : ‖q ^ N‖ ≤ 3 ^ N := by rw [norm_pow]; exact pow_le_pow_left₀ (norm_nonneg _) hq3 N
  have h3N : (0 : ℝ) ≤ 3 ^ N := by positivity
  rcases lt_trichotomy d 0 with h0 | h0 | h0
  · -- inner arc
    obtain ⟨e1, e2⟩ := hin h0
    have hr1 : r < 1 := by nlinarith
    have hrs : r < s := by nlinarith
    have hs3 : s ≤ 3 := by
      rw [hs]
      calc ‖q ^ 2 + q + 1‖ = ‖(q + 1) ^ 2 - (q + 1) + 1‖ := by ring_nf
        _ ≤ ‖(q + 1) ^ 2‖ + ‖q + 1‖ + ‖(1 : ℂ)‖ :=
            (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
        _ ≤ 3 := by rw [norm_pow, ← hr, norm_one]; nlinarith
    have hs4 : 1 / 4 ≤ s := by
      by_contra hc
      push Not at hc
      have e : (1 : ℂ) = (q ^ 2 + q + 1) + ((q + 1) - (q + 1) ^ 2) := by ring
      have t1 := norm_add_le (q ^ 2 + q + 1) ((q + 1) - (q + 1) ^ 2)
      rw [← e, norm_one, ← hs] at t1
      have t2 := norm_sub_le (q + 1) ((q + 1) ^ 2)
      rw [norm_pow, ← hr] at t2
      nlinarith
    have hU : q ∈ U := ⟨by rw [← hr]; exact hr1, by rw [← hr, ← hs]; exact hrs⟩
    have := backward (fun i => F (j + i)) (fun i => hF _) (fun i => w (j + i))
      (S := fun q => q ^ N) (by fun_prop) (fun i q => h (j + i) q) hU
      (κ := -d / 16) (B := 4 * 3 ^ N) (by linarith) (by linarith)
      (by rw [← hr]; nlinarith) (by rw [← hr, ← hs]; nlinarith) (by positivity)
      (by rw [← hs]; exact hS.trans (by nlinarith))
    simp only [add_zero] at this
    rw [abs_of_neg h0]
    nlinarith
  · rw [h0]; simp; positivity
  · -- outer arc
    obtain ⟨e1, e2⟩ := hout h0
    have hr1 : 1 < r := by nlinarith
    have hrs : s < r := by nlinarith
    have := forward (fun j => F j q) w q (q ^ N) (d / 8) (by linarith) (by linarith)
      (by rw [← hr]; exact hr1.le) (by rw [← hr]; nlinarith) (by rw [← hr, ← hs]; nlinarith)
      (fun j => h j q) j
    have hk := hK q (by simpa using hq3)
    rw [abs_of_pos h0]
    have hk2 : d / 8 * ‖F 0 q‖ ≤ K := by nlinarith [norm_nonneg (F 0 q)]
    nlinarith

end QOU.Transcendental.Observations.QCollatz
