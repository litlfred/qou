import QOU.StandardModel.TransferMatrixLie

/-!
# prop:transfer-matrix-difference-equation

`T = cσ + d` with `σ² = hσ + 1` obeys `T² = (ch + 2d)T − (d² + cdh − c²)`, hence a
second-order linear recurrence for its powers (`transfer_sq`,
`transfer_pow_recurrence` in `QOU.StandardModel.TransferMatrixLie`). This file adds
the third sentence of the statement: when `h = q − q⁻¹` for a unit `q`, the two
characteristic roots are `cq + d` and `d − cq⁻¹`, the values of `T` under the two
characters `σ ↦ q`, `σ ↦ −q⁻¹` of the relation `σ² = hσ + 1`. Everything is over a
commutative ring; `q⁻¹` is the inverse of the unit `q` (no division).

LaTeX: `\label{prop:transfer-matrix-difference-equation}`
-/

namespace QOU.TransferMatrixLie

section Roots

variable {R : Type*} [CommRing R]

/-- The two roots `cq + d`, `d − cq⁻¹` have sum `ch + 2d` and product
`d² + cdh − c²` when `h = q − q⁻¹`: they are the roots of the characteristic
polynomial `X² − (ch + 2d)X + (d² + cdh − c²)` of the recurrence. -/
theorem transfer_char_roots (q : Rˣ) (c d : R) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    ((c * q + d) + (d - c * ↑q⁻¹) = c * h + 2 * d) ∧
      ((c * q + d) * (d - c * ↑q⁻¹) = d ^ 2 + c * d * h - c ^ 2) := by
  intro h
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  refine ⟨by simp only [h]; ring, ?_⟩
  simp only [h]
  linear_combination (-c ^ 2) * hq

/-- Each root is a root of the characteristic polynomial
`X² − (ch + 2d)X + (d² + cdh − c²)`. -/
theorem transfer_char_root_eval (q : Rˣ) (c d : R) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    ((c * q + d) ^ 2 - (c * h + 2 * d) * (c * q + d) + (d ^ 2 + c * d * h - c ^ 2) = 0) ∧
      ((d - c * ↑q⁻¹) ^ 2 - (c * h + 2 * d) * (d - c * ↑q⁻¹)
        + (d ^ 2 + c * d * h - c ^ 2) = 0) := by
  intro h
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  refine ⟨?_, ?_⟩
  · simp only [h]; linear_combination c ^ 2 * hq
  · simp only [h]; linear_combination c ^ 2 * hq

/-- The two characters: `x = q` and `x = −q⁻¹` both satisfy `x² = hx + 1` for
`h = q − q⁻¹`, and `T = cσ + d` takes the values `cq + d` and `d − cq⁻¹` under them. -/
theorem hecke_characters (q : Rˣ) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    ((q : R) ^ 2 = h * q + 1) ∧ ((-(↑q⁻¹ : R)) ^ 2 = h * (-(↑q⁻¹ : R)) + 1) := by
  intro h
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  refine ⟨?_, ?_⟩
  · simp only [h]; linear_combination hq
  · simp only [h]; linear_combination hq

end Roots

section Bundle

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **prop:transfer-matrix-difference-equation**, the whole statement: the quadratic,
the recurrence for every `n`, and, for `h = q − q⁻¹` with `q` a unit, the sum and
product of the character values `cq + d`, `d − cq⁻¹` are the two coefficients of the
recurrence. -/
theorem transfer_matrix_difference_equation {h c d : R} {σ : A}
    (H : σ * σ = h • σ + 1) :
    ((c • σ + algebraMap R A d) * (c • σ + algebraMap R A d)
      = (c * h + 2 * d) • (c • σ + algebraMap R A d)
        - algebraMap R A (d ^ 2 + c * d * h - c ^ 2)) ∧
    (∀ n : ℕ, (c • σ + algebraMap R A d) ^ (n + 2)
      = (c * h + 2 * d) • (c • σ + algebraMap R A d) ^ (n + 1)
        - (d ^ 2 + c * d * h - c ^ 2) • (c • σ + algebraMap R A d) ^ n) ∧
    (∀ q : Rˣ, h = (q : R) - ↑q⁻¹ →
      ((c * q + d) + (d - c * ↑q⁻¹) = c * h + 2 * d) ∧
        ((c * q + d) * (d - c * ↑q⁻¹) = d ^ 2 + c * d * h - c ^ 2)) := by
  refine ⟨transfer_sq H, fun n => transfer_pow_recurrence H n, ?_⟩
  intro q hh
  subst hh
  exact transfer_char_roots q c d

end Bundle

end QOU.TransferMatrixLie
