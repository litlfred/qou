import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# The 4₁ constant as an explicit per-level cut

`KashaevConstant` proves `⟨4₁⟩_N ∼ 3^{−1/4} N^{3/2} e^{N·Vol/2π}` as a limit. This file states the
same at every level `N ≥ 100`, for every window `W` with `12(W+1) ≤ N`, with an explicit
relative error `U(N, W)` built only from closed forms in `N` and `W`
(`kashaev_mem_model_cut`). No `eventually`: every threshold is a number.

* `log_kashaev_constant_cut`, `vol41_mem_constant_cut`: the log-scale and volume-scale cuts, with
  centre `ζ_N → −¼·log 3` (`tendsto_cutCentre`), valid whenever `U(N, W) < 1`.

**How sharp, numerically** (probes `computations/probes/kashaev_level_cut/constant_cut_table.py`,
`constant_cut_uscan.py`; not part of any proof). With the best `W`, `U < 1` only from about
`N = 10⁷` (`U ≈ 0.70`), `U ≈ 0.08` at `N = 10⁹`. Below that the lower half of the cut is vacuous and
the `O(1)` band of `KashaevSharpBand` is the better cut. The bottleneck is the cubic Taylor term
`16π²W³/(3N²)` of the window bound against the tails' need for `W² ≳ N log N`; removing it means
putting the cubic term into the model (the `1/N` correction), not tuning constants.

Archimedean step: T2 kashaev_mem_model_cut
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-- The window constant `B(N, W)`. -/
noncomputable def cutB (N W : ℕ) : ℝ :=
  84 / (N : ℝ) ^ 2 + 16 * π ^ 2 * (W : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2)
    + 4 * π * (W : ℝ) / N + 16 * π ^ 2 * (W : ℝ) / (6 * (N : ℝ) ^ 2)

/-- The window sits in `[3π/4, 11π/12]` once `12(W+1) ≤ N`. -/
theorem window_mem' {N W : ℕ} (hN : 12 ≤ N) (hW : 12 * (W + 1) ≤ N) {x : ℝ}
    (hx : x ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
        (((5 * N / 6 + W : ℕ) : ℝ) * π / N)) :
    3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hWk : W ≤ 5 * N / 6 := by omega
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h2
  have hWR : 12 * ((W : ℝ) + 1) ≤ N := by exact_mod_cast hW
  obtain ⟨hx1, hx2⟩ := hx
  rw [Nat.cast_sub hWk, Nat.cast_add] at *
  constructor
  · refine le_trans ?_ hx1
    rw [le_div_iff₀ hNR]; nlinarith
  · refine hx2.trans ?_
    rw [div_le_iff₀ hNR]; nlinarith

