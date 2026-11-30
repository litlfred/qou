import Mathlib.Tactic
import Mathlib.Algebra.Algebra.Basic

/-!
# M_tower front F3d — slot transport inside the trace

Probe-side Lean for `computations/probes/mtower/f3d_slot_transport_probe.py` (epic `qou-mtwr`,
bean `qou-mfx2`). Not a content block.

* `spectral_split`: in any `R`-algebra with `σ² = hσ + 1`, `h = q − q⁻¹`, the projectors
  `P₊ = (σ + q⁻¹)/[2]`, `P₋ = (q − σ)/[2]` satisfy `P₊ + P₋ = 1`, `σP₊ = qP₊`, `σP₋ = −q⁻¹P₋`,
  and `a + bσ = (a + bq)P₊ + (a − b/q)P₋`. So the slot transport `E(X) := E(λ₊)P₊ + E(λ₋)P₋`
  is well defined and is again a letter `α + βσ`.
* `h_normalisation`: `h · q⁻¹ / (1 − q⁻²) = 1`, i.e. `h Σₘ q^{−(2m+1)} = 1`: `h` is the unique
  prefactor with `h ln E(x) = x + O(x²)`.
* `prod_one_add_smul_idem`: for an idempotent `e`, `∏ₘ (1 + tₘ e) = 1 + (∏ₘ (1 + tₘ) − 1) e`.
  Hence for every linear functional `φ`, `φ(∏ₘ (1 + tₘ e))` is affine in `φ(e)`: no single
  pairing `⟨y, F(e_k) y⟩/⟨y, y⟩` equals `E(cos²θ_k) = ∏ₘ (1 + tₘ cos²θ_k)` (T3, refuted-(b)
  for that class).
-/

namespace QOU.SchurWeyl.MTowerF3d

section Spectral

variable {R A : Type*} [Field R] [Ring A] [Algebra R A]

theorem spectral_split (q : R) (hq : q ≠ 0) (h2 : q + q⁻¹ ≠ 0) (σ : A)
    (hσ : σ * σ = algebraMap R A (q - q⁻¹) * σ + 1) :
    let P := algebraMap R A (q + q⁻¹)⁻¹ * (σ + algebraMap R A q⁻¹)
    let N := algebraMap R A (q + q⁻¹)⁻¹ * (algebraMap R A q - σ)
    P + N = 1 ∧ σ * P = algebraMap R A q * P ∧ σ * N = algebraMap R A (-q⁻¹) * N ∧
      ∀ a b : R, algebraMap R A a + algebraMap R A b * σ =
        algebraMap R A (a + b * q) * P + algebraMap R A (a - b * q⁻¹) * N := by
  intro P N
  have hc : ∀ r : R, ∀ x : A, x * algebraMap R A r = algebraMap R A r * x :=
    fun r x => (Algebra.commutes r x).symm
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [P, N, ← mul_add]
    rw [show σ + algebraMap R A q⁻¹ + (algebraMap R A q - σ) = algebraMap R A (q + q⁻¹) by
      rw [map_add]; abel]
    rw [← map_mul, inv_mul_cancel₀ h2, map_one]
  · show σ * (algebraMap R A (q + q⁻¹)⁻¹ * (σ + algebraMap R A q⁻¹)) =
      algebraMap R A q * (algebraMap R A (q + q⁻¹)⁻¹ * (σ + algebraMap R A q⁻¹))
    rw [← mul_assoc σ, hc, mul_assoc,
      show algebraMap R A q * (algebraMap R A (q + q⁻¹)⁻¹ * (σ + algebraMap R A q⁻¹)) =
        algebraMap R A (q + q⁻¹)⁻¹ * (algebraMap R A q * (σ + algebraMap R A q⁻¹)) by
        rw [← mul_assoc, ← mul_assoc, ← map_mul, ← map_mul, mul_comm]]
    congr 1
    rw [mul_add σ, hσ, hc q⁻¹ σ, mul_add (algebraMap R A q), ← map_mul, mul_inv_cancel₀ hq,
      map_one, map_sub]
    noncomm_ring
  · show σ * (algebraMap R A (q + q⁻¹)⁻¹ * (algebraMap R A q - σ)) =
      algebraMap R A (-q⁻¹) * (algebraMap R A (q + q⁻¹)⁻¹ * (algebraMap R A q - σ))
    rw [← mul_assoc σ, hc, mul_assoc,
      show algebraMap R A (-q⁻¹) * (algebraMap R A (q + q⁻¹)⁻¹ * (algebraMap R A q - σ)) =
        algebraMap R A (q + q⁻¹)⁻¹ * (algebraMap R A (-q⁻¹) * (algebraMap R A q - σ)) by
        rw [← mul_assoc, ← mul_assoc, ← map_mul, ← map_mul, mul_comm]]
    congr 1
    rw [mul_sub σ, hσ, hc q σ, mul_sub (algebraMap R A (-q⁻¹)), ← map_mul, neg_mul,
      inv_mul_cancel₀ hq]
    simp only [map_neg, map_one, map_sub]
    noncomm_ring
  · intro a b
    simp only [P, N]
    rw [← mul_assoc, ← mul_assoc, ← map_mul, ← map_mul, mul_add, mul_sub, ← map_mul, ← map_mul]
    have e1 : (a + b * q) * (q + q⁻¹)⁻¹ - (a - b * q⁻¹) * (q + q⁻¹)⁻¹ = b := by
      rw [← sub_mul, show (a + b * q) - (a - b * q⁻¹) = b * (q + q⁻¹) by ring, mul_assoc,
        mul_inv_cancel₀ h2, mul_one]
    have e2 : (a + b * q) * (q + q⁻¹)⁻¹ * q⁻¹ + (a - b * q⁻¹) * (q + q⁻¹)⁻¹ * q = a := by
      rw [show (a + b * q) * (q + q⁻¹)⁻¹ * q⁻¹ + (a - b * q⁻¹) * (q + q⁻¹)⁻¹ * q =
        a * ((q + q⁻¹) * (q + q⁻¹)⁻¹) by ring, mul_inv_cancel₀ h2, mul_one]
    have key : algebraMap R A ((a + b * q) * (q + q⁻¹)⁻¹) * σ +
          algebraMap R A ((a + b * q) * (q + q⁻¹)⁻¹ * q⁻¹) +
        (algebraMap R A ((a - b * q⁻¹) * (q + q⁻¹)⁻¹ * q) -
          algebraMap R A ((a - b * q⁻¹) * (q + q⁻¹)⁻¹) * σ) =
        algebraMap R A ((a + b * q) * (q + q⁻¹)⁻¹ - (a - b * q⁻¹) * (q + q⁻¹)⁻¹) * σ +
          algebraMap R A ((a + b * q) * (q + q⁻¹)⁻¹ * q⁻¹ + (a - b * q⁻¹) * (q + q⁻¹)⁻¹ * q) := by
      rw [map_sub (algebraMap R A) ((a + b * q) * (q + q⁻¹)⁻¹),
        map_add (algebraMap R A) ((a + b * q) * (q + q⁻¹)⁻¹ * q⁻¹),
        sub_mul (algebraMap R A ((a + b * q) * (q + q⁻¹)⁻¹))]; abel
    rw [key, e1, e2, add_comm]

