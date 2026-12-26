import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The HS Levi-Civita braiding has no eigenvalue 1 off `q = 1`

On the torsion-free bicovariant bimodule family `σ_∇ = x P₁₁ + y P₃₃ − Pₐ − P_b` of `Γ_1(u)`
(N28, `T2NoBicovariantQLC`), the Heckenberger–Schmüdgen Levi-Civita point has
`2q²y = q⁴ + 1` and `2q⁴x = −q⁸ + q⁶ + 2q⁴ + q² − 1` (`hs_lc_point`). The blocks `Pₐ`, `P_b`
carry eigenvalue `−1`, so `σ_∇` has eigenvalue `1` only if `x = 1` or `y = 1`.

The identities below show `x − 1` and `y − 1` factor through `q² − 1`. So for `q² ≠ 1` and
`q⁴ + q² + 1 ≠ 0` the space `ker(1 − σ_∇)` is zero, and a Heckenberger-type Clifford
algebra `T(Γ)/⟨ρ − g(ρ) : ρ ∈ ker(1 − σ_∇)⟩` built from the HS braiding has no quadratic
relations: it is the tensor algebra. Read the classical symmetric part as the blocks
`P₁₁ + P₃₃` instead, and the quotient is Heckenberger's `Cl(Γ, σ, g)` again.
Audit: `docs/audits/2026-12-19-q-clifford-spin-lift-hs-levi-civita.md` §7.
-/

namespace QOU.PreTranscription.T2HsBraidingNoUnitEigenvalue

variable {R : Type*} [CommRing R]

/-- `y − 1` at the HS point: `2q²(y − 1) = (q² − 1)²`. -/
theorem hs_y_sub_one (q y : R) (hy : 2 * q ^ 2 * y = q ^ 4 + 1) :
    2 * q ^ 2 * (y - 1) = (q ^ 2 - 1) ^ 2 := by
  linear_combination hy

/-- `x − 1` at the HS point: `2q⁴(x − 1) = −(q² − 1)²(q⁴ + q² + 1)`. -/
theorem hs_x_sub_one (q x : R) (hx : 2 * q ^ 4 * x = -q ^ 8 + q ^ 6 + 2 * q ^ 4 + q ^ 2 - 1) :
    2 * q ^ 4 * (x - 1) = -((q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
  linear_combination hx

/-- Off `q² = 1`, neither HS block coefficient equals `1`, so `σ_∇` has no eigenvalue `1`. -/
theorem hs_no_unit_eigenvalue [NoZeroDivisors R] (q x y : R)
    (h1 : q ^ 2 - 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (hy : 2 * q ^ 2 * y = q ^ 4 + 1)
    (hx : 2 * q ^ 4 * x = -q ^ 8 + q ^ 6 + 2 * q ^ 4 + q ^ 2 - 1) :
    x ≠ 1 ∧ y ≠ 1 := by
  constructor
  · intro hx1
    have h := hs_x_sub_one q x hx
    rw [hx1, sub_self, mul_zero] at h
    have : (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h' | h'
    · exact h1 (pow_eq_zero_iff (by norm_num) |>.mp h')
    · exact h3 h'
  · intro hy1
    have h := hs_y_sub_one q y hy
    rw [hy1, sub_self, mul_zero] at h
    exact h1 (pow_eq_zero_iff (by norm_num) |>.mp h.symm)

end QOU.PreTranscription.T2HsBraidingNoUnitEigenvalue

#print axioms QOU.PreTranscription.T2HsBraidingNoUnitEigenvalue.hs_y_sub_one
#print axioms QOU.PreTranscription.T2HsBraidingNoUnitEigenvalue.hs_x_sub_one
#print axioms QOU.PreTranscription.T2HsBraidingNoUnitEigenvalue.hs_no_unit_eigenvalue
