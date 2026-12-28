import QOU.MassTheory.Backing.YLambdaCyclotomicFactorization
import BraidKnotOctonion.MarkovTraceInstance
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand

/-!
# Cyclotomic factorisation of the Markov weights, item by item

`q = ť²`, the Markov parameter is `z = q³/(q² + 1)`, and `λ` is any Young diagram, of any size `n`. Then
`y_λ = P_λ(ť)/Φ₈(ť)^n`, where `P_λ = 0` for three or more rows and `P_λ = X^{4λ₂} ∏_{e ∣ λ₁ - λ₂ + 1, e ≠ 1} Φ_e(X⁴)`
otherwise. So the numerator is a power of `X` times cyclotomic polynomials too. The `y_λ` are the weights of the Markov
trace on the irreducible blocks.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.YLambdaCyclotomicFactorization

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.QBeta.WenzlWeight Polynomial

/-- The numerator `P_λ`. -/
noncomputable def numer (μ : YoungDiagram) : ℤ[X] :=
  if μ.rowLen 2 = 0 then X ^ (4 * μ.rowLen 1) * ∑ i ∈ Finset.range (μ.rowLen 0 - μ.rowLen 1 + 1), X ^ (4 * i) else 0

/-- `P_λ` is a power of `X` times cyclotomic polynomials at `X⁴`. -/
theorem numer_eq_prod (μ : YoungDiagram) (h : μ.rowLen 2 = 0) : numer μ = X ^ (4 * μ.rowLen 1) *
    ∏ e ∈ (μ.rowLen 0 - μ.rowLen 1 + 1).divisors.erase 1, (cyclotomic e ℤ).comp (X ^ 4) := by
  have h1 := congrArg (Polynomial.compRingHom (X ^ 4 : ℤ[X]))
    (prod_cyclotomic_eq_geom_sum (Nat.succ_pos (μ.rowLen 0 - μ.rowLen 1)) ℤ)
  simp only [map_prod, map_sum, coe_compRingHom_apply, X_pow_comp, ← pow_mul] at h1
  rw [numer, if_pos h, ← h1]

variable {K : Type*} [CommRing K]

