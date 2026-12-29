import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.TendstoFigureEightViaScHermiteHadamard

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# $q$-Schwarz–Christoffel Concave Hermite–Hadamard Squeeze for $4_1$ and $\mathcal{B}_3$

Specializes the pure ordered-field telescoping and multi-window squeeze of
`QOU.Core.ConcaveHermiteHadamardStagedCut` to the unit-circle Schwarz–Christoffel half-log chord
density $g(\theta) = \log(2\sin\theta)$ across **all** of $(0, \pi)$ (`0 sorry`, `0` custom axioms):

1. **§1 — Derivative-Free Concave Hermite–Hadamard Lemma (`concave_hermite_hadamard`):**
   For any `ConcaveOn ℝ (Set.Icc a b) g` (`a ≤ b`), proves both:
   - *Trapezoid lower bound:* `(b - a) * ((g a + g b) / 2) ≤ ∫ t in a..b, g t` via
     `(1 - s) * g a + s * g b ≤ g ((1 - s) * a + s * b)`;
   - *Midpoint upper bound:* `(∫ t in a..b, g t) ≤ (b - a) * g ((a + b) / 2)` via reflection
     `t ↦ a + b - t` and `(g t + g (a + b - t)) / 2 ≤ g ((a + b) / 2)`.

2. **§2 — Strict Concavity of $g(\theta) = \log(2\sin\theta)$ Across All of $(0, \pi)$:**
   Proves $g'(\theta) = \cos\theta / \sin\theta$, $g''(\theta) = -1 / \sin^2\theta < 0$, and
   `StrictConcaveOn ℝ (Set.Ioo 0 π) scHalfLogChord` **with zero $\pi / 2$ turning-point split**.

3. **§3 — Eliminating the `7×` Singular Blow-Up (`scUpperSlack` vs `masterErr`):**
   Instantiates `hermiteHadamard_prefixSum_slack_bounds` with primitive
   $G(x) = -\frac{1}{2}\mathrm{clausen}(2x)$ for $N \ge 6$:
   - `scUpperSlack N = -G(π/N) + (π * log 2) / (2 * N)`,
   - `scLowerSlack N = -(π / (2 * N)) * log(2 * sin(π / (2 * N)))`,
   and proves the exact reduction identity
   `masterErr N - scUpperSlack N = 8 * (π / N) * |log(2 sin(π / N))| + (13 / 2) * (π / N) * log 2 > 0`.

4. **§4 — Short Unified Volume-Conjecture Corollaries via `scLinearComb_squeeze`:**
   Derives both `(2π/N) * log ⟨4₁⟩_N → 2 * Cl₂(π/3)` (`figureEightWeights k = [(2, k)]`) and
   `(2π/N) * log ⟨𝓑₃⟩_N → 8 * Cl₂(π/2)` (`borromeanWeights N l = [(8, l), (-2, N - 1), (-2, 2l + 1 - N)]`)
   from the single multi-window theorem `scLinearComb_squeeze`.

-- Ref: [kashaev1997] https://doi.org/10.1007/BF01239527
-- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-- Ref: [garoufalidis-le-2011] https://doi.org/10.2140/gt.2011.15.2135

