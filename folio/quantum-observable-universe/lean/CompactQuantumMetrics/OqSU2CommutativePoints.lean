import CompactQuantumMetrics.OqSU2Relations
import Mathlib.Tactic.LinearCombination

/-!
# The commutative points of `O_q(SU(2))` form the diagonal torus

Let `q² − 1` be a non-zero-divisor in a commutative algebra `H`. A homomorphism
`π : O_q(SU(2)) → H` sends `β` and `γ` to `0`, and `π α · π δ = 1`. So transition functions with
values in a commutative ring see only the diagonal torus: on commutative overlaps, a cocycle for the
quantum group at `q² ≠ 1` is a cocycle for the torus, and the lift of a twisted cocycle along the
tangent tower is then the theorem for commutative Hopf algebras,
`TangentAlgebra.exists_cosimplicial_lift`.
-/

set_option autoImplicit false

open MathlibExt.QuantumSL2

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R H : Type*} [CommRing R] [CommRing H] [Algebra R H] {q : Rˣ}

/-- In a commutative algebra where `q² − 1` is not a zero divisor, the relations of quantum `SL₂`
force `b = c = 0` and `a d = 1`. -/
theorem rel_comm_iff (hq : ∀ x : H, algebraMap R H ((q : R) ^ 2 - 1) * x = 0 → x = 0)
    {a b c d : H} : Rel q a b c d ↔ b = 0 ∧ c = 0 ∧ a * d = 1 := by
  constructor
  · intro h
    have hu : algebraMap R H (q : R) * algebraMap R H ((q⁻¹ : Rˣ) : R) = 1 := by
      rw [← map_mul, Units.mul_inv, map_one]
    have hab := h.ab
    have hac := h.ac
    have had := h.ad
    have hda := h.da
    rw [Algebra.smul_def] at hab hac had hda
    have hbc : b * c = 0 := by
      apply hq
      rw [map_sub, map_pow, map_one]
      linear_combination algebraMap R H (q : R) * (hda - had) + b * c * hu
    have hb0 : a * b = 0 := by
      apply hq
      rw [map_sub, map_pow, map_one]
      linear_combination -(algebraMap R H (q : R) + 1) * hab
    have hc0 : a * c = 0 := by
      apply hq
      rw [map_sub, map_pow, map_one]
      linear_combination -(algebraMap R H (q : R) + 1) * hac
    have h1 : a * d = 1 := by rw [had, hbc, mul_zero, add_zero]
    exact ⟨by linear_combination d * hb0 - b * h1, by linear_combination d * hc0 - c * h1, h1⟩
  · rintro ⟨rfl, rfl, h⟩
    constructor <;> simp [h, mul_comm d a]

/-- **A point of `O_q(SU(2))` with commutative values lies on the diagonal torus.** -/
theorem commutative_point (hq : ∀ x : H, algebraMap R H ((q : R) ^ 2 - 1) * x = 0 → x = 0)
    (π : OqSU2 R q →ₐ[R] H) : π (β q) = 0 ∧ π (γ q) = 0 ∧ π (α q) * π (δ q) = 1 :=
  (rel_comm_iff hq).1 (rel_of_algHom π)

end QOU.AlgebraicSubstrate.OqSU2