end Spectral

/-- `h Σ q^{−(2m+1)} = h q⁻¹/(1 − q⁻²) = 1`. -/
theorem h_normalisation {R : Type*} [Field R] (q : R) (hq : q ≠ 0) (h1 : 1 - q⁻¹ ^ 2 ≠ 0) :
    (q - q⁻¹) * q⁻¹ / (1 - q⁻¹ ^ 2) = 1 := by
  rw [div_eq_one_iff_eq h1]; field_simp

/-- For an idempotent `e`, `∏ (1 + tₘ e) = 1 + (∏ (1 + tₘ) − 1) e`. -/
theorem prod_one_add_smul_idem {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (e : A) (he : e * e = e) (l : List R) :
    (l.map fun t => 1 + algebraMap R A t * e).prod =
      1 + algebraMap R A ((l.map fun t => 1 + t).prod - 1) * e := by
  induction l with
  | nil => simp
  | cons t l ih =>
    simp only [List.map_cons, List.prod_cons, ih]
    have hc : e * algebraMap R A ((l.map fun t => 1 + t).prod - 1) =
        algebraMap R A ((l.map fun t => 1 + t).prod - 1) * e := (Algebra.commutes _ _).symm
    rw [mul_add, mul_one, add_mul, one_mul, mul_assoc, ← mul_assoc e, hc, mul_assoc, he,
      ← mul_assoc, ← map_mul]
    rw [show (1 : A) + algebraMap R A t * e + (algebraMap R A ((l.map fun t => 1 + t).prod - 1) * e
        + algebraMap R A (t * ((l.map fun t => 1 + t).prod - 1)) * e) =
        1 + (algebraMap R A t + algebraMap R A ((l.map fun t => 1 + t).prod - 1) +
          algebraMap R A (t * ((l.map fun t => 1 + t).prod - 1))) * e by noncomm_ring]
    congr 2
    rw [← map_add, ← map_add]; congr 1; ring

/-- Consequence: a linear functional of `∏ (1 + tₘ e)` is affine in its value on `e`. -/
theorem functional_affine {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (φ : A →ₗ[R] R) (e : A) (he : e * e = e) (l : List R) :
    φ ((l.map fun t => 1 + algebraMap R A t * e).prod) =
      φ 1 + ((l.map fun t => 1 + t).prod - 1) * φ e := by
  rw [prod_one_add_smul_idem e he l, map_add, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
    one_mul, map_smul, smul_eq_mul]

end QOU.SchurWeyl.MTowerF3d
