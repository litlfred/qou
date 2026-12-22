import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.NatMulMasterErrLe
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# vdV Lemma 2a/2b in `L¹`: an instance of `WhiteheadInnerGaussianModel`

Per-term tail decay outside the `R`-window (from the continuum quadratic decay of
`whiteheadFunctional2` plus the grid ceiling and the logarithmic `masterErr` rate),
the window Taylor estimate (`Dw_window`), and the assembly with `R = t³`,
`t = N^{1/5}`.
-/

namespace QOU.Knot.WhiteheadInner

/-! The later statements are one per module under `WhiteheadInnerGaussianProof/`, in a chain whose end is
`QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.FinalLe`. Names and namespaces are unchanged. -/

open Real QOU.Knot.FigureEightVolume

theorem quad_out_ge {x y R s : ℝ} (hR : 0 ≤ R) (hs0 : 0 ≤ s)
    (hout : R < |x| ∨ (|x| ≤ R ∧ R < |y| ∧ 1 / 2 ≤ s)) :
    R ^ 2 ≤ x ^ 2 + s * (x + 2 * y) ^ 2 := by
  rcases hout with h | ⟨_, hy, hs⟩
  · have h1 : R ^ 2 ≤ x ^ 2 := by
      rw [← sq_abs x]; exact pow_le_pow_left₀ hR h.le 2
    have : 0 ≤ s * (x + 2 * y) ^ 2 := by positivity
    linarith
  · have h1 : R ^ 2 ≤ y ^ 2 := by
      rw [← sq_abs y]; exact pow_le_pow_left₀ hR hy.le 2
    have h2 : (1 / 2) * (x + 2 * y) ^ 2 ≤ s * (x + 2 * y) ^ 2 :=
      mul_le_mul_of_nonneg_right hs (by positivity)
    nlinarith [sq_nonneg (3 * x + 2 * y)]

