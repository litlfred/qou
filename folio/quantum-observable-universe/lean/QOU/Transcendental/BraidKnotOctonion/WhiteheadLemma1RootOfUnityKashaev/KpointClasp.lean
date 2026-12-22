import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointPhaseProd
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 11 of 12: `kpoint_clasp`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_clasp
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- The clasp at the Kashaev point: `C(n, e^{2πi/N}) = φ_N · χ_{N,n}^{-1} · Σ_k S_{n,k}`. -/
theorem kpoint_clasp {N n : ℕ} (hN : 1 ≤ N) (hn : n < N) :
    vdvClasp (Complex.exp (((π / N : ℝ) : ℂ) * I)) N n
      = Complex.exp ((((((N : ℝ) - 1) * π / N) : ℝ) : ℂ) * I) * whiteheadLinkPhase N n
        * (((∑ k ∈ Finset.range (N - n), whiteheadTerm N n k : ℝ)) : ℂ) := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  unfold vdvClasp
  rw [kpoint_prefactor hN, mul_assoc]
  congr 1
  rw [Complex.ofReal_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hone : Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (-(2 * (N : ℤ) * ((n : ℤ) + k))) = 1 := by
    rw [kpoint_zpow]; apply exp_two_pi_int (-((n : ℤ) + k)); push_cast; field_simp
  rw [hone, one_mul, Finset.prod_congr rfl fun j hj =>
    kpoint_clasp_factor (k := k) hN (Finset.mem_range.mp hj) hn]
  rw [Finset.prod_mul_distrib, Finset.prod_div_distrib, kpoint_phase_prod hN]
  unfold whiteheadTerm whiteheadNum whiteheadDen
  have hnum : ∏ j ∈ Finset.Icc (k + 1) (k + n), (2 * Real.sin ((j : ℝ) * (π / N))) ^ 2
      = ∏ j ∈ Finset.range n, (2 * Real.sin ((((k + 1 + j : ℕ) : ℝ)) * (π / N))) ^ 2 := by
    have hI : Finset.Icc (k + 1) (k + n) = Finset.Ico (k + 1) (k + n + 1) := by
      ext x; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
    rw [hI, Finset.prod_Ico_eq_prod_range, show k + n + 1 - (k + 1) = n by omega]
  have hden : ∏ j ∈ Finset.Icc 1 n, (2 * Real.sin ((j : ℝ) * (π / N)))
      = ∏ j ∈ Finset.range n, (2 * Real.sin ((((1 + j : ℕ) : ℝ)) * (π / N))) := by
    have hI : Finset.Icc 1 n = Finset.Ico 1 (n + 1) := by
      ext x; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
    rw [hI, Finset.prod_Ico_eq_prod_range, show n + 1 - 1 = n by omega]
  rw [hnum, hden]
  push_cast
  ring
end QOU.Knot.FigureEightVolume
