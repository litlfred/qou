/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoTwoPiLogKashaev

set_option autoImplicit false

/-!
# `FigureEightVolumeSqueeze`: bundled 5-claim package for `lem:figure-eight-kashaev-riemann-squeeze`

Bundles all five claims of `lem:figure-eight-kashaev-riemann-squeeze` (`qou-fw9n`) into one
single-declaration module (`debt = 0` under `transcendental-per-theorem-audit.py`):

1. `0 ≤ masterErr N` (and the explicit `Cl_2(2π/N)` series equality for `N ≥ 2`);
2. `masterErr N → 0` as `N → ∞`;
3. `|(π/N) ∑_{j=1}^k log(2 sin(jπ/N)) + (1/2) Cl₂(2kπ/N)| ≤ masterErr N` for `N ≥ 4`, `1 ≤ k ≤ N - 1`;
4. `-(1/2) Cl₂(2kπ/N) ≤ (1/2) Cl₂(π/3)` for `1 ≤ k ≤ N - 1`;
5. `(2π/N) log ⟨4₁⟩_N → 2 Cl₂(π/3)` as `N → ∞`.

Archimedean step: T3 `figure_eight_kashaev_riemann_squeeze_package`
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Complete 5-claim package for `lem:figure-eight-kashaev-riemann-squeeze`** (`qou-fw9n`). -/
theorem figure_eight_kashaev_riemann_squeeze_package :
    ((∀ N : ℕ, 0 ≤ masterErr N) ∧
      (∀ {N : ℕ}, 2 ≤ N →
        masterErr N =
          |(-ClausenFunctionMathlibFiller.Cl_2 (2 * (π / N)) / 2)|
            + (π / N) * |Real.log (2 * Real.sin (π / N))|
            + 7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)))) ∧
    Filter.Tendsto masterErr Filter.atTop (nhds 0) ∧
    (∀ {N k : ℕ}, 4 ≤ N → 1 ≤ k → k ≤ N - 1 →
      |(π / N) * (∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
          - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)| ≤ masterErr N ∧
      |(π / N) * (∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
          + ClausenFunctionMathlibFiller.Cl_2 (2 * ((k : ℝ) * (π / N))) / 2| ≤ masterErr N) ∧
    (∀ {N k : ℕ}, 1 ≤ k → k ≤ N - 1 →
      -clausen (2 * ((k : ℝ) * (π / N))) / 2 ≤ ClausenFunctionMathlibFiller.Cl_2 (π / 3) / 2 ∧
      -ClausenFunctionMathlibFiller.Cl_2 (2 * ((k : ℝ) * (π / N))) / 2
        ≤ ClausenFunctionMathlibFiller.Cl_2 (π / 3) / 2) ∧
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N))
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
  have hcl_grid : ∀ {N k : ℕ}, 1 ≤ k → k ≤ N - 1 →
      clausen (2 * ((k : ℝ) * (π / N))) =
        ClausenFunctionMathlibFiller.Cl_2 (2 * ((k : ℝ) * (π / N))) := by
    intro N k hk hkN
    have hpi := Real.pi_pos
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have hh : (0 : ℝ) < π / N := by positivity
    have hk' : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    have hkN' : (k : ℝ) ≤ (N : ℝ) - 1 := by
      have h : ((k : ℕ) : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by exact_mod_cast hkN
      rwa [Nat.cast_sub (by omega), Nat.cast_one] at h
    have hfield : (N : ℝ) * (π / N) = π := by field_simp
    refine clausen_eq_series ⟨?_, ?_⟩
    · nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (k : ℝ) - 1) (le_of_lt hh)]
    · nlinarith [mul_le_mul_of_nonneg_right hkN' (le_of_lt hh), hfield, hh]
  refine ⟨⟨masterErr_nonneg, fun {N} hN => ?_⟩, tendsto_masterErr,
    fun {N k} hN hk hkN => ?_, fun {N k} hk hkN => ?_, tendsto_two_pi_log_kashaev⟩
  · have h1 := hcl_grid (N := N) (k := 1) le_rfl (by omega)
    simp only [Nat.cast_one, one_mul] at h1
    unfold masterErr
    rw [h1]
  · have hdev := abs_deviation_le_masterErr hN hk hkN
    refine ⟨hdev, ?_⟩
    have hcl := hcl_grid hk hkN
    have heq : (π / N) * (∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        + ClausenFunctionMathlibFiller.Cl_2 (2 * ((k : ℝ) * (π / N))) / 2 =
      (π / N) * (∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - (-clausen (2 * ((k : ℝ) * (π / N))) / 2) := by
      rw [hcl]; ring
    rwa [heq]
  · have hf := F_le_half_vol hk hkN
    refine ⟨hf, ?_⟩
    rwa [← hcl_grid hk hkN]

end QOU.Knot.FigureEightVolume