/-- **Per-term tail decay (vdV Lemma 2b).** Outside the `R`-window,
`log S_{n,k} ≤ log S_centre − R²/(2N) + 4 + 4 N·masterErr N`. -/
theorem log_term_le_tail {N n k : ℕ} {R : ℝ} (hN : 24 ≤ N) (hnk : n + k ≤ N - 1)
    (hR : 0 ≤ R) (hRN : 24 * R ≤ N)
    (hout : R < |(n : ℝ) - N / 2| ∨ R < |(k : ℝ) - N / 4|) :
    Real.log (whiteheadTerm N n k)
      ≤ Real.log (whiteheadTerm N (N / 2) (N / 4)) - R ^ 2 / (2 * N) + 4
          + 4 * ((N : ℝ) * masterErr N) := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN0 : (N : ℝ) ≠ 0 := hNpos.ne'
  have hme := masterErr_nonneg N
  have hnkR : ((n : ℝ) + k) ≤ N - 1 := by
    have : n + k + 1 ≤ N := by omega
    have : ((n + k + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast this
    push_cast at this; linarith
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  set h : ℝ := π / N with hh
  have hhN : h * N = π := by rw [hh]; field_simp
  have hh0 : 0 < h := by positivity
  have hA := two_pi_log_whiteheadTerm_le_functional (by omega : 4 ≤ N) hnk
  have hu0 : 0 ≤ 2 * ((n : ℝ) * h) := by positivity
  have hv0 : 0 ≤ 2 * ((k : ℝ) * h) := by positivity
  have huv : 2 * ((n : ℝ) * h) + 2 * ((k : ℝ) * h) ≤ 2 * π := by
    have : ((n : ℝ) + k) * h ≤ N * h := mul_le_mul_of_nonneg_right (by linarith) hh0.le
    nlinarith
  have hD := functional2_decay hu0 hv0 huv
  have hCc := functional_centre_ge hN
  have hC0 := functional_le_two_pi_log_centre (by omega : 4 ≤ N)
  rw [← hh] at hCc hC0 hA
  -- the quadratic penalty in signed offsets
  set x : ℝ := (n : ℝ) - N / 2 with hx
  set y : ℝ := (k : ℝ) - N / 4 with hy
  set s : ℝ := Real.sin (2 * ((n : ℝ) * h) / 2) with hs
  have hs0 : 0 ≤ s := by
    apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
    have : (n : ℝ) * h ≤ N * h := mul_le_mul_of_nonneg_right (by linarith) hh0.le
    linarith
  have hP : (2 * ((n : ℝ) * h) - π) ^ 2 / (4 * π)
      + s / π * (2 * ((k : ℝ) * h) - (π - 2 * ((n : ℝ) * h) / 2)) ^ 2
      = π / (N : ℝ) ^ 2 * (x ^ 2 + s * (x + 2 * y) ^ 2) := by
    rw [hx, hy, hh]; field_simp; ring
  have hq : R ^ 2 ≤ x ^ 2 + s * (x + 2 * y) ^ 2 := by
    apply quad_out_ge hR hs0
    rcases hout with hxo | hyo
    · exact Or.inl hxo
    · rcases le_or_gt |x| R with hxR | hxR
      · refine Or.inr ⟨hxR, hyo, ?_⟩
        rw [hs]
        have hxh : |x * h| ≤ π / 24 := by
          rw [abs_mul, abs_of_pos hh0]
          have : R * h ≤ π / 24 := by
            rw [hh, mul_div_assoc', div_le_div_iff₀ hNpos (by norm_num)]; nlinarith
          calc |x| * h ≤ R * h := mul_le_mul_of_nonneg_right hxR hh0.le
            _ ≤ _ := this
        have heq : 2 * ((n : ℝ) * h) / 2 = π / 2 + x * h := by
          rw [hx]; linear_combination (1/2:ℝ) * hhN
        rw [heq]
        rw [abs_le] at hxh
        exact sin_ge_half (by linarith [hxh.1]) (by linarith [hxh.2])
      · exact Or.inl hxR
  have hPR : π * R ^ 2 / (N : ℝ) ^ 2 ≤ π / (N : ℝ) ^ 2 * (x ^ 2 + s * (x + 2 * y) ^ 2) := by
    rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right (by positivity)]
    exact mul_le_mul_of_nonneg_left hq hpi.le
  -- combine
  have key : (2 * π / N) * (Real.log (whiteheadTerm N n k)
      - Real.log (whiteheadTerm N (N / 2) (N / 4)))
      ≤ -(π * R ^ 2 / (N : ℝ) ^ 2) + 8 * h + 20 * masterErr N := by
    rw [mul_sub]; linarith
  have key2 : 2 * π * (Real.log (whiteheadTerm N n k)
      - Real.log (whiteheadTerm N (N / 2) (N / 4)))
      ≤ 2 * π * (-(R ^ 2 / (2 * N)) + 4 + 4 * ((N : ℝ) * masterErr N)) := by
    have := mul_le_mul_of_nonneg_left key hNpos.le
    have e1 : (N : ℝ) * ((2 * π / N) * (Real.log (whiteheadTerm N n k)
        - Real.log (whiteheadTerm N (N / 2) (N / 4))))
        = 2 * π * (Real.log (whiteheadTerm N n k)
        - Real.log (whiteheadTerm N (N / 2) (N / 4))) := by field_simp
    have e2 : (N : ℝ) * (-(π * R ^ 2 / (N : ℝ) ^ 2) + 8 * h + 20 * masterErr N)
        = 2 * π * (-(R ^ 2 / (2 * N)) + 4) + 20 * ((N : ℝ) * masterErr N) := by
      rw [hh]; field_simp; ring
    rw [e1, e2] at this
    have hNm : 0 ≤ (N : ℝ) * masterErr N := mul_nonneg hNpos.le hme
    have h20 : 20 * ((N : ℝ) * masterErr N) ≤ 2 * π * (4 * ((N : ℝ) * masterErr N)) := by
      have h24 : (20 : ℝ) ≤ 2 * π * 4 := by linarith
      calc 20 * ((N : ℝ) * masterErr N) ≤ (2 * π * 4) * ((N : ℝ) * masterErr N) :=
            mul_le_mul_of_nonneg_right h24 hNm
        _ = _ := by ring
    linarith
  have := le_of_mul_le_mul_left key2 (by positivity)
  linarith

theorem Qf_nonneg (x y : ℝ) : 0 ≤ Qf x y := by
  unfold Qf; nlinarith [sq_nonneg (x + y), sq_nonneg y]

theorem Qf_ge_out {x y R : ℝ} (hR : 0 ≤ R) (hout : R < |x| ∨ R < |y|) : R ^ 2 / 2 ≤ Qf x y := by
  unfold Qf
  rcases hout with h | h
  · have h1 : R ^ 2 ≤ x ^ 2 := by rw [← sq_abs x]; exact pow_le_pow_left₀ hR h.le 2
    nlinarith [sq_nonneg (x + 2 * y)]
  · have h1 : R ^ 2 ≤ y ^ 2 := by rw [← sq_abs y]; exact pow_le_pow_left₀ hR h.le 2
    nlinarith [sq_nonneg (x + y)]

end QOU.Knot.WhiteheadInner
