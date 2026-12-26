import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic

/-!
# Algebra for the Whitehead chains: the Gaussian parameter and small estimates

The complex number `κ = (p − i m)/2` and `κ/N` govern the outer sum in the expansion of the coloured
Jones polynomials of the Whitehead chains
(`QOU/Transcendental/BraidKnotOctonion/WhiteheadChains.lean`). The rest are estimates of rounding and of
powers that the expansion uses. Nothing here takes a limit.
-/

namespace QOU.Knot.WhiteheadChain

theorem pow_sub_pow_le {x y : ℝ} (hx : |x| ≤ 2) (hy : |y| ≤ 2) (p : ℕ) :
    |x ^ p - y ^ p| ≤ p * 2 ^ (p - 1) * |x - y| := by
  have h := abs_pow_sub_pow_le x y p
  have h1 : max |x| |y| ^ (p - 1) ≤ 2 ^ (p - 1) :=
    pow_le_pow_left₀ (le_max_of_le_left (abs_nonneg x)) (max_le hx hy) _
  calc |x ^ p - y ^ p| ≤ |x - y| * p * max |x| |y| ^ (p - 1) := h
    _ ≤ |x - y| * p * 2 ^ (p - 1) := by gcongr
    _ = _ := by ring

/-- `κ = (p − i m)/2`: the outer sum is governed by the Gaussian `exp(−πκx²)`. -/
noncomputable def kap (p : ℕ) (m : ℤ) : ℂ := ((p : ℂ) - Complex.I * m) / 2

theorem kap_re (p : ℕ) (m : ℤ) : (kap p m).re = p / 2 := by
  unfold kap
  rw [show ((p : ℂ) - Complex.I * m) / 2 = ((1 / 2 : ℝ) : ℂ) * ((p : ℂ) - Complex.I * m) by
    push_cast; ring, Complex.re_ofReal_mul]
  simp; ring

theorem kap_ne_zero {p : ℕ} (hp : 1 ≤ p) (m : ℤ) : kap p m ≠ 0 := by
  intro h
  have := kap_re p m
  rw [h, Complex.zero_re] at this
  have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
  linarith

/-- The Gaussian parameter `κ/N`. -/
noncomputable def par (p : ℕ) (m : ℤ) (N : ℕ) : ℂ := kap p m / N

theorem par_re (p : ℕ) (m : ℤ) (N : ℕ) : (par p m N).re = p / (2 * N) := by
  unfold par
  rw [show kap p m / (N : ℂ) = (((N : ℝ)⁻¹ : ℝ) : ℂ) * kap p m by push_cast; ring,
    Complex.re_ofReal_mul, kap_re]
  field_simp

theorem par_inv_re (p : ℕ) (m : ℤ) (N : ℕ) :
    ((par p m N)⁻¹).re = N * ((kap p m)⁻¹).re := by
  unfold par
  rw [show (kap p m / (N : ℂ))⁻¹ = ((N : ℝ) : ℂ) * (kap p m)⁻¹ by
    rw [inv_div]; push_cast; ring, Complex.re_ofReal_mul]

theorem abs_half_sub (N : ℕ) : |((N / 2 : ℕ) : ℝ) - 1 / 2 * N| ≤ 1 := by
  have h1 : N ≤ 2 * (N / 2) + 1 := by omega
  have h2 : 2 * (N / 2) ≤ N := by omega
  have h1' : (N : ℝ) ≤ 2 * ((N / 2 : ℕ) : ℝ) + 1 := by exact_mod_cast h1
  have h2' : 2 * ((N / 2 : ℕ) : ℝ) ≤ N := by exact_mod_cast h2
  rw [abs_le]; constructor <;> linarith

theorem abs_quarter_sub (N : ℕ) : |((N / 4 : ℕ) : ℝ) - 1 / 4 * N| ≤ 1 := by
  have h1 : N ≤ 4 * (N / 4) + 3 := by omega
  have h2 : 4 * (N / 4) ≤ N := by omega
  have h1' : (N : ℝ) ≤ 4 * ((N / 4 : ℕ) : ℝ) + 3 := by exact_mod_cast h1
  have h2' : 4 * ((N / 4 : ℕ) : ℝ) ≤ N := by exact_mod_cast h2
  rw [abs_le]; constructor <;> linarith

end QOU.Knot.WhiteheadChain