/-- `logKashaevErr` is `≤ 42/N²` on the window. -/
theorem logKashaevErr_le_window' {N W k' : ℕ} (hN : 12 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hk' : k' ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W)) :
    logKashaevErr N k' ≤ 42 / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hpi' := Real.pi_lt_d2
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk'
  have hmem : ((k' : ℕ) : ℝ) * π / N ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
      (((5 * N / 6 + W : ℕ) : ℝ) * π / N) := by
    constructor
    · apply div_le_div_of_nonneg_right _ hNR.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk1) hpi.le
    · apply div_le_div_of_nonneg_right _ hNR.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk2) hpi.le
  obtain ⟨hx1, hx2⟩ := window_mem' hN hW hmem
  have hs := quarter_le_sin hx1 hx2
  have hk'N : N ≤ 2 * k' := by omega
  have hk'R : (N : ℝ) ≤ 2 * k' := by exact_mod_cast hk'N
  have hk'pos : (0 : ℝ) < k' := by linarith
  unfold logKashaevErr
  have t1 : 1 / (144 * (k' : ℝ) ^ 2) ≤ 1 / (N : ℝ) ^ 2 := by
    apply one_div_le_one_div_of_le (by positivity); nlinarith
  have hs2 : 1 / 16 ≤ Real.sin ((k' : ℝ) * π / N) ^ 2 := by nlinarith
  have t3 : (π / N) ^ 2 / (12 * Real.sin ((k' : ℝ) * π / N) ^ 2) ≤ 16 * (π / N) ^ 2 / 12 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 0 ≤ (π / N) ^ 2 := sq_nonneg _
    nlinarith
  have e : (π / (N : ℝ)) ^ 2 = π ^ 2 / (N : ℝ) ^ 2 := by rw [div_pow]
  rw [e] at t3 ⊢
  have hpisq : π ^ 2 < 10 := by nlinarith
  have key : 2 * (1 / (N : ℝ) ^ 2 + 7 / 12 * (π ^ 2 / N ^ 2) + 16 * (π ^ 2 / N ^ 2) / 12)
      ≤ 42 / (N : ℝ) ^ 2 := by
    rw [show 2 * (1 / (N : ℝ) ^ 2 + 7 / 12 * (π ^ 2 / N ^ 2) + 16 * (π ^ 2 / N ^ 2) / 12)
        = (2 + 23 / 6 * π ^ 2) / (N : ℝ) ^ 2 by field_simp; ring]
    apply div_le_div_of_nonneg_right _ (by positivity); nlinarith
  linarith

/-- **The full-sum bound at an explicit level.** For every `N ≥ 100` and every window `W` with
`12(W+1) ≤ N`, `abs_kashaev_sub_model_le` holds at `w = ⌊(2N+2)/3⌋`, `M = 16`, `K = 4`, `B = cutB N W`. -/
theorem abs_kashaev_sub_model_le_explicit {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    |kashaev N
        - kashaevProd N (5 * N / 6)
          * (Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
             * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)))|
      ≤ kashaevProd N (5 * N / 6)
        * (((Real.exp (cutB N W) - 1)
              * (Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
                   * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6))
                 + gaussWindowErr (kashaevGaussCoeff N (5 * N / 6))
                     (kashaevTilt N (5 * N / 6)) (W))
            + gaussWindowErr (kashaevGaussCoeff N (5 * N / 6))
                (kashaevTilt N (5 * N / 6)) (W))
           + ((winSplit N : ℝ) / (N : ℝ) ^ 2
              + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
                / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ)
                   * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1)))
           + (N : ℝ) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ)
                                   / (Real.sqrt 3 * N)))
           + (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ)
                                   / N))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have hθ := abs_le.mp hθ_
  have hπN : π / N ≤ π / 100 :=
    div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  obtain ⟨_, hθhi⟩ := argmax_angle_mem (N := N) (by omega)
  unfold saddleAngle at hθ
  have hmemW : ∀ x ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
      (((5 * N / 6 + W : ℕ) : ℝ) * π / N), 3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 :=
    fun x hx => window_mem' (by omega) hW hx
  refine abs_kashaev_sub_model_le (M := 16) (K := 4) (by omega) (by omega)
    (by unfold winSplit; omega) (by unfold winSplit; omega) (by unfold winSplit; omega)
    (by unfold winSplit; omega) (by unfold winSplit; omega) (by omega) (by omega) (by omega)
    (by linarith) (by linarith) ?_ ?_ ?_ ?_
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    exact ⟨by linarith, by linarith⟩
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    have hs := quarter_le_sin h1 h2
    rw [div_le_iff₀ (by positivity)]; nlinarith
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    have hs := quarter_le_sin h1 h2
    rw [abs_div, abs_of_pos (by linarith : 0 < Real.sin x), div_le_iff₀ (by linarith)]
    have := Real.abs_cos_le_one x
    linarith
  · intro k' hk'
    have hkstar : 5 * N / 6 ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W) :=
      Finset.mem_Icc.mpr ⟨Nat.sub_le _ _, Nat.le_add_right _ _⟩
    have e1 := logKashaevErr_le_window' (by omega) hW hkstar
    have e2 := logKashaevErr_le_window' (by omega) hW hk'
    obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk'
    have hWk : W ≤ 5 * N / 6 := by omega
    have hd : |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ≤ W := by
      rw [abs_le]
      have a1 : ((5 * N / 6 - W : ℕ) : ℝ) ≤ k' := by exact_mod_cast hk1
      have a2 : (k' : ℝ) ≤ ((5 * N / 6 + W : ℕ) : ℝ) := by exact_mod_cast hk2
      rw [Nat.cast_sub hWk] at a1; push_cast at a2
      constructor <;> linarith
    have hd0 := abs_nonneg ((k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ))
    have hd3 : |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ^ 3 ≤ (W : ℝ) ^ 3 :=
      pow_le_pow_left₀ hd0 hd 3
    unfold cutB
    have t1 : 16 * π ^ 2 * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2)
        ≤ 16 * π ^ 2 * (W : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2) := by gcongr
    have t2 : 4 * π * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| / (N : ℝ)
        ≤ 4 * π * (W : ℝ) / N := by gcongr
    have t3 : 16 * π ^ 2 * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| / (6 * (N : ℝ) ^ 2)
        ≤ 16 * π ^ 2 * (W : ℝ) / (6 * (N : ℝ) ^ 2) := by gcongr
    have e3 : 42 / (N : ℝ) ^ 2 + 42 / (N : ℝ) ^ 2 = 84 / (N : ℝ) ^ 2 := by ring
    linarith

