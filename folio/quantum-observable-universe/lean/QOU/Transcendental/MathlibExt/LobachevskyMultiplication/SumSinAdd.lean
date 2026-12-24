import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Algebra.Field.GeomSum
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi

/-!
# `LobachevskyMultiplication`: sines over the residues mod `n`

The overview is in `LobachevskyMultiplication.lean`.

Archimedean step: T1 sum_sin_add
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- Summing `sin m(θ + 2πj/n)` over the residues `j` keeps the multiples `m` of `n` only. -/
theorem sum_sin_add (n : ℕ) (hn : n ≠ 0) (m : ℕ) (θ : ℝ) :
    ∑ j ∈ range n, Real.sin (m * (θ + 2 * Real.pi * j / n)) =
      if n ∣ m then n * Real.sin (m * θ) else 0 := by
  have hζ := Complex.isPrimitiveRoot_exp n hn
  set ζ := Complex.exp (2 * Real.pi * Complex.I / n) with hζdef
  have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn
  have hterm : ∀ j : ℕ, Real.sin (m * (θ + 2 * Real.pi * j / n)) =
      (Complex.exp ((m * θ : ℝ) * Complex.I) * (ζ ^ m) ^ j).im := fun j => by
    rw [← Complex.exp_ofReal_mul_I_im, hζdef, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul,
      ← Complex.exp_add]
    congr 2
    push_cast
    field_simp
  simp_rw [hterm]
  rw [← Complex.im_sum, ← mul_sum]
  split_ifs with h
  · rw [(hζ.pow_eq_one_iff_dvd m).2 h]
    simp only [one_pow, sum_const, card_range, nsmul_eq_mul, mul_one]
    rw [mul_comm, ← Complex.ofReal_natCast, Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]
  · have h1 : ζ ^ m ≠ 1 := fun h' => h ((hζ.pow_eq_one_iff_dvd m).1 h')
    rw [geom_sum_eq h1, ← pow_mul, mul_comm m n, pow_mul, hζ.pow_eq_one]
    simp

end LobachevskyMultiplication
