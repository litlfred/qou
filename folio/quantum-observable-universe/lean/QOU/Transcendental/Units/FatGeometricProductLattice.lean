import Mathlib.Tactic

/-!
# The geometric product lattice is not uniformly fat

Negative half of named choice N67 (issue #14177; ring-first half in
`QOU.Units.FatKuhnLattice`). Fatness (Cheeger–Müller–Schrader 1984) is a metric notion, so this
file is the one archimedean step, over `ℝ`.

For the product lattice with geometric axes `q^ℤ × q^ℤ` in Euclidean coordinates, `q > 1`, the cell
with sides `a = q^n (q - 1)` and `b = q - 1`, triangulated by one diagonal (no added vertex), has
fatness² `(ab)² / (4 (a² + b²)²)`. Whatever `c > 0`, some `n` gives `(ab)² < c (a² + b²)²`
(`geometric_product_not_fat`): the complex is not uniformly fat. By contrast a square cell, the
cell of a lattice periodic in the measuring coordinate, has the constant quotient `1/4`
(`QOU.Units.FatKuhnLattice.uniform_square_fat`, algebraic). Fatness is therefore a property of which coordinates the cells are periodic
in, not of being a lattice.

Archimedean step: T2 geometric_product_not_fat (the tower `q^(-2n)`, `q > 1`, tends to zero).
-/

namespace QOU.Transcendental.Units.FatGeometricProductLattice

/-- **N67, negative half.** On the geometric product lattice the fatness quotient
`(ab)² / (a² + b²)²` of the cell with sides `a = q^n (q - 1)`, `b = q - 1` tends to `0`: no
positive constant bounds it below, so the complex is not uniformly fat. -/
theorem geometric_product_not_fat {q : ℝ} (hq : 1 < q) :
    Filter.Tendsto
      (fun n : ℕ => (q ^ n * (q - 1) * (q - 1)) ^ 2 / ((q ^ n * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2)
      Filter.atTop (nhds 0) := by
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hq1 : 0 < q - 1 := by linarith
  have key : ∀ n : ℕ, (q ^ n * (q - 1) * (q - 1)) ^ 2 / ((q ^ n * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2
      ≤ ((q ^ 2)⁻¹) ^ n := by
    intro n
    have hy : 0 < q ^ n := by positivity
    have hpow : ((q ^ 2)⁻¹) ^ n = 1 / (q ^ n) ^ 2 := by
      rw [one_div, inv_pow, ← pow_mul, ← pow_mul, mul_comm]
    rw [hpow, div_le_div_iff₀ (by positivity) (by positivity)]
    have hdiff : 1 * ((q ^ n * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2
        - (q ^ n * (q - 1) * (q - 1)) ^ 2 * (q ^ n) ^ 2
        = (2 * (q ^ n) ^ 2 + 1) * ((q - 1) ^ 2) ^ 2 := by ring
    have hnn : 0 ≤ (2 * (q ^ n) ^ 2 + 1) * ((q - 1) ^ 2) ^ 2 := by positivity
    linarith
  exact squeeze_zero (fun n => by positivity) key
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (inv_lt_one_of_one_lt₀ hq2))

end QOU.Transcendental.Units.FatGeometricProductLattice
