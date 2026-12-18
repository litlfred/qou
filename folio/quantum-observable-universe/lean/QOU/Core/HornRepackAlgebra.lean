import Mathlib.Data.Real.Basic
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.Data.Nat.Factorial.BigOperators
import QOU.Core.HornAlgebraicRepack
import QOU.Core.SlotCoeffBounds

/-!
# The algebraic horn: integrality, classical limit and quotient forms

Moved out of `QOU.Transcendental.HornRepackReal` by the per-theorem strangler (names and
namespace unchanged). Over `ℝ` as a carrier ring only (`S ℝ n` is the integer-coefficient
Chebyshev family): `S_n(x)` is integral over `ℤ` whenever `x` is; the classical limit
`∏ S_i(2) = k!`; and the two quotient forms (area × volume, slot coefficient) over a field.
No limit, trig function, norm or integral occurs.
-/

set_option autoImplicit false

namespace QOU.Transcendental.HornRepackReal

open Finset Polynomial Polynomial.Chebyshev

/-- `S_n(x)` is an algebraic integer whenever `x` is: `S` has integer coefficients. -/
theorem isIntegral_S_eval {x : ℝ} (hx : IsIntegral ℤ x) (n : ℤ) :
    IsIntegral ℤ ((S ℝ n).eval x) := by
  rw [← map_S (Int.castRingHom ℝ), eval_map]
  have : eval₂ (Int.castRingHom ℝ) x (S ℤ n) = aeval x (S ℤ n) := rfl
  rw [this]
  exact adjoin_le_integralClosure hx (Polynomial.aeval_mem_adjoin_singleton ℤ x)

/-- **Classical limit of the volume.** At `δ = 2` (`h → 0`, `s → 0`) the volume is `k!`. -/
theorem volume_classical (k : ℕ) :
    ∏ i ∈ range k, (S ℝ (i : ℤ)).eval 2 = (k.factorial : ℝ) :=
  QOU.Core.HornAlgebraicRepack.volume_at_classical k

/-! ### Quotient forms (they divide) -/

section Quotient

open QOU.Core.HornAlgebraicRepack

/-- **Area × volume in a `ℚ`-algebra.** `∏ (q^j − q'^j) = ((q − q')ᵏ k!) · ∏ (⟨j⟩ / j)`;
the volume factor is `1` at `δ = 2`. Over a commutative `ℚ`-algebra each `j` is a unit and
`⟨j⟩ / j` is `⟨j⟩ · Ring.inverse j` (`= ⟨j⟩ / j` over a field of characteristic zero). -/
theorem prod_sub_inv_pow_eq_area_mul_volume {K : Type*} [CommRing K] [Algebra ℚ K]
    (q q' : K) (hq : q * q' = 1) (k : ℕ) :
    ∏ i ∈ range k, (q ^ (i + 1) - q' ^ (i + 1)) =
      ((q - q') ^ k * (k.factorial : K)) *
        ∏ i ∈ range k, (qsym q q' i * Ring.inverse ((i + 1 : ℕ) : K)) := by
  have hu : ∀ i : ℕ, IsUnit ((i + 1 : ℕ) : K) := fun i => by
    have h := (isUnit_iff_ne_zero.mpr
      (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero i) : ((i + 1 : ℕ) : ℚ) ≠ 0)).map (algebraMap ℚ K)
    simpa using h
  have h1 : (k.factorial : K) * ∏ i ∈ range k, Ring.inverse ((i + 1 : ℕ) : K) = 1 := by
    rw [← prod_range_add_one_eq_factorial, Nat.cast_prod, ← prod_mul_distrib]
    exact prod_eq_one fun i _ => Ring.mul_inverse_cancel _ (hu i)
  rw [QOU.Core.HornAlgebraicRepack.prod_sub_inv_pow_eq q q' hq, prod_mul_distrib]
  linear_combination (-(q - q') ^ k * ∏ i ∈ range k, qsym q q' i) * h1

/-- **Slot coefficient = area × volume.** In a commutative ring, with `q p = 1`, `h = q − p`:
`e_n = p^{n²} / (p²;p²)_n = p^{n² − Σ_{j≤n} j} / (hⁿ ∏_{j≤n} ⟨j⟩)`, the division being
multiplication by `Ring.inverse` (over a field, `/`). -/
theorem slotCoeff_eq_area_volume {K : Type*} [CommRing K] (q p : K) (hq : q * p = 1) (n : ℕ) :
    QOU.Core.QPochhammerHornSplit.slotCoeff p n =
      p ^ (n ^ 2) * Ring.inverse
        (p ^ (∑ i ∈ range n, (i + 1)) * ((q - p) ^ n * ∏ i ∈ range n, qsym q p i)) := by
  unfold QOU.Core.QPochhammerHornSplit.slotCoeff
  rw [QOU.Core.HornAlgebraicRepack.qPochSelf_sq_eq q p hq]

end Quotient

end QOU.Transcendental.HornRepackReal
