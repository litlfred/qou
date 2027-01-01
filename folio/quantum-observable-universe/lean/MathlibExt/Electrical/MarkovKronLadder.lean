/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Electrical.MarkovKron

/-!
# The traced inverse of a new-strand pivot, in exact spectral form, and the ladder

Continues `MathlibExt.Electrical.MarkovKron`. The new-strand generator satisfies
`s² = (q − q⁻¹) s + 1`, so on `k[s]` it has the two eigenvalues `q` and `−q⁻¹`. The Markov
expectation `E s = z` is then a two-point distribution on them, with weights
`w₊ = (z + q⁻¹)/δ` on `q` and `w₋ = (q − z)/δ` on `−q⁻¹`, `δ = q + q⁻¹`. Everything below is
an identity, stated without division.

## Results

* `pivot_factor`: `Δ = a (a + b h) − b² = (a + b q)(a − b q⁻¹)`.
* `defect_factor_eq`: `1 + h z − z² = (z + q⁻¹)(q − z)`, so the defect of `MarkovKron` is
  `b² (z + q⁻¹)(q − z) / Δ`, which is `δ² w₊ w₋ b² / Δ`.
* `traced_inverse_spectral`: the traced inverse `r = Δ⁻¹ (a + b h − b z)` is the two-term
  partial fraction `r = w₊ / (a + b q) + w₋ / (a − b q⁻¹)`, in the form
  `δ r (a + b q)(a − b q⁻¹) = (z + q⁻¹)(a − b q⁻¹) + (q − z)(a + b q)`.
* `jensen_gap_exact`: `(a + b z)(a + b h − b z) = (a + b q)(a − b q⁻¹) + b² (z + q⁻¹)(q − z)`,
  a polynomial identity (no hypothesis); with `pivot_factor` the right side is
  `Δ + b² (z + q⁻¹)(q − z)`.
* `markov_weights`: at the Jones–Ocneanu value `z (q² + 1) = q³`,
  `q (q² + 1)(z + q⁻¹) = q⁴ + q² + 1` and `(q² + 1)(q − z) = q`, i.e.
  `w₊ = 1 − δ⁻²` and `w₋ = δ⁻²`.
* `ladder_step`: eliminating a unit on the top strand, coupled to the unit below it through the
  scalars `x`, `y`, shifts the lower pivot `a' + b' t` to `(a' − r x y) + b' t`, with `r` the
  traced inverse of the top pivot. Iterating down a chain of units gives the recursion
  `r_i = Φ_i (a_i − x_i y_i r_{i+1})`, `Φ_i` the two-term partial fraction above.
* `ladder_fixed_point`, `ladder_fixed_point_scalar`: a uniform ladder whose traced inverse
  repeats (`r` with `A = a − c r`) satisfies the cubic
  `δ r (A + b q)(A − b q⁻¹) = (z + q⁻¹)(A − b q⁻¹) + (q − z)(A + b q)`; with no new-strand
  part (`b = 0`) it is the quadratic `c r² − a r + 1 = 0`.

Over a commutative ring `k`, with `q q⁻¹ = 1` the only inverse besides those assumed.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

variable {k : Type*} [CommRing k]

/-- The pivot determinant factors through the two eigenvalues. -/
theorem pivot_factor (q qi a b : k) (hq : q * qi = 1) :
    a * (a + b * (q - qi)) - b ^ 2 = (a + b * q) * (a - b * qi) := by
  linear_combination b ^ 2 * hq

/-- **The defect factor is a product of the two weights.** -/
theorem defect_factor_eq (q qi z : k) (hq : q * qi = 1) :
    1 + (q - qi) * z - z ^ 2 = (z + qi) * (q - z) := by
  linear_combination -hq

/-- **The traced inverse is a two-term partial fraction.** If `r = Δ⁻¹ (a + b h − b z)`, then
`δ r (a + b q)(a − b q⁻¹) = (z + q⁻¹)(a − b q⁻¹) + (q − z)(a + b q)`. -/
theorem traced_inverse_spectral (q qi a b z Δi r : k) (hq : q * qi = 1)
    (hΔ : (a * (a + b * (q - qi)) - b ^ 2) * Δi = 1)
    (hr : r = Δi * (a + b * (q - qi) - b * z)) :
    (q + qi) * r * ((a + b * q) * (a - b * qi))
      = (z + qi) * (a - b * qi) + (q - z) * (a + b * q) := by
  rw [← pivot_factor q qi a b hq, hr]
  linear_combination (q + qi) * (a + b * (q - qi) - b * z) * hΔ