/-- `y_λ = P_λ(ť)/Φ₈(ť)^n`. -/
theorem weight_eq (t : K) (ht : IsUnit t) (hΦ : IsUnit (t ^ 4 + 1))
    (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (t ^ 4) ^ i)) (μ : YoungDiagram) :
    ocneanuWeight (t ^ 2) ((t ^ 2) ^ 3 * Ring.inverse ((t ^ 2) ^ 2 + 1)) μ
      = aeval t (numer μ) * Ring.inverse (aeval t (cyclotomic 8 ℤ)) ^ μ.cells.card := by
  have hq4 : (t ^ 2) ^ 2 + 1 = t ^ 4 + 1 := by ring
  have hq21 : IsUnit ((t ^ 2) ^ 2 + 1) := by rw [hq4]; exact hΦ
  have hΦt : aeval t (cyclotomic 8 ℤ) = t ^ 4 + 1 := by rw [cyclotomic_eight]; simp
  rcases Nat.eq_zero_or_pos (μ.rowLen 2) with h2 | h2
  · have hba : μ.rowLen 1 ≤ μ.rowLen 0 := μ.rowLen_anti 0 1 (by omega)
    have hμ := eq_twoRow_of_rowLen_two_eq_zero μ h2
    have hgen' : ∀ i : ℕ, 0 < i → IsUnit (1 - ((t ^ 2) ^ 2) ^ i) := fun i hi => by
      rw [show ((t ^ 2) ^ 2) ^ i = (t ^ 4) ^ i by ring]; exact hgen i hi
    rw [numer, if_pos h2, ocneanuWeight_conventionD_eq_schurPrincipal_ring (t ^ 2) (ht.pow 2) hq21, hΦt, ← hq4,
      QOU.QInteger.inverse_pow]
    congr 1
    conv_lhs => rw [hμ, schurPrincipal_twoRow_ring _ hgen' hba]
    simp only [map_mul, map_pow, map_sum, aeval_X]
    congr 1
    · ring
    · exact Finset.sum_congr rfl fun i _ => by ring
  · rw [weight_eq_zero_of_three_rows (t ^ 2) hq21 μ h2, numer, if_neg h2.ne', map_zero, zero_mul]

/-- **Cyclotomic factorisation of `y_λ`, every item.** For every size:

1. `y_λ = P_λ(ť)/Φ₈(ť)^n` with `P_λ` an integer polynomial, `Φ₈(ť)` a unit and `Φ₈ = X⁴ + 1`;
2. with at most two rows, `P_λ = X^{4λ₂}(1 + X⁴ + ⋯ + X^{4(λ₁ - λ₂)})`, a power of `X` times cyclotomic polynomials at
   `X⁴`; with three or more rows `P_λ = 0`;
3. the `y_λ` are the weights of every Markov trace with parameter `z` on the irreducible blocks. -/
theorem y_lambda_cyclotomic_every_item (t ti : K) (ht : t ^ 2 * ti = 1)
    (hq2 : GenericParameter.GenericUnits (t ^ 2)) :
    (cyclotomic 8 ℤ = X ^ 4 + 1 ∧ IsUnit (aeval t (cyclotomic 8 ℤ))) ∧
    (∀ μ : YoungDiagram, ocneanuWeight (t ^ 2) ((t ^ 2) ^ 3 * Ring.inverse ((t ^ 2) ^ 2 + 1)) μ
      = aeval t (numer μ) * Ring.inverse (aeval t (cyclotomic 8 ℤ)) ^ μ.cells.card) ∧
    (∀ μ : YoungDiagram, μ.rowLen 2 = 0 →
      numer μ = X ^ (4 * μ.rowLen 1) * ∑ i ∈ Finset.range (μ.rowLen 0 - μ.rowLen 1 + 1), X ^ (4 * i) ∧
      numer μ = X ^ (4 * μ.rowLen 1) *
        ∏ e ∈ (μ.rowLen 0 - μ.rowLen 1 + 1).divisors.erase 1, (cyclotomic e ℤ).comp (X ^ 4)) ∧
    (∀ μ : YoungDiagram, μ.rowLen 2 ≠ 0 → numer μ = 0) ∧
    ∀ (T : HeckeCoset.MarkovTraceFamily K (t ^ 2) ti ((t ^ 2) ^ 3 * Ring.inverse ((t ^ 2) ^ 2 + 1))) (n : ℕ)
      (x : Hecke K (t ^ 2) ti n), T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        ocneanuWeight (t ^ 2) ((t ^ 2) ^ 3 * Ring.inverse ((t ^ 2) ^ 2 + 1)) ν.1
          * (seminormalRepOf (t ^ 2) ti ht hq2 n ν.2 x).trace := by
  have hu : IsUnit t := isUnit_of_mul_isUnit_left (y := t * ti) (by rw [← mul_assoc, ← pow_two, ht]; exact isUnit_one)
  have hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (t ^ 4) ^ i) := fun i hi => by
    have h := hq2 (2 * i : ℕ) (by exact_mod_cast (by omega : 2 * i ≠ 0))
    rw [GenericParameter.rzpow_natCast] at h
    convert h using 2; ring
  have hΦ : IsUnit (t ^ 4 + 1) := by
    refine isUnit_of_mul_isUnit_left (y := 1 - t ^ 4) ?_
    convert hgen 2 two_pos using 1; ring
  have hq4 : (t ^ 2) ^ 2 + 1 = t ^ 4 + 1 := by ring
  refine ⟨⟨cyclotomic_eight, by rw [cyclotomic_eight]; simpa using hΦ⟩, weight_eq t hu hΦ hgen, fun μ h =>
    ⟨by rw [numer, if_pos h], numer_eq_prod μ h⟩, fun μ h => by rw [numer, if_neg h], fun T n x => ?_⟩
  rw [eq_wtraceOf_of_markov (t ^ 2) ti ht hq2 (by rw [hq4]; exact hΦ)
    (fun i hi => by rw [show ((t ^ 2) ^ 2) ^ i = (t ^ 4) ^ i by ring]; exact hgen i hi) T n x, wtraceOf_apply]

end QOU.MassTheory.Backing.YLambdaCyclotomicFactorization
