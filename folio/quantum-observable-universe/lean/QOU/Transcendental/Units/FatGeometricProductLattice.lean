import Mathlib.Tactic

/-!
# The geometric product lattice is not uniformly fat

Negative half of named choice N67 (issue #14177; ring-first half in
`QOU.Units.FatKuhnLattice`). Fatness (Cheeger–Müller–Schrader 1984) is a metric notion, so this
file needs an ordered archimedean field.

For the product lattice with geometric axes `q^ℤ × q^ℤ` in Euclidean coordinates, `q > 1`, the cell
with sides `a = q^n (q - 1)` and `b = q - 1`, triangulated by one diagonal (no added vertex), has
fatness² `(ab)² / (4 (a² + b²)²)`. Whatever `c > 0`, some `n` gives `(ab)² < c (a² + b²)²`
(`geometric_product_not_fat`): the complex is not uniformly fat. By contrast a square cell, the
cell of a lattice periodic in the measuring coordinate, has the constant quotient `1/4`
(`uniform_square_fat`). Fatness is therefore a property of which coordinates the cells are periodic
in, not of being a lattice.
-/

namespace QOU.Transcendental.Units.FatGeometricProductLattice

section Archimedean

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] [Archimedean F]

/-- **Item 4 (negative).** On the product lattice with geometric axes, the cells with sides
`q^n (q - 1)` and `q - 1` have fatness quotient `(ab)² / (a² + b²)²` below every positive constant:
the complex is not uniformly fat. -/
theorem geometric_product_not_fat {q c : F} (hq : 1 < q) (hc : 0 < c) :
    ∃ n : ℕ, (q ^ n * (q - 1) * (q - 1)) ^ 2
      < c * ((q ^ n * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2 := by
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt c⁻¹ hq2
  refine ⟨n, ?_⟩
  set x : F := q ^ n with hx
  have hxx : (q ^ 2) ^ n = x ^ 2 := by rw [hx, ← pow_mul, ← pow_mul, mul_comm]
  rw [hxx] at hn
  have hx2pos : 0 < x ^ 2 := by positivity
  have hcx : 1 < c * x ^ 2 := by
    have := mul_lt_mul_of_pos_left hn hc
    rwa [mul_inv_cancel₀ hc.ne'] at this
  have hq1 : 0 < q - 1 := by linarith
  have he : 0 < (q - 1) ^ 4 := by positivity
  have key : x ^ 2 < c * (x ^ 2 + 1) ^ 2 := by nlinarith
  have lhs : (x * (q - 1) * (q - 1)) ^ 2 = x ^ 2 * (q - 1) ^ 4 := by ring
  have rhs : c * ((x * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2 = c * (x ^ 2 + 1) ^ 2 * (q - 1) ^ 4 := by
    ring
  rw [lhs, rhs]
  exact mul_lt_mul_of_pos_right key he

omit [LinearOrder F] [IsStrictOrderedRing F] [Archimedean F] in
/-- Contrast: with uniform cells (squares, the lattice periodic in the measuring coordinate)
the quotient is the constant `1/4`, cleared: `4 (aa)² = (a² + a²)²`. -/
theorem uniform_square_fat (a : F) : 4 * (a * a) ^ 2 = (a ^ 2 + a ^ 2) ^ 2 := by ring

end Archimedean

end QOU.Transcendental.Units.FatGeometricProductLattice
