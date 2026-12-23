import QOU.MathlibExt.CurveZeta.Main
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Order.Chebyshev

/-!
# The Riemann hypothesis for a function field, stated algebraically

`k` is a finite field with `q` elements, `F` a finite separable extension of `k(x)`, `e` the
degree over `k` of its field of constants, `L` the numerator of its zeta function.

* `CurveRH k F`: every complex zero `z` of `L` has `|z|² q = 1`, with `|z|² = Re(z)² + Im(z)²`.
* `curveRH_iff_normSq`: equivalently `|α_i|² = q` for the reciprocal roots.
* `sq_placeCount_sub_le'`: it gives `(N_r - [e ∣ r] e (1 + q ^ r))² ≤ (2 g)² q ^ r` for all
  `r > 0`, and `sq_placeCount_sub_le` the Hasse–Weil bound `(N_r - q ^ r - 1)² ≤ 4 g² q ^ r`
  when `k` is algebraically closed in `F`. Both are statements about integers: no square root
  and no limit is used, only the Cauchy–Schwarz inequality `|∑ β_i|² ≤ n ∑ |β_i|²`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The Riemann hypothesis for `F`**: every complex zero `z` of `L` has `|z|² q = 1`. -/
def CurveRH : Prop :=
  ∀ z : ℂ, aeval z (lPoly k F) = 0 → Complex.normSq z * Nat.card k = 1

theorem card_ne_zero_complex : (Nat.card k : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'

variable {k F}

/-- A zero of `L` is the inverse of a reciprocal root, and conversely. -/
theorem aeval_lPoly_eq_zero_iff {ι : Type*} [Fintype ι] {α : ι → ℂ}
    (hα : (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X)) (z : ℂ) :
    aeval z (lPoly k F) = 0 ↔ ∃ i, α i * z = 1 := by
  have h1 : aeval z (lPoly k F) = ∏ i, (1 - α i * z) := by
    rw [aeval_def, ← eval_map, show algebraMap ℤ ℂ = Int.castRingHom ℂ from rfl, hα, eval_prod]
    simp
  rw [h1, Finset.prod_eq_zero_iff]
  simp only [Finset.mem_univ, true_and, sub_eq_zero]
  exact exists_congr fun i => eq_comm

theorem ne_zero_of_pairing {ι : Type*} {α : ι → ℂ} {σ : ι → ι}
    (hσ : ∀ i, α i * α (σ i) = Nat.card k) (i : ι) : α i ≠ 0 := fun h => by
  have := hσ i
  rw [h, zero_mul] at this
  exact card_ne_zero_complex k this.symm

/-- The Riemann hypothesis in terms of any family of reciprocal roots: `|α_i|² = q`. -/
theorem curveRH_iff_normSq {ι : Type*} [Fintype ι] {α : ι → ℂ} (h0 : ∀ i, α i ≠ 0)
    (hα : (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X)) :
    CurveRH k F ↔ ∀ i, Complex.normSq (α i) = Nat.card k := by
  constructor
  · intro h i
    have := h (α i)⁻¹ ((aeval_lPoly_eq_zero_iff hα _).2 ⟨i, mul_inv_cancel₀ (h0 i)⟩)
    have hu : Complex.normSq (α i) * Complex.normSq (α i)⁻¹ = 1 := by
      rw [← map_mul, mul_inv_cancel₀ (h0 i), map_one]
    calc Complex.normSq (α i) = Complex.normSq (α i) * (Complex.normSq (α i)⁻¹ * Nat.card k) := by
          rw [this, mul_one]
      _ = Nat.card k := by rw [← mul_assoc, hu, one_mul]
  · intro h z hz
    obtain ⟨i, hi⟩ := (aeval_lPoly_eq_zero_iff hα z).1 hz
    have := congrArg Complex.normSq hi
    rw [map_mul, map_one, h i] at this
    rw [mul_comm]; exact this

/-- **Cauchy–Schwarz** for `|z|²`: `|∑ β_i|² ≤ n ∑ |β_i|²`. -/
theorem normSq_sum_le {ι : Type*} (s : Finset ι) (β : ι → ℂ) :
    Complex.normSq (∑ i ∈ s, β i) ≤ s.card * ∑ i ∈ s, Complex.normSq (β i) := by
  simp only [Complex.normSq_apply, Complex.re_sum, Complex.im_sum, ← sq]
  rw [Finset.sum_add_distrib, mul_add]
  exact add_le_add sq_sum_le_card_mul_sum_sq sq_sum_le_card_mul_sum_sq

/-- **The Hasse–Weil bound** for any field of constants, squared:
`(N_r - [e ∣ r] e (1 + q ^ r))² ≤ (2 g)² q ^ r`. -/
theorem sq_placeCount_sub_le' (h : CurveRH k F) {r : ℕ} (hr : 0 < r) :
    ((placeCount k F r : ℝ) -
      (if constDeg k F ∣ r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0)) ^ 2 ≤
        (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hn := (curveRH_iff_normSq (ne_zero_of_pairing hσ) hα).1 h
  have e : (((placeCount k F r : ℝ) - (if constDeg k F ∣ r then
      (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0) : ℝ) : ℂ) = -∑ i, α i ^ r := by
    have := hN r hr
    split_ifs at this ⊢ <;> push_cast <;> rw [this] <;> ring
  have h1 := congrArg Complex.normSq e
  rw [Complex.normSq_ofReal, Complex.normSq_neg] at h1
  rw [sq, h1]
  refine (normSq_sum_le _ _).trans (le_of_eq ?_)
  simp only [map_pow, hn, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast; ring

/-- **The Hasse–Weil bound** `(N_r - q ^ r - 1)² ≤ (2 g)² q ^ r`, for `k` algebraically closed
in `F`. -/
theorem sq_placeCount_sub_le (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (h : CurveRH k F) {r : ℕ} (hr : 0 < r) :
    ((placeCount k F r : ℝ) - (Nat.card k : ℝ) ^ r - 1) ^ 2 ≤
      (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r := by
  have := sq_placeCount_sub_le' h hr
  rw [constDeg_eq_one k F hk, if_pos (one_dvd r)] at this
  convert this using 2
  push_cast; ring

/-- The lower half of the squared bound at an even exponent: `x ≥ c - 2 g q ^ s`. It holds in
any ordered commutative ring; no division is used. -/
theorem le_of_sq_sub_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x c B : R} (hB : 0 ≤ B) (h : (x - c) ^ 2 ≤ B ^ 2) : c - B ≤ x := by
  nlinarith [sq_nonneg (x - c + B)]

end RiemannRoch