The earlier steps of this file are a chain of modules under `SchwarzChristoffelVolumeSqueeze/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tendsto_borromean_via_scHermiteHadamard
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-- **Corollary 2 ($\mathcal{B}_3$ Volume Limit via Concave Hermite–Hadamard):**
Short proof of `(2π/N) * log ⟨𝓑₃⟩_N → 8 * Cl₂(π/2)` driven by `borromean_term_sc_squeeze` on
`borromeanWeights N l = [(+8, l), (-2, N - 1), (-2, 2l + 1 - N)]`. -/
theorem tendsto_borromean_via_scHermiteHadamard :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  have hpi := Real.pi_pos
  have hlogN : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N)
      Filter.atTop (nhds 0) := by
    have h1 := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Filter.Tendsto.const_mul (2 * π) (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    exact h2.congr fun N => by simp only [Function.comp_apply, id_eq]; ring
  have hA : Filter.Tendsto (fun N : ℕ => 2 * ((↑(3 * N / 4) : ℝ) * (π / N)))
      Filter.atTop (nhds (3 * π / 2)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (3 * π / 2)
    have hlow := Filter.Tendsto.const_sub (3 * π / 2) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h4 : (3 : ℝ) * N ≤ 4 * (↑(3 * N / 4) : ℝ) + 3 := by exact_mod_cast (by omega : 3 * N ≤ 4 * (3 * N / 4) + 3)
      have hmul := mul_le_mul_of_nonneg_right h4 hh.le
      have h3π : (3 : ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
      rw [h3π] at hmul
      have hdivN : (3 : ℝ) * π / 2 / ↑N = 3 / 2 * (π / ↑N) := by ring
      rw [hdivN]
      linarith [hmul]
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h4 : (4 : ℝ) * (↑(3 * N / 4) : ℝ) ≤ 3 * N := by exact_mod_cast (by omega : 4 * (3 * N / 4) ≤ 3 * N)
      have h3π : (3 : ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h4 hh.le, h3π]
  have hB : Filter.Tendsto (fun N : ℕ => 2 * ((↑(N - 1) : ℝ) * (π / N)))
      Filter.atTop (nhds (2 * π)) := by
    have h1 := Filter.Tendsto.const_sub (2 * π) (tendsto_const_div_atTop_nhds_zero_nat (2 * π))
    rw [sub_zero] at h1
    refine h1.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
    have hN0 : (N : ℝ) ≠ 0 := ne_of_gt (by exact_mod_cast hN1)
    rw [Nat.cast_sub (by omega), Nat.cast_one]; field_simp
  have hC : Filter.Tendsto (fun N : ℕ => 2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N)))
      Filter.atTop (nhds π) := by
    have hlow := Filter.Tendsto.const_sub π (tendsto_const_div_atTop_nhds_zero_nat π)
    rw [sub_zero] at hlow
    have hupp : Filter.Tendsto (fun N : ℕ => π + 4 * π / N) Filter.atTop (nhds π) := by
      simpa using Filter.Tendsto.const_add π (tendsto_const_div_atTop_nhds_zero_nat (4 * π))
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow hupp ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
      have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have hh : (0 : ℝ) < π / N := by positivity
      have hm : (N : ℝ) ≤ 2 * (↑(2 * (3 * N / 4) + 1 - N) : ℝ) + 1 := by
        exact_mod_cast (by omega : N ≤ 2 * (2 * (3 * N / 4) + 1 - N) + 1)
      have hfield : (N : ℝ) * (π / N) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right hm hh.le, hfield]
    · filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
      have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have hh : (0 : ℝ) < π / N := by positivity
      have hm : (2 : ℝ) * (↑(2 * (3 * N / 4) + 1 - N) : ℝ) ≤ (N : ℝ) + 2 := by
        exact_mod_cast (by omega : 2 * (2 * (3 * N / 4) + 1 - N) ≤ N + 2)
      have hexp : ((N : ℝ) + 2) * (π / ↑N) = π + 2 * (π / ↑N) := by field_simp
      have hprod := mul_le_mul_of_nonneg_right hm hh.le
      rw [hexp] at hprod
      have h4 : 4 * π / (↑N : ℝ) = 4 * (π / ↑N) := by ring
      linarith
  have hcA : Filter.Tendsto (fun N : ℕ => clausen (2 * ((↑(3 * N / 4) : ℝ) * (π / N))))
      Filter.atTop (nhds (-ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hv : clausen (3 * π / 2) = -ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
      rw [clausen_eq_series ⟨by linarith, by linarith⟩,
        show (3 * π / 2 : ℝ) = 2 * π - π / 2 by ring, Cl_2_two_pi_sub]
    simpa [hv, Function.comp_def] using (continuous_clausen.tendsto (3 * π / 2)).comp hA
  have hcB : Filter.Tendsto (fun N : ℕ => clausen (2 * ((↑(N - 1) : ℝ) * (π / N))))
      Filter.atTop (nhds 0) := by
    simpa [clausen_two_pi, Function.comp_def] using (continuous_clausen.tendsto (2 * π)).comp hB
  have hcC : Filter.Tendsto
      (fun N : ℕ => clausen (2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N))))
      Filter.atTop (nhds 0) := by
    simpa [clausen_pi, Function.comp_def] using (continuous_clausen.tendsto π).comp hC
  have hlo : Filter.Tendsto (fun N : ℕ =>
      2 * scPrimitiveComb scPrimitive (π / N) (borromeanWeights N (3 * N / 4)) -
        2 * (8 * scLowerSlack N + 4 * scUpperSlack N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hp : Filter.Tendsto (fun N : ℕ =>
        2 * (8 * (-clausen (2 * ((↑(3 * N / 4) : ℝ) * (π / N))) / 2) -
          2 * (-clausen (2 * ((↑(N - 1) : ℝ) * (π / N))) / 2) -
          2 * (-clausen (2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N))) / 2)) -
        2 * (8 * scLowerSlack N + 4 * scUpperSlack N))
        Filter.atTop (nhds (2 * (8 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / 2) -
          2 * (-(0 : ℝ) / 2) - 2 * (-(0 : ℝ) / 2)) - 2 * (8 * 0 + 4 * 0))) :=
      (Filter.Tendsto.const_mul 2 (((Filter.Tendsto.const_mul 8 ((hcA.neg).div_const 2)).sub
        (Filter.Tendsto.const_mul 2 ((hcB.neg).div_const 2))).sub
        (Filter.Tendsto.const_mul 2 ((hcC.neg).div_const 2)))).sub
        (Filter.Tendsto.const_mul 2 ((Filter.Tendsto.const_mul 8 tendsto_scLowerSlack).add
          (Filter.Tendsto.const_mul 4 tendsto_scUpperSlack)))
    have hval : (2 : ℝ) * (8 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / 2) -
        2 * (-(0 : ℝ) / 2) - 2 * (-(0 : ℝ) / 2)) - 2 * (8 * 0 + 4 * 0) =
        8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by ring
    rw [hval] at hp
    refine hp.congr fun N => ?_
    rw [scPrimitiveComb_borromean]
    unfold scPrimitive
    ring
  have hhi : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N +
      8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + 2 * borromeanSlack N +
      2 * (8 * scUpperSlack N + 4 * scLowerSlack N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hp := ((hlogN.add (tendsto_const_nhds (x := 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)))).add
      (Filter.Tendsto.const_mul 2 tendsto_borromeanSlack)).add
      (Filter.Tendsto.const_mul 2 ((Filter.Tendsto.const_mul 8 tendsto_scUpperSlack).add
        (Filter.Tendsto.const_mul 4 tendsto_scLowerSlack)))
    convert hp using 2; ring
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo hhi ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    set l := 3 * N / 4
    have hmem : l ∈ Finset.Icc (N / 2) (N - 1) := Finset.mem_Icc.mpr ⟨by omega, by omega⟩
    have hT := borromeanTerm_le_borromeanKashaev (by omega) hmem
    have hlog := Real.log_le_log (borromeanTerm_pos (by omega) (by omega) (by omega)) hT
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hmul := mul_le_mul_of_nonneg_left hlog h2πN
    have hsq := (borromean_term_sc_squeeze hN6 (by omega) (by omega : l ≤ N - 1)).1
    have hrw : (2 * π / (N : ℝ)) * Real.log (borromeanTerm N l) =
        2 * ((π / N) * Real.log (borromeanTerm N l)) := by ring
    linarith [hmul, hsq, hrw]
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hne : (Finset.Icc (N / 2) (N - 1)).Nonempty :=
      ⟨N / 2, Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩⟩
    obtain ⟨l₀, hl₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (borromeanTerm N)
    obtain ⟨hl₀1, hl₀2⟩ := Finset.mem_Icc.mp hl₀
    have hT0 : 0 < borromeanTerm N l₀ := borromeanTerm_pos (by omega) (by omega) hl₀2
    have hsum : borromeanKashaev N ≤ (N : ℝ) * borromeanTerm N l₀ := by
      unfold borromeanKashaev
      calc ∑ i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N i
          ≤ ∑ _i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N l₀ :=
            Finset.sum_le_sum fun i hi => hEq ▸ Finset.le_sup' (borromeanTerm N) hi
        _ = ((Finset.Icc (N / 2) (N - 1)).card : ℝ) * borromeanTerm N l₀ := by
            rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ (N : ℝ) * borromeanTerm N l₀ := by
            have hcard : ((Finset.Icc (N / 2) (N - 1)).card : ℝ) ≤ N := by
              exact_mod_cast (by rw [Nat.card_Icc]; omega : (Finset.Icc (N / 2) (N - 1)).card ≤ N)
            nlinarith
    have hlogle : Real.log (borromeanKashaev N) ≤ Real.log N + Real.log (borromeanTerm N l₀) := by
      calc Real.log (borromeanKashaev N)
          ≤ Real.log ((N : ℝ) * borromeanTerm N l₀) :=
            Real.log_le_log (borromeanKashaev_pos N (by omega)) hsum
        _ = Real.log N + Real.log (borromeanTerm N l₀) := Real.log_mul hNpos.ne' hT0.ne'
    have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
    have hsq := (borromean_term_sc_squeeze hN6 (by omega) hl₀2).2
    have hpsi := psi_le hN6 hl₀1 hl₀2
    have hprim : scPrimitiveComb scPrimitive (π / N) (borromeanWeights N l₀) ≤
        4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + borromeanSlack N := by
      rw [scPrimitiveComb_borromean]
      simpa [scPrimitive] using hpsi
    have hrw : (2 * π / (N : ℝ)) * (Real.log N + Real.log (borromeanTerm N l₀)) =
        (2 * π / N) * Real.log N + 2 * ((π / N) * Real.log (borromeanTerm N l₀)) := by ring
    linarith [hmul, hsq, hprim, hrw]

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
