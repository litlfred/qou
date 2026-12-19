import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.BorromeanTermScSqueeze

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 11 of 12: `tendsto_figureEight_via_scHermiteHadamard`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T2 tendsto_figureEight_via_scHermiteHadamard
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-- **Corollary 1 ($4_1$ Volume Limit via Concave Hermite–Hadamard):**
Short proof of `(2π/N) * log ⟨4₁⟩_N → 2 * Cl₂(π/3)` driven by `figureEight_term_sc_squeeze` with
upper slack `4 * scUpperSlack N`. -/
theorem tendsto_figureEight_via_scHermiteHadamard :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N))
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
  /- **Single-Line Multi-Window Squeeze for $4_1$ (`[(+2, k)]`):**
  Applies `scLinearComb_squeeze` to `figureEightWeights k`, bounding the scaled Kashaev term-log
  with asymmetric upper slack `2 * scUpperSlack N` (zero `log(sin(π/N))` blow-up!). -/
  have figureEight_term_sc_squeeze {N k : ℕ} (hN : 6 ≤ N) (hkN : k ≤ N - 1) :
      -2 * scLowerSlack N ≤
          (π / N) * Real.log (kashaevProd N k) - 2 * scPrimitive ((k : ℝ) * (π / N)) ∧
        (π / N) * Real.log (kashaevProd N k) - 2 * scPrimitive ((k : ℝ) * (π / N)) ≤
          2 * scUpperSlack N := by
    have hsq := scLinearComb_squeeze scPrimitive scHalfLogChord (π / N)
      (scLowerSlack N) (scUpperSlack N) (figureEightWeights k) fun p hp => by
        simp only [figureEightWeights, List.mem_singleton] at hp
        subst hp
        exact sc_prefixSum_bounds_all_k hN hkN
    simp only [scDiscreteComb_figureEight, scPrimitiveComb_figureEight,
      scAsymLowerErr_figureEight, scAsymUpperErr_figureEight] at hsq
    have hlog : (π / N) * Real.log (kashaevProd N k) =
        2 * ((π / N) * prefixGridSum scHalfLogChord (π / N) k) := by
      rw [log_kashaevProd (by omega : k < N)]
      unfold prefixGridSum scHalfLogChord
      ring
    rw [hlog]
    exact ⟨by linarith [hsq.1], by linarith [hsq.2]⟩
  have hpi := Real.pi_pos
  have hlogN : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N)
      Filter.atTop (nhds 0) := by
    have h1 := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Filter.Tendsto.const_mul (2 * π) (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    exact h2.congr fun N => by simp only [Function.comp_apply, id_eq]; ring
  have hsaddle : Filter.Tendsto (fun N : ℕ => 2 * ((↑(5 * N / 6) : ℝ) * (π / N)))
      Filter.atTop (nhds (5 * π / 3)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (5 * π / 3)
    have hlow := Filter.Tendsto.const_sub (5 * π / 3) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h6 : (5 : ℝ) * N ≤ 6 * (↑(5 * N / 6) : ℝ) + 5 := by exact_mod_cast (by omega : 5 * N ≤ 6 * (5 * N / 6) + 5)
      have hmul := mul_le_mul_of_nonneg_right h6 hh.le
      have h5π : (5 : ℝ) * ↑N * (π / ↑N) = 5 * π := by field_simp
      rw [h5π] at hmul
      have hdivN : (5 : ℝ) * π / 3 / ↑N = 5 / 3 * (π / ↑N) := by ring
      rw [hdivN]
      linarith [hmul]
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h6 : (6 : ℝ) * (↑(5 * N / 6) : ℝ) ≤ 5 * N := by exact_mod_cast (by omega : 6 * (5 * N / 6) ≤ 5 * N)
      have hfield : (N : ℝ) * (π / N) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h6 hh.le, hfield]
  have hcl : Filter.Tendsto (fun N : ℕ => 4 * scPrimitive ((↑(5 * N / 6) : ℝ) * (π / N)) -
      4 * scLowerSlack N) Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have hc := (continuous_clausen.tendsto (5 * π / 3)).comp hsaddle
    have h53 : clausen (5 * π / 3) = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
      rw [clausen_eq_series ⟨by linarith, by linarith⟩,
        show (5 * π / 3 : ℝ) = 2 * π - π / 3 by ring, Cl_2_two_pi_sub]
    rw [h53] at hc
    have h1 : Filter.Tendsto (fun N : ℕ => 4 * (-clausen (2 * ((↑(5 * N / 6) : ℝ) * (π / N))) / 2) -
        4 * scLowerSlack N) Filter.atTop
        (nhds (4 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 3)) / 2) - 4 * 0)) :=
      (Filter.Tendsto.const_mul 4 ((hc.neg).div_const 2)).sub
        (Filter.Tendsto.const_mul 4 tendsto_scLowerSlack)
    convert h1 using 2 <;> first | ring1 | rfl | (unfold scPrimitive; ring1)
  have hhi : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N +
      2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) + 4 * scUpperSlack N)
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have h1 := (hlogN.add (tendsto_const_nhds (x := 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)))).add
      (Filter.Tendsto.const_mul 4 tendsto_scUpperSlack)
    convert h1 using 2 <;> first | ring1 | rfl | (unfold scPrimitive; ring1)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hcl hhi ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    set k := 5 * N / 6
    have hkN : k < N := by omega
    have hsq := (figureEight_term_sc_squeeze hN6 (by omega : k ≤ N - 1)).1
    have hle : kashaevProd N k ≤ kashaev N := by
      rw [kashaev_eq_sum]
      exact Finset.single_le_sum (fun i _ => kashaevProd_nonneg N i) (Finset.mem_range.mpr hkN)
    have hlog_le := Real.log_le_log (kashaevProd_pos hkN) hle
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hmul := mul_le_mul_of_nonneg_left hlog_le h2πN
    have hrw : (2 * π / (N : ℝ)) * Real.log (kashaevProd N k) =
        2 * ((π / N) * Real.log (kashaevProd N k)) := by ring
    linarith [hsq, hmul, hrw]
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    have hE1 := log_kashaev_le_log_add N (by omega)
    obtain ⟨k₀, hk₀mem, hEq⟩ := Finset.exists_mem_eq_sup'
      (Finset.nonempty_range_iff.mpr (show N ≠ 0 by omega)) (kashaevProd N)
    rw [hEq] at hE1
    have hk₀N : k₀ < N := Finset.mem_range.mp hk₀mem
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hmul := mul_le_mul_of_nonneg_left hE1 h2πN
    have hup_nn := scUpperSlack_nonneg hN6
    have hcl_pos := QOU.Knot.Cl_2_pi_div_three_pos
    rcases Nat.eq_zero_or_pos k₀ with rfl | hk₀1
    · rw [kashaevProd_zero, Real.log_one, add_zero] at hmul
      linarith
    · have hsq := (figureEight_term_sc_squeeze hN6 (by omega : k₀ ≤ N - 1)).2
      have hF : scPrimitive ((k₀ : ℝ) * (π / N)) ≤ ClausenFunctionMathlibFiller.Cl_2 (π / 3) / 2 :=
        F_le_half_vol hk₀1 (by omega)
      have hrw : (2 * π / (N : ℝ)) * (Real.log N + Real.log (kashaevProd N k₀)) =
          (2 * π / N) * Real.log N + 2 * ((π / N) * Real.log (kashaevProd N k₀)) := by ring
      linarith [hmul, hsq, hF, hrw]

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