/-- **The Jensen gap, exactly.** -/
theorem jensen_gap_exact (q qi a b z : k) :
    (a + b * z) * (a + b * (q - qi) - b * z)
      = (a + b * q) * (a - b * qi) + b ^ 2 * ((z + qi) * (q - z)) := by
  ring

/-- **The weights at the Jones–Ocneanu value**: `w₊ = 1 − δ⁻²`, `w₋ = δ⁻²`. -/
theorem markov_weights (q qi z : k) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q * (q ^ 2 + 1) * (z + qi) = q ^ 4 + q ^ 2 + 1 ∧ (q ^ 2 + 1) * (q - z) = q := by
  constructor
  · linear_combination q * hz + (q ^ 2 + 1) * hq
  · linear_combination -hz

section Ladder

variable {V : Type*} [DecidableEq V]
variable {A B : Type*} [Ring A] [Ring B] [Algebra k A] [Algebra k B]

/-- **One ladder step.** The top unit `u` (pivot `a + b s` on the new strand, inverse from
`newStrand_pivot_mul_inv`) couples to the unit `c` below it by the scalars `x`, `y`; `c` has
pivot `a' + b' t` on the strand below. Eliminating `u` and taking `E` gives the pivot
`(a' − r x y) + b' t`, `r = Δ⁻¹ (a + b h − b z)`. -/
theorem ladder_step (ι : B →ₐ[k] A) (E : A →+ B) (hret : ∀ x, E (ι x) = x)
    (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y) (s : A) (h z : k)
    (hs : s * s = h • s + 1) (hEs : E s = z • 1) (L : V → V → A) (u c : V) (a b Δi : k)
    (t : B) (a' b' x y : k) (hcc : L c c = ι (a' • (1 : B) + b' • t))
    (hx : L c u = ι (x • (1 : B))) (hy : L u c = ι (y • (1 : B))) :
    E (elim L u ((Δi * (a + b * h)) • (1 : A) + (-(Δi * b)) • s) c c)
      = (a' - Δi * (a + b * h - b * z) * x * y) • (1 : B) + b' • t := by
  rw [condExp_elim_newStrand_pivot s h hs ι E hret hbim z hEs L u a b Δi c c _ _ hx hy, hcc, hret,
    smul_mul_smul_comm, one_mul, smul_smul]
  rw [show (a' - Δi * (a + b * h - b * z) * x * y) • (1 : B)
      = a' • (1 : B) - (Δi * (a + b * h - b * z) * (x * y)) • (1 : B) by
    rw [sub_smul, mul_assoc (Δi * (a + b * h - b * z)) x y]]
  abel

end Ladder

/-- **The uniform ladder.** If the traced inverse `r` of the pivot `A + b s`, `A = a − c r`,
repeats down the ladder, it solves the cubic
`δ r (A + b q)(A − b q⁻¹) = (z + q⁻¹)(A − b q⁻¹) + (q − z)(A + b q)`. -/
theorem ladder_fixed_point (q qi a b c z Δi r : k) (hq : q * qi = 1)
    (hΔ : ((a - c * r) * ((a - c * r) + b * (q - qi)) - b ^ 2) * Δi = 1)
    (hr : r = Δi * ((a - c * r) + b * (q - qi) - b * z)) :
    (q + qi) * r * (((a - c * r) + b * q) * ((a - c * r) - b * qi))
      = (z + qi) * ((a - c * r) - b * qi) + (q - z) * ((a - c * r) + b * q) :=
  traced_inverse_spectral q qi (a - c * r) b z Δi r hq hΔ hr

/-- With no new-strand part (`b = 0`) the ladder's traced inverse solves `c r² − a r + 1 = 0`. -/
theorem ladder_fixed_point_scalar (a c r : k) (hr : (a - c * r) * r = 1) :
    c * r ^ 2 - a * r + 1 = 0 := by
  linear_combination -hr

end MathlibExt.Electrical
