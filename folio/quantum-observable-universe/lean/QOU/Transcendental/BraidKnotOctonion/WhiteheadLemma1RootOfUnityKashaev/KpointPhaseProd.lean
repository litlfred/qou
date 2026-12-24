import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 10 of 12: `kpoint_phase_prod`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_phase_prod
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- The `k`-independent phase of the clasp product is vdV's `χ_{N,n}^{-1}`. -/
theorem kpoint_phase_prod {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    ∏ j ∈ Finset.range n, (I * Complex.exp (-((((((j : ℤ) + 1 : ℤ) : ℝ) * (π / N) : ℝ) : ℂ)) * I))
      = whiteheadLinkPhase N n := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range, ← Complex.exp_sum]
  have hI : I ^ n = Complex.exp ((n : ℂ) * ((((π / 2 : ℝ)) : ℂ) * I)) := by
    rw [Complex.exp_nat_mul]
    conv_lhs => rw [I_eq_exp_half_pi]
  have hs : ∑ j ∈ Finset.range n, (-((((((j : ℤ) + 1 : ℤ) : ℝ) * (π / N) : ℝ) : ℂ)) * I)
      = -((((n : ℝ) * (n + 1) / 2 * (π / N) : ℝ) : ℂ)) * I := by
    have h2 : (n : ℝ) * (n + 1) / 2 = ∑ j ∈ Finset.range n, (((j : ℤ) + 1 : ℤ) : ℝ) := by
      linarith [QOU.Core.WhiteheadWindowAlgebra.two_mul_sum_succ (R := ℝ) n]
    rw [h2, Finset.sum_mul, Complex.ofReal_sum]
    simp only [neg_mul, Finset.sum_neg_distrib, Finset.sum_mul]
  rw [hI, hs, ← Complex.exp_add, whiteheadLinkPhase]
  congr 1
  push_cast
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN0
  field_simp
  ring
end QOU.Knot.FigureEightVolume
