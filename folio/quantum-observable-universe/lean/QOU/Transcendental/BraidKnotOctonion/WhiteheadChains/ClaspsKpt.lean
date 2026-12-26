import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptInv
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChiNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChiStar
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ClaspCoreKpt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.FramingOneKpt

/-!
# Whitehead chains: `clasps_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 clasps_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

/-- The clasps of a chain at the Kashaev point:
`C(n)^c C̄(n)^d = φ_N χ_{N,n}^{d−c} (Σ_k S_{n,k})^{c+d}`. -/
theorem clasps_kpt {N n : ℕ} (hN : 1 ≤ N) (hn : n < N) (c d : ℕ) :
    (framing (rootPoint N) N (c + d) * claspCore (rootPoint N) N n) ^ c
      * (framing (rootPoint N)⁻¹ N (c + d) * claspCore (rootPoint N)⁻¹ N n) ^ d
      = phi N c d * chi N n ^ ((d : ℤ) - c) * (innerSum N n : ℂ) ^ (c + d) := by
  have hχ := chi_ne_zero N n
  rw [kpt_inv, claspCore_star, framing_star, claspCore_kpt hN hn]
  simp only [map_mul, map_inv₀, chi_star, map_zpow₀, map_neg, map_one, Complex.conj_ofReal, inv_inv]
  have hχ' : chi N n ^ ((d : ℤ) - c) = chi N n ^ d * ((chi N n)⁻¹) ^ c := by
    rw [zpow_sub₀ hχ, zpow_natCast, zpow_natCast, inv_pow, div_eq_mul_inv]
  rw [hχ', pow_add]
  have key : (framing (rootPoint N) N (c + d) * (-1) ^ ((N : ℤ) - 1)) ^ c
      * (starRingEnd ℂ (framing (rootPoint N) N (c + d)) * (-1) ^ ((N : ℤ) - 1)) ^ d = phi N c d := by
    unfold framing phi
    split_ifs with h
    · have hF := framing_one_kpt hN
      have hF' := congrArg (starRingEnd ℂ) hF
      have hstar : starRingEnd ℂ ((-1) ^ ((N : ℤ) - 1)) = (-1) ^ ((N : ℤ) - 1) := by
        rw [map_zpow₀, map_neg, map_one]
      rw [map_mul, hstar, ← Complex.exp_conj] at hF'
      rw [hF, hF']
      rcases (by omega : (c = 1 ∧ d = 0) ∨ (c = 0 ∧ d = 1)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · simp
      · simp only [pow_zero, one_mul, pow_one, map_mul, Complex.conj_ofReal, Complex.conj_I]
        congr 1; push_cast; ring
    · rw [map_one, one_mul, ← pow_add, ← zpow_natCast, ← zpow_mul]
      have hne : (-1 : ℂ) ≠ 0 := by norm_num
      have : ((N : ℤ) - 1) * ((c + d : ℕ) : ℤ)
          = ((N : ℤ) - 1) * ((c : ℤ) - d) + 2 * (((N : ℤ) - 1) * d) := by push_cast; ring
      rw [this, zpow_add₀ hne, zpow_mul (-1 : ℂ) 2]
      norm_num
  rw [← key]
  ring

end QOU.Knot.WhiteheadChain