theorem below_le {N : ℕ} (hN : 100 ≤ N) :
      (winSplit N : ℝ) / (N : ℝ) ^ 2
        + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
          / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ)
             * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1)) ≤ 57 := by
  have hNR : (100 : ℝ) ≤ N := by exact_mod_cast hN
  have hw : winSplit N ≤ N := by unfold winSplit; omega
  have hwR : (winSplit N : ℝ) ≤ N := by exact_mod_cast hw
  have hD7 : 7 * (5 * N / 6 - winSplit N) ≥ N := by unfold winSplit; omega
  have hD8 : 8 * (5 * N / 6 - winSplit N - 1) ≥ N := by unfold winSplit; omega
  have hD1 : 1 ≤ 5 * N / 6 - winSplit N := by unfold winSplit; omega
  set D := 5 * N / 6 - winSplit N with hDdef
  have hD7R : (N : ℝ) ≤ 7 * (D : ℝ) := by exact_mod_cast hD7
  have hD8R : (N : ℝ) ≤ 8 * ((D : ℝ) - 1) := by
    have : ((8 * (D - 1) : ℕ) : ℝ) = 8 * ((D : ℝ) - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub hD1]; simp
    rw [← this]; exact_mod_cast hD8
  have hpi := Real.pi_gt_three
  have hs3 : Real.sqrt 3 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hs0 := Real.sqrt_nonneg 3
  have hDpos : (0 : ℝ) < D := by linarith
  have hD1pos : (0 : ℝ) < (D : ℝ) - 1 := by linarith
  have t1 : (winSplit N : ℝ) / (N : ℝ) ^ 2 ≤ 1 := by
    rw [div_le_one (by positivity)]; nlinarith
  have t2 : (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ)) / (π * (D : ℝ) * ((D : ℝ) - 1)) ≤ 56 := by
    rw [div_le_iff₀ (by positivity)]
    have hw0 : (0 : ℝ) ≤ winSplit N := Nat.cast_nonneg _
    have a1 : (winSplit N : ℝ) * (Real.sqrt 3 * N) ≤ N * (2 * N) := by
      apply mul_le_mul hwR (by nlinarith) (by positivity) (by positivity)
    have a2 : (N : ℝ) * N ≤ 56 * ((D : ℝ) * ((D : ℝ) - 1)) := by nlinarith
    nlinarith
  linarith

/-- `E/G = X + e^{L²/a}·Y·s`. -/
theorem gaussWindowErr_div_winG' {N W : ℕ} (hN : 6 ≤ N) :
    gaussWindowErr (kashaevGaussCoeff N (5 * N / 6)) (kashaevTilt N (5 * N / 6)) (W)
        / winG N
      = winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
          * (Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((W : ℝ) + 1) ^ 2 / 4)
            * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
                 / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4))))
          * winS N := by
  have hpi := Real.pi_pos
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  set L := kashaevTilt N (5 * N / 6) with hL
  have hapos : 0 < a := gaussCoeff_pos hN
  have hsq : 0 < Real.sqrt (π / a) := Real.sqrt_pos.mpr (by positivity)
  have hss : Real.sqrt (π / a) * winS N = 1 := by
    rw [winS, ← ha, ← Real.sqrt_mul (by positivity)]
    rw [show π / a * (a / π) = 1 by field_simp, Real.sqrt_one]
  have haL : a * (L / a) ^ 2 = L ^ 2 / a := by field_simp
  have hG : winG N = Real.exp (L ^ 2 / a) * Real.sqrt (π / a) := rfl
  rw [hG, div_eq_iff (by positivity)]
  unfold gaussWindowErr winX
  rw [← ha, haL]
  have e1 : Real.exp (L ^ 2 / a) * (Real.sqrt (π / a) * winS N) = Real.exp (L ^ 2 / a) := by
    rw [hss, mul_one]
  first
  | linear_combination (Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))) * Real.exp (L ^ 2 / a) ^ 2 * hss
  | linear_combination (-(Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))))) * Real.exp (L ^ 2 / a) ^ 2 * hss

