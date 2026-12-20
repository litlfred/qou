import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume

/-!
# `BorromeanVolume`, step 16 of 18: `psi_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 psi_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

set_option maxHeartbeats 1000000 in
/-- **Borromean brick B5a — the per-term ceiling (sorry-free).** For every
    surviving `l`, the B3c deviation target is at most the continuum saddle
    value plus the vanishing slack:
    `Ψ(l) ≤ 4·Cl₂(π/2) + borromeanSlack N`. Three cases: `2l+1 = N` and
    `2l = N` land on endpoint `clausen` values absorbed by the slack; the
    generic `2l ≥ N+1` case is the B4 max plus one log-sine cell. -/
theorem psi_le {N l : ℕ} (hN : 6 ≤ N) (hl1 : N / 2 ≤ l) (hl2 : l ≤ N - 1) :
    8 * (-clausen (2 * ((l : ℝ) * (π / N))) / 2)
      - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
      - 2 * (-clausen (2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))) / 2)
      ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + borromeanSlack N := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  have hsurv : N ≤ 2 * l + 1 := by omega
  have hcN1 : ((N - 1 : ℕ) : ℝ) = (N:ℝ) - 1 := by
    rw [Nat.cast_sub (by omega), Nat.cast_one]
  have hb : 2 * (((N - 1 : ℕ) : ℝ) * (π / N)) = 2 * π - 2 * (π / N) := by
    rw [hcN1]
    field_simp
  have hpos := Cl_2_pi_div_two_pos
  have hlog2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hcell0 : (0:ℝ) ≤ (π / N) * (|Real.log (2 * Real.sin (π / N))|
      + Real.log 2) :=
    mul_nonneg hh.le (add_nonneg (abs_nonneg _) hlog2)
  rcases lt_trichotomy (2 * l) N with hlt | heq | hgt
  · -- 2l+1 = N (N odd): both non-central sums land on endpoint values
    have hm : 2 * l + 1 - N = 0 := by omega
    have h2l : 2 * ((l:ℝ) * (π / N)) = π - π / N := by
      have h2l' : 2 * (l:ℝ) = (N:ℝ) - 1 := by
        have h : (2 * l : ℕ) = N - 1 := by omega
        have h' : ((2 * l : ℕ) : ℝ) = ((N - 1 : ℕ) : ℝ) := by
          exact_mod_cast congrArg (Nat.cast (R := ℝ)) h
        push_cast at h'
        rw [hcN1] at h'
        linarith
      calc 2 * ((l:ℝ) * (π / N)) = (2 * (l:ℝ)) * (π / N) := by ring
        _ = ((N:ℝ) - 1) * (π / N) := by rw [h2l']
        _ = π - π / N := by rw [sub_mul, hfield, one_mul]
    rw [hm, h2l, hb]
    simp only [Nat.cast_zero, zero_mul, mul_zero, clausen_zero]
    unfold borromeanSlack
    have ha1 := le_abs_self (clausen (2 * π - 2 * (π / N)))
    have ha2 := neg_abs_le (clausen (π - π / N))
    nlinarith [abs_nonneg (clausen (2 * (π / N))), hcell0]
  · -- 2l = N (N even): the central sum lands exactly on clausen(π) = 0
    have hm : 2 * l + 1 - N = 1 := by omega
    have h2l : 2 * ((l:ℝ) * (π / N)) = π := by
      have h2l' : 2 * (l:ℝ) = (N:ℝ) := by exact_mod_cast heq
      calc 2 * ((l:ℝ) * (π / N)) = (2 * (l:ℝ)) * (π / N) := by ring
        _ = (N:ℝ) * (π / N) := by rw [h2l']
        _ = π := hfield
    rw [hm, h2l, hb]
    simp only [Nat.cast_one, one_mul, clausen_pi]
    unfold borromeanSlack
    have ha1 := le_abs_self (clausen (2 * π - 2 * (π / N)))
    have ha2 := le_abs_self (clausen (2 * (π / N)))
    nlinarith [abs_nonneg (clausen (π - π / N)), hcell0]
  · -- generic 2l ≥ N+1: B4 max + one log-sine cell
    have hsurv1 : N + 1 ≤ 2 * l := by omega
    have h2lc : (N:ℝ) + 1 ≤ 2 * (l:ℝ) := by exact_mod_cast hsurv1
    have hlc : (l:ℝ) ≤ (N:ℝ) - 1 := by
      have h : ((l:ℕ):ℝ) ≤ ((N - 1 : ℕ):ℝ) := by exact_mod_cast hl2
      rwa [hcN1] at h
    have hcm : ((2 * l + 1 - N : ℕ) : ℝ) = 2 * (l:ℝ) + 1 - N := by
      rw [Nat.cast_sub hsurv]
      push_cast
      ring
    have hmem : (l:ℝ) * (π / N) ∈ Set.Icc (π / 2) π := by
      constructor
      · nlinarith [mul_le_mul_of_nonneg_right h2lc hh.le, hfield]
      · nlinarith [mul_le_mul_of_nonneg_right hlc hh.le, hfield, hh]
    have hG := borromeanFunctional_le hmem
    have hGexp : borromeanFunctional ((l:ℝ) * (π / N))
        = -4 * clausen (2 * ((l:ℝ) * (π / N)))
          + clausen (4 * ((l:ℝ) * (π / N)) - 2 * π) := rfl
    rw [hGexp] at hG
    -- the cell between the shifted and unshifted mirrored windows
    have h2m : 2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))
        = 2 * ((2 * ((l:ℝ) * (π / N)) - π) + π / N) := by
      rw [hcm]
      field_simp
      ring
    have hy1 : π / N ≤ 2 * ((l:ℝ) * (π / N)) - π := by
      nlinarith [mul_le_mul_of_nonneg_right h2lc hh.le, hfield]
    have hy2 : (2 * ((l:ℝ) * (π / N)) - π) + π / N ≤ π - π / N := by
      nlinarith [mul_le_mul_of_nonneg_right hlc hh.le, hfield]
    have hhπ2 : π / N ≤ π / 2 := by
      have h2N : (2:ℝ) ≤ N := by exact_mod_cast (by omega : 2 ≤ N)
      gcongr
    have hint := abs_integral_log_sin_cell_le hh hhπ2
      (a := 2 * ((l:ℝ) * (π / N)) - π)
      (b := (2 * ((l:ℝ) * (π / N)) - π) + π / N)
      (by linarith [hh]) hy1 hy2
    rw [integral_log_sin_window] at hint
    rw [abs_le] at hint
    rw [hb, h2m]
    unfold borromeanSlack
    have ha1 := le_abs_self (clausen (2 * π - 2 * (π / N)))
    have h4l : 4 * ((l:ℝ) * (π / N)) - 2 * π
        = 2 * (2 * ((l:ℝ) * (π / N)) - π) := by ring
    rw [h4l] at hG
    linarith [hG, hint.1, hint.2, ha1, abs_nonneg (clausen (2 * (π / N))),
      abs_nonneg (clausen (π - π / N)), hcell0]
end QOU.Knot.FigureEightVolume
