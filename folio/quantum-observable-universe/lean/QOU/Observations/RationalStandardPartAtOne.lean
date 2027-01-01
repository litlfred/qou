import QOU.Observations.PolynomialEval

/-!
# The standard part of a rational function at `1 + ε`

For real polynomials `p`, `d` with `d(1) ≠ 0`, the value of `p / d` at the surreal point `1 + ε`
is finite and its standard part is `p(1) / d(1)`. The statements are in cleared form: `x` is any
element with `d(1 + ε) * x = p(1 + ε)`, and the conclusion is `d(1) * st x = p(1)`.

This is the part of `conj:classical-limit-stpart` that has a statement: for structure constants
that are rational in `q` and regular at `q = 1`, the standard part of the evaluation at `1 + ε`
is the value at `1`. The polynomial case is `standardPart_polySubstrateEval`.
-/

namespace QOU.AppendixSurreals

open SurrealField Polynomial

universe u

variable {K : Type u} [SurrealBase K]

/-- Cleared form, finiteness assumed: if `d(1 + ε) * x = p(1 + ε)` and `x` is finite, then
`d(1) * st x = p(1)`. -/
theorem standardPart_of_polySubstrateEval_mul_eq (p d : ℝ[X]) {x : K} (hx : IsFinite x)
    (h : polySubstrateEval (K := K) d * x = polySubstrateEval p) :
    d.eval 1 * standardPart x = p.eval 1 := by
  have h' := congrArg standardPart h
  rwa [standardPart_mul (polySubstrateEval_isFinite d) hx, standardPart_polySubstrateEval,
    standardPart_polySubstrateEval] at h'

/-- A finite element whose standard part is not `0` has a finite inverse. -/
private theorem isFinite_inv_of_standardPart_ne_zero {y : K} (hy : IsFinite y)
    (h : standardPart y ≠ 0) : IsFinite y⁻¹ := by
  have hr : (0 : ℝ) < |standardPart y| / 2 := by positivity
  have h1 := standardPart_spec hy _ hr
  have h2 : SurrealField.ofReal (K := K) |standardPart y| =
      2 * SurrealField.ofReal (K := K) (|standardPart y| / 2) := by
    rw [← map_ofNat (SurrealField.ofReal (K := K)) 2, ← map_mul]
    congr 1; ring
  have h3 : SurrealField.ofReal (K := K) (|standardPart y| / 2) < |y| := by
    have h4 := abs_sub_abs_le_abs_sub (SurrealField.ofReal (K := K) (standardPart y)) y
    rw [abs_sub_comm, SurrealField.ofReal_abs, h2] at h4
    linarith
  have hpos : (0 : K) < SurrealField.ofReal (K := K) (|standardPart y| / 2) := by
    simpa using SurrealField.ofReal_strictMono (K := K) hr
  obtain ⟨n, hn⟩ := exists_nat_ge (|standardPart y| / 2)⁻¹
  refine ⟨n, ?_⟩
  rw [abs_inv]
  refine (inv_anti₀ hpos h3.le).trans ?_
  rw [← map_inv₀, ← map_natCast (SurrealField.ofReal (K := K))]
  exact (SurrealField.ofReal_strictMono (K := K)).monotone hn

/-- Regularity at `1` gives finiteness: if `d(1) ≠ 0` and `d(1 + ε) * x = p(1 + ε)`, then `x` is
finite. -/
theorem isFinite_of_polySubstrateEval_mul_eq (p d : ℝ[X]) (hd : d.eval 1 ≠ 0) {x : K}
    (h : polySubstrateEval (K := K) d * x = polySubstrateEval p) : IsFinite x := by
  have hdfin : IsFinite (polySubstrateEval (K := K) d) := polySubstrateEval_isFinite d
  have hst : standardPart (polySubstrateEval (K := K) d) ≠ 0 := by
    rw [standardPart_polySubstrateEval]; exact hd
  have hne : polySubstrateEval (K := K) d ≠ 0 := by
    intro h0
    rw [h0, standardPart_zero] at hst
    exact hst rfl
  have hinv : IsFinite (polySubstrateEval (K := K) d)⁻¹ :=
    isFinite_inv_of_standardPart_ne_zero hdfin hst
  have hx : x = (polySubstrateEval (K := K) d)⁻¹ * polySubstrateEval p := by
    rw [← h, ← mul_assoc, inv_mul_cancel₀ hne, one_mul]
  rw [hx]
  exact IsFinite.mul hinv (polySubstrateEval_isFinite p)

/-- **Standard part of a rational function regular at `1`.** If `d(1) ≠ 0` and
`d(1 + ε) * x = p(1 + ε)`, then `x` is finite and `d(1) * st x = p(1)`. -/
theorem standardPart_rational_at_one_add_epsilon (p d : ℝ[X]) (hd : d.eval 1 ≠ 0) {x : K}
    (h : polySubstrateEval (K := K) d * x = polySubstrateEval p) :
    IsFinite x ∧ d.eval 1 * standardPart x = p.eval 1 :=
  ⟨isFinite_of_polySubstrateEval_mul_eq p d hd h,
    standardPart_of_polySubstrateEval_mul_eq p d (isFinite_of_polySubstrateEval_mul_eq p d hd h) h⟩

end QOU.AppendixSurreals