/-- The `Y`-factor of the Gaussian window error at window `W`. -/
noncomputable def cutY (N W : ℕ) : ℝ :=
  Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((W : ℝ) + 1) ^ 2 / 4)
    * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
         / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)))

/-- The two tails at window `W`. -/
noncomputable def cutT (N W : ℕ) : ℝ :=
  (N : ℝ) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
    + (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))

/-- **The explicit relative error `U(N, W)`.** Every piece is a closed form in `N` and `W`. -/
noncomputable def cutU (N W : ℕ) : ℝ :=
  (Real.exp (cutB N W) - 1)
      * (1 + winX N
          + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * cutY N W * winS N)
    + (winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * cutY N W * winS N)
    + (57 + cutT N W) * winS N

/-- **`⟨4₁⟩_N` against its Gaussian model, at an explicit level.** -/
theorem abs_kashaev_div_sub_one_le {N W : ℕ} (hN100 : 100 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    |kashaev N / (kashaevProd N (5 * N / 6) * winG N) - 1| ≤ cutU N W := by
  have hmain := abs_kashaev_sub_model_le_explicit hN100 hW
  have hbel := below_le hN100
  have hN : 6 ≤ N := by omega
  have hpi := Real.pi_pos
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  set L := kashaevTilt N (5 * N / 6) with hL
  have hapos : 0 < a := gaussCoeff_pos hN
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hsq : 0 < Real.sqrt (π / a) := Real.sqrt_pos.mpr (by positivity)
  have hGpos : 0 < winG N := by unfold winG; positivity
  have hE1 : 1 ≤ Real.exp (L ^ 2 / a) := Real.one_le_exp (by positivity)
  have hGge : Real.sqrt (π / a) ≤ winG N := by
    unfold winG; rw [← ha, ← hL]; nlinarith
  have hS0 : 0 ≤ winS N := Real.sqrt_nonneg _
  have hss : Real.sqrt (π / a) * winS N = 1 := by
    rw [winS, ← ha, ← Real.sqrt_mul (by positivity)]
    rw [show π / a * (a / π) = 1 by field_simp, Real.sqrt_one]
  have hinvG : 1 / winG N ≤ winS N := by
    rw [div_le_iff₀ hGpos]; nlinarith
  have hB0 : 0 ≤ Real.exp (cutB N W) - 1 := by
    have : 0 ≤ cutB N W := by unfold cutB; positivity
    linarith [Real.one_le_exp this]
  set E := gaussWindowErr a L W with hEdef
  have hEG := gaussWindowErr_div_winG' (W := W) hN
  rw [← ha, ← hL] at hEG
  have hY0 : 0 ≤ cutY N W := by
    have hd : 0 < 1 - Real.exp (-a / 4) := by
      have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < a / 4)))
      rwa [show -(a / 4) = -a / 4 by ring] at this
    unfold cutY; rw [← ha]; positivity
  have hEGe : E / winG N = winX N + Real.exp (L ^ 2 / a) * cutY N W * winS N := by
    rw [hEG]; unfold cutY; rw [← ha]
  set R := (winSplit N : ℝ) / (N : ℝ) ^ 2
        + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
          / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ) * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1))
      with hRdef
  have hR0 : 0 ≤ R := by
    have hD : 2 ≤ 5 * N / 6 - winSplit N := by unfold winSplit; omega
    have : (1 : ℝ) ≤ ((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1 := by
      have : (2 : ℝ) ≤ ((5 * N / 6 - winSplit N : ℕ) : ℝ) := by exact_mod_cast hD
      linarith
    rw [hRdef]; positivity
  have hm0 : |kashaev N - kashaevProd N (5 * N / 6) * winG N|
      ≤ kashaevProd N (5 * N / 6) * (((Real.exp (cutB N W) - 1) * (winG N + E) + E) + R + cutT N W) := by
    refine hmain.trans (le_of_eq ?_); unfold cutT winG; rw [← ha, ← hL]; ring
  set G := winG N with hGdef
  have hm := hm0
  have hgG : 0 < kashaevProd N (5 * N / 6) * G := mul_pos hg hGpos
  have step1 : |kashaev N / (kashaevProd N (5 * N / 6) * G) - 1|
      = |kashaev N - kashaevProd N (5 * N / 6) * G| / (kashaevProd N (5 * N / 6) * G) := by
    rw [← abs_of_pos hgG, ← abs_div, abs_of_pos hgG, sub_div, div_self hgG.ne']
  have step2 : kashaevProd N (5 * N / 6) * (((Real.exp (cutB N W) - 1) * (G + E) + E) + R + cutT N W)
        / (kashaevProd N (5 * N / 6) * G)
      = (Real.exp (cutB N W) - 1) * (1 + E / G) + E / G + (R + cutT N W) * (1 / G) := by
    field_simp
    ring
  have hT0 : 0 ≤ cutT N W := by unfold cutT; positivity
  have hRT : (R + cutT N W) * (1 / G) ≤ (57 + cutT N W) * winS N := by
    have h1 : R + cutT N W ≤ 57 + cutT N W := by linarith
    have h0 : 0 ≤ 1 / G := by positivity
    calc (R + cutT N W) * (1 / G) ≤ (57 + cutT N W) * (1 / G) :=
          mul_le_mul_of_nonneg_right h1 h0
      _ ≤ (57 + cutT N W) * winS N := mul_le_mul_of_nonneg_left hinvG (by linarith)
  rw [step1]
  refine (div_le_div_of_nonneg_right hm hgG.le).trans ?_
  rw [step2, hEGe]
  unfold cutU
  rw [← ha, ← hL]
  linarith

/-- **The explicit model cut.** For every `N ≥ 100` and window `W` with `12(W+1) ≤ N`,
`g_{k*}·G_N·(1 − U) ≤ ⟨4₁⟩_N ≤ g_{k*}·G_N·(1 + U)`, `U = cutU N W`. -/
theorem kashaev_mem_model_cut {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    kashaevProd N (5 * N / 6) * winG N * (1 - cutU N W) ≤ kashaev N
      ∧ kashaev N ≤ kashaevProd N (5 * N / 6) * winG N * (1 + cutU N W) := by
  have h := abs_le.mp (abs_kashaev_div_sub_one_le hN hW)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hGpos : 0 < winG N := by
    have := gaussCoeff_pos (N := N) (by omega)
    unfold winG; have := Real.pi_pos; positivity
  have hgG : 0 < kashaevProd N (5 * N / 6) * winG N := mul_pos hg hGpos
  obtain ⟨h1, h2⟩ := h
  constructor
  · have := (le_div_iff₀ hgG).mp (by linarith : 1 - cutU N W ≤ kashaev N / (kashaevProd N (5 * N / 6) * winG N))
    linarith
  · have := (div_le_iff₀ hgG).mp (by linarith : kashaev N / (kashaevProd N (5 * N / 6) * winG N) ≤ 1 + cutU N W)
    linarith

/-- The explicit centre `ζ_N = (c_N − log N) + L²/a + ½·log(π/(N·a))`; `ζ_N → −¼·log 3`. -/
noncomputable def cutCentre (N : ℕ) : ℝ :=
  (bandCentre N - Real.log N)
    + kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6)
    + Real.log (π / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6))) / 2

/-- **The explicit log-scale cut with the constant.** For `N ≥ 100`, `12(W+1) ≤ N`, `U(N,W) < 1`:
`ζ_N − e_N + log(1−U) ≤ log⟨4₁⟩_N − N·Vol/2π − (3/2)·log N ≤ ζ_N + e_N + log(1+U)`. -/
theorem log_kashaev_constant_cut {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hU : cutU N W < 1) :
    cutCentre N - bandPeakErr N + Real.log (1 - cutU N W)
        ≤ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π) - 3 / 2 * Real.log N
      ∧ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π) - 3 / 2 * Real.log N
        ≤ cutCentre N + bandPeakErr N + Real.log (1 + cutU N W) := by
  have hpi := Real.pi_pos
  have hN6 : 6 ≤ N := by omega
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have ha := gaussCoeff_pos hN6
  have hU0 : 0 ≤ cutU N W := (abs_nonneg _).trans (abs_kashaev_div_sub_one_le hN hW)
  have hGpos : 0 < winG N := by unfold winG; positivity
  obtain ⟨hlo, hhi⟩ := kashaev_mem_model_cut hN hW
  have hpk := abs_le.mp (abs_log_peak_sub_vol_le hN6)
  have hlogG : Real.log (winG N)
      = kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6)
        + Real.log (π / kashaevGaussCoeff N (5 * N / 6)) / 2 := by
    unfold winG
    rw [Real.log_mul (Real.exp_pos _).ne' (Real.sqrt_pos.mpr (by positivity)).ne', Real.log_exp,
      Real.log_sqrt (by positivity)]
  have hsplit : Real.log (π / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6)))
      = Real.log (π / kashaevGaussCoeff N (5 * N / 6)) - Real.log N := by
    rw [show π / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6))
        = (π / kashaevGaussCoeff N (5 * N / 6)) / N by field_simp,
      Real.log_div (by positivity) hNR.ne']
  have hgG : 0 < kashaevProd N (5 * N / 6) * winG N := mul_pos hg hGpos
  have hlog_gG : Real.log (kashaevProd N (5 * N / 6) * winG N)
      = Real.log (kashaevProd N (5 * N / 6)) + Real.log (winG N) :=
    Real.log_mul hg.ne' hGpos.ne'
  have h1U : 0 < 1 - cutU N W := by linarith
  have hlow : 0 < kashaevProd N (5 * N / 6) * winG N * (1 - cutU N W) := mul_pos hgG h1U
  have hK : 0 < kashaev N := lt_of_lt_of_le hlow hlo
  have l1 : Real.log (kashaevProd N (5 * N / 6) * winG N) + Real.log (1 - cutU N W)
      ≤ Real.log (kashaev N) := by
    rw [← Real.log_mul hgG.ne' (by linarith)]
    exact Real.log_le_log hlow hlo
  have l2 : Real.log (kashaev N)
      ≤ Real.log (kashaevProd N (5 * N / 6) * winG N) + Real.log (1 + cutU N W) := by
    rw [← Real.log_mul hgG.ne' (by linarith)]
    exact Real.log_le_log hK hhi
  unfold cutCentre
  rw [hsplit]
  rw [hlog_gG, hlogG] at l1 l2
  constructor <;> linarith [hpk.1, hpk.2]

/-- **The explicit volume cut with the constant.** Same hypotheses; `Vol(4₁)` lies in
`(2π/N)·[log⟨4₁⟩_N − (3/2)log N − ζ_N − e_N − log(1+U), … + e_N − log(1−U)]`. -/
theorem vol41_mem_constant_cut {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hU : cutU N W < 1) :
    (2 * π / N) * (Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N - bandPeakErr N
        - Real.log (1 + cutU N W)) ≤ VOL_4_1
      ∧ VOL_4_1 ≤ (2 * π / N) * (Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N
          + bandPeakErr N - Real.log (1 - cutU N W)) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨h1, h2⟩ := log_kashaev_constant_cut hN hW hU
  have hk : (2 * π / N) * ((N : ℝ) * VOL_4_1 / (2 * π)) = VOL_4_1 := by field_simp
  have h0 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N - bandPeakErr N
          - Real.log (1 + cutU N W) ≤ (N : ℝ) * VOL_4_1 / (2 * π) by linarith) h0
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show (N : ℝ) * VOL_4_1 / (2 * π) ≤ Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N
          + bandPeakErr N - Real.log (1 - cutU N W) by linarith) h0
    linarith

/-- The centre tends to `−¼·log 3`, so the cut closes on the constant. -/
theorem tendsto_cutCentre : Tendsto cutCentre atTop (𝓝 (-(Real.log 3 / 4))) := by
  have hpi := Real.pi_pos
  have h3 : 0 < π * Real.sqrt 3 := by positivity
  have hl := ((Real.continuousAt_log (by positivity : π / (π * Real.sqrt 3) ≠ 0)).tendsto).comp
    ((tendsto_const_nhds (x := π)).div tendsto_N_mul_gaussCoeff h3.ne')
  have h := (tendsto_bandCentre_sub_log.add tendsto_tilt_sq_div_gaussCoeff).add (hl.div_const 2)
  have hv : (0 : ℝ) + 0 + Real.log (π / (π * Real.sqrt 3)) / 2 = -(Real.log 3 / 4) := by
    rw [show π / (π * Real.sqrt 3) = (Real.sqrt 3)⁻¹ by field_simp, Real.log_inv,
      Real.log_sqrt (by norm_num)]
    ring
  rw [hv] at h
  exact h

end QOU.Knot.FigureEightVolume
