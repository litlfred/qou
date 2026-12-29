import QOU.Transcendental.MathlibExt.StateAxis.ArcMax
import QOU.Transcendental.MathlibExt.StateAxis.StripMax
import QOU.Transcendental.MathlibExt.StateAxis.SlopeTail
import QOU.Transcendental.MathlibExt.StateAxis.UpperEqAction
import QOU.Transcendental.MathlibExt.StateAxis.ReLogLe
import QOU.Transcendental.MathlibExt.StateHeight.LogOneAddExp
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The lower half of the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_right
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.StateHeight in
/-- **The half line from the saddle `r = −1 + ic` to the lower right**, for the knot `5₂` at `ζ = −1/b`: beyond a point near `r` the
exponent is at most its value at this point, and it decays linearly. -/
theorem bent_right {c : ℝ} (c0 : 0 < c) (c1 : c < 0.2745) (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s₀ : ℝ} (h0 : 0 ≤ s₀)
    (h1 : s₀ ≤ c / 2) {s : ℝ} (hs : s₀ ≤ s) :
    (0 ≤ (-1 + c * I + s * (1 - I)).im →
      upper 2 (-1) (-1 + c * I + s * (1 - I)) ≤ upper 2 (-1) (-1 + c * I + s₀ * (1 - I)) - max (s - 1) 0) ∧
    ((-1 + c * I + s * (1 - I)).im ≤ 0 →
      lower 1 (-1) (-1 + c * I + s * (1 - I)) ≤ upper 2 (-1) (-1 + c * I + s₀ * (1 - I)) - max (s - 1) 0) := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have re : ∀ s : ℝ, (-1 + c * I + s * (1 - I)).re = -1 + s := fun s => by simp
  have im : ∀ s : ℝ, (-1 + c * I + s * (1 - I)).im = c - s := fun s => by simp; ring
  obtain ⟨M, hM⟩ : ∃ M, M = upper 2 (-1) (-1 + c * I + s₀ * (1 - I)) := ⟨_, rfl⟩
  rw [← hM]
  -- the part next to the saddle
  have V2 : (1 - I) ^ 2 = -2 * I := by linear_combination I_sq
  have side : ∀ s : ℝ, 0 ≤ s → s ≤ c / 2 → 0 < (-1 + c * I + s * (1 - I)).im ∧
      0 ≤ ((1 - I) ^ 2).im * Real.sin (Real.pi * (-1 + c * I + s * (1 - I)).re) := fun s s0 s1 => by
    rw [im, re, V2]
    refine ⟨by linarith, ?_⟩
    have : Real.sin (Real.pi * (-1 + s)) = -Real.sin (Real.pi * s) := by
      rw [show Real.pi * (-1 + s) = Real.pi * s - Real.pi by ring, Real.sin_sub_pi]
    rw [this]
    have p := Real.sin_nonneg_of_nonneg_of_le_pi (x := Real.pi * s) (by positivity) (by nlinarith)
    simp; linarith
  have near₀ : ∀ s : ℝ, 0 ≤ s → s ≤ c / 2 → ((1 - I) * upperDer 2 (-1) (-1 + c * I + s * (1 - I))).re ≤ 0 := fun s s0 s1 => by
    refine (arc_max 2 (-1) (V := 1 - I) (L := c / 2) (by rw [V2]; simp) (by rw [crit]; simp) side s0 s1).1
  have near : ∀ s : ℝ, s₀ ≤ s → s ≤ c / 2 → ((1 - I) * upperDer 2 (-1) (-1 + c * I + s * (1 - I))).re ≤ 0 ∧
      upper 2 (-1) (-1 + c * I + s * (1 - I)) ≤ M := fun s s0 s1 => by
    have mv : ∀ u : ℝ, -1 + c * I + s₀ * (1 - I) + u * (1 - I) = -1 + c * I + ((s₀ + u : ℝ) : ℂ) * (1 - I) := fun u => by
      push_cast; ring
    have := arc_max 2 (-1) (V := 1 - I) (z₀ := -1 + c * I + s₀ * (1 - I)) (L := c / 2 - s₀) (by rw [V2]; simp) (near₀ s₀ h0 h1)
      (fun u u0 u1 => by rw [mv]; exact side _ (by linarith) (by linarith)) (s := s - s₀) (by linarith) (by linarith)
    rwa [mv, add_sub_cancel, ← hM] at this
  obtain ⟨n1, n2⟩ := near (c / 2) h1 le_rfl
  obtain ⟨p, hp⟩ : ∃ p, p = -1 + c * I + ((c / 2 : ℝ) : ℂ) * (1 - I) := ⟨_, rfl⟩
  have pr : p.re = -1 + c / 2 := by rw [hp, re]
  have pim : p.im = c / 2 := by rw [hp, im]; ring
  rw [← hp] at n1 n2
  have ps : |p.re| < 1 := by rw [pr, abs_lt]; constructor <;> linarith
  -- the strip
  have mid : ∀ s : ℝ, c / 2 ≤ s → s ≤ 1 → (0 ≤ (-1 + c * I + s * (1 - I)).im → upper 2 (-1) (-1 + c * I + s * (1 - I)) ≤ M) ∧
      ((-1 + c * I + s * (1 - I)).im ≤ 0 → lower 1 (-1) (-1 + c * I + s * (1 - I)) ≤ M) := fun s s0 s1 => by
    have e := upper_eq_action (A := 2) (D := 1) rfl (-1) (z := -1 + c * I + s * (1 - I)) (by
      rw [re, abs_lt]; constructor <;> linarith)
    have hU : upperDer 2 (-1) p = -I * actionDer 2 1 (-1) p := by
      rw [upperDer, actionDer, log_one_add_exp ps]; push_cast
      linear_combination (-(Real.pi * p) - Real.pi) * I_sq
    rcases eq_or_lt_of_le s0 with s0 | s0
    · have n := near s (by linarith) (by linarith)
      refine ⟨fun _ => n.2, fun h => ?_⟩
      rw [im] at h; linarith
    have t := strip_max (A := 2) (D := 1) rfl (m := -1) (z₀ := p) (by rw [pr]; linarith) (by rw [pr]; linarith)
      (s := c / 2 - s) (by rw [pr]; linarith) (by rw [pr]; linarith) (fun h => by linarith) (fun _ => by
        rw [show (1 + I) * actionDer 2 1 (-1) p = -((1 - I) * upperDer 2 (-1) p) by
          rw [hU]; linear_combination actionDer 2 1 (-1) p * I_sq, neg_re]
        linarith)
    rw [show p + ((c / 2 - s : ℝ) : ℂ) * (-1 + I) = -1 + c * I + s * (1 - I) by rw [hp]; push_cast; ring] at t
    have ep := (upper_eq_action (A := 2) (D := 1) rfl (-1) ps).1 (by rw [pim]; positivity)
    exact ⟨fun h => by rw [e.1 h]; linarith, fun h => by rw [e.2 h]; linarith⟩
  rcases le_total s 1 with s1 | s1
  · rw [max_eq_right (by linarith), sub_zero]
    rcases le_total s (c / 2) with s2 | s2
    · refine ⟨fun _ => (near s hs s2).2, fun h => ?_⟩
      rw [im] at h; linarith
    · exact mid s s2 s1
  · refine ⟨fun h => ?_, fun _ => ?_⟩
    · rw [im] at h; linarith
    have T := (slope_tail 1 (-1) (z₁ := -1 + c * I + ((1 : ℝ) : ℂ) * (1 - I)) (κ := 1)).2 (by rw [im]; linarith) (fun E hE => by
      rw [im] at hE
      rw [re, im]
      have a : Real.exp (Real.pi * (c - 1)) ≤ 1 / 2 := by
        have h1 := Real.add_one_le_exp (-(Real.pi * (c - 1)))
        have h2 : Real.exp (Real.pi * (c - 1)) * Real.exp (-(Real.pi * (c - 1))) = 1 := by
          rw [← Real.exp_add]; simp
        have h3 : 2 ≤ Real.exp (-(Real.pi * (c - 1))) := by nlinarith
        nlinarith [Real.exp_pos (Real.pi * (c - 1))]
      have b := abs_le.1 ((re_log_le (hE.trans a) (by norm_num)).trans (show _ ≤ (1.1 : ℝ) by norm_num))
      push_cast
      nlinarith [b.1]) (s - 1) (by linarith)
    rw [show -1 + c * I + ((1 : ℝ) : ℂ) * (1 - I) + ((s - 1 : ℝ) : ℂ) * (1 - I) = -1 + c * I + s * (1 - I) by
      push_cast; ring] at T
    have B := (mid 1 (by linarith) le_rfl).2 (by rw [im]; linarith)
    rw [max_eq_left (by linarith)]
    linarith

end Complex.StateAxis
