import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# Stage `T2`: reading `q` off a braiding with a quadratic relation

Serves `prop:braiding-eigenvalue-extraction`. Everything is ring-level: `R` is a commutative
ring and `E` an `R`-algebra, read as `E = End_C(X ⊗ X)` for an object `X` of an `R`-linear
braided category, with `β = c_{X,X} ∈ E` the braiding. No field, module, basis or matrix is
used, so the file sits at Stage `T2` of the pre-transcription spine.

Hypotheses: `β² = a β + 1` (the Hecke normalisation of the quadratic relation) and
`q² = a q + 1` (`q` is a root of the scalar polynomial `X² − aX − 1`).

* `q_mul_sub` — `q (q − a) = 1`: `q` is a unit with inverse `q − a`;
* `relation_q` — `β² = (q − q⁻¹) β + 1` with `q⁻¹ = q − a`;
* `hecke_relation` — `(β − q)(β + q⁻¹) = 0`;
* `sub_mul_factor` — `(λ − β)(β + λ − a) = λ² − aλ − 1`, a scalar, in both orders;
* `isUnit_sub_of_isUnit` — `β − λ` is invertible when `λ² − aλ − 1` is a unit in `R`;
* `not_isUnit_sub_q`, `not_isUnit_add_qinv` — `β − q` (resp. `β + q⁻¹`) is not invertible
  unless `β = −q⁻¹` (resp. `β = q`);
* `root_cases` — over a domain, every root `λ` of `X² − aX − 1` is `q` or `−q⁻¹`.

The paper's field statement (spectrum exactly `{q, −q⁻¹}` for non-scalar `β`) is these items plus
"a non-unit of a field is zero", which is the only step outside this file.
-/

namespace QOU.PreTranscription.T2BraidingEigenvalue

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

local notation "↑ₐ" => algebraMap R E

section
variable (β : E) (a q : R)

/-- `q` is a unit: `q (q − a) = 1`. -/
theorem q_mul_sub (hq : q ^ 2 = a * q + 1) : q * (q - a) = 1 := by
  linear_combination hq

/-- The relation in terms of `q` and `q⁻¹ = q − a`: `a = q − q⁻¹`. -/
theorem relation_q (hβ : β ^ 2 = ↑ₐ a * β + 1) (hq : q ^ 2 = a * q + 1) :
    β ^ 2 = ↑ₐ (q - (q - a)) * β + 1 ∧ q * (q - a) = 1 := by
  refine ⟨?_, q_mul_sub a q hq⟩
  rw [hβ, sub_sub_cancel]

/-- **Hecke relation**: `(β − q)(β + q⁻¹) = 0`, with `q⁻¹ = q − a`. -/
theorem hecke_relation (hβ : β ^ 2 = ↑ₐ a * β + 1) (hq : q ^ 2 = a * q + 1) :
    (β - ↑ₐ q) * (β + ↑ₐ (q - a)) = 0 := by
  have h1 : q * (q - a) = 1 := q_mul_sub a q hq
  have hc : ↑ₐ q * β = β * ↑ₐ q := Algebra.commutes q β
  have e : (β - ↑ₐ q) * (β + ↑ₐ (q - a)) = β ^ 2 - ↑ₐ a * β - ↑ₐ (q * (q - a)) := by
    simp only [map_sub, map_mul, sq]
    have hc' : ↑ₐ a * β = β * ↑ₐ a := Algebra.commutes a β
    noncomm_ring
    rw [hc, hc']; abel
  rw [e, hβ, h1, map_one]; abel

/-- **The scalar factorisation**: `(λ − β)(β + λ − a) = λ² − aλ − 1`. -/
theorem sub_mul_factor (hβ : β ^ 2 = ↑ₐ a * β + 1) (l : R) :
    (↑ₐ l - β) * (β + ↑ₐ (l - a)) = ↑ₐ (l ^ 2 - a * l - 1) := by
  have hl : ↑ₐ l * β = β * ↑ₐ l := Algebra.commutes l β
  have ha : ↑ₐ a * β = β * ↑ₐ a := Algebra.commutes a β
  have hla : ↑ₐ l * ↑ₐ a = ↑ₐ a * ↑ₐ l := by rw [← map_mul, ← map_mul, mul_comm]
  have e : (↑ₐ l - β) * (β + ↑ₐ (l - a)) = ↑ₐ (l ^ 2 - a * l) - (β ^ 2 - ↑ₐ a * β) := by
    simp only [map_sub, map_mul, sq]
    noncomm_ring
    rw [hla, hl, ha]; abel
  rw [e, hβ]; simp only [map_sub, map_one]; abel

/-- The same factorisation in the other order: the two factors commute. -/
theorem factor_mul_sub (hβ : β ^ 2 = ↑ₐ a * β + 1) (l : R) :
    (β + ↑ₐ (l - a)) * (↑ₐ l - β) = ↑ₐ (l ^ 2 - a * l - 1) := by
  have hl : ↑ₐ l * β = β * ↑ₐ l := Algebra.commutes l β
  have hla : ↑ₐ (l - a) * β = β * ↑ₐ (l - a) := Algebra.commutes (l - a) β
  have e : (β + ↑ₐ (l - a)) * (↑ₐ l - β) = (↑ₐ l - β) * (β + ↑ₐ (l - a)) := by
    simp only [mul_sub, sub_mul, mul_add, add_mul]
    rw [← map_mul, ← map_mul, mul_comm (l - a) l, hl, hla]
    abel
  rw [e, sub_mul_factor β a hβ l]

/-- **No eigenvalue off the roots**: if `λ² − aλ − 1` is a unit of `R`, then `β − λ` is a
unit of `E`. Contrapositive: an eigenvalue (`β − λ` not invertible) makes `λ² − aλ − 1` a
non-unit. -/
theorem isUnit_sub_of_isUnit (hβ : β ^ 2 = ↑ₐ a * β + 1) (l : R)
    (hu : IsUnit (l ^ 2 - a * l - 1)) : IsUnit (β - ↑ₐ l) := by
  obtain ⟨u, hu⟩ := hu
  have hU : IsUnit (↑ₐ (l ^ 2 - a * l - 1)) := hu ▸ (u.map (algebraMap R E).toMonoidHom).isUnit
  -- `λ − β` has a right inverse and a left inverse, both built from `β + λ − a`.
  have hr := sub_mul_factor β a hβ l
  have hl := factor_mul_sub β a hβ l
  obtain ⟨v, hv⟩ := hU
  have h1 : (↑ₐ l - β) * ((β + ↑ₐ (l - a)) * ↑v⁻¹) = 1 := by
    rw [← mul_assoc, hr, ← hv, Units.mul_inv]
  have h2 : (↑v⁻¹ * (β + ↑ₐ (l - a))) * (↑ₐ l - β) = 1 := by
    rw [mul_assoc, hl, ← hv, Units.inv_mul]
  have hunit : IsUnit (↑ₐ l - β) :=
    ⟨⟨_, _, h1, by
      have : ↑v⁻¹ * (β + ↑ₐ (l - a)) = (β + ↑ₐ (l - a)) * ↑v⁻¹ :=
        left_inv_eq_right_inv h2 h1
      rw [← this, h2]⟩, rfl⟩
  have : β - ↑ₐ l = -(↑ₐ l - β) := by abel
  rw [this]; exact hunit.neg

/-- `β − q` is not invertible unless `β = −q⁻¹`. -/
theorem not_isUnit_sub_q (hβ : β ^ 2 = ↑ₐ a * β + 1) (hq : q ^ 2 = a * q + 1)
    (hne : β + ↑ₐ (q - a) ≠ 0) : ¬ IsUnit (β - ↑ₐ q) := by
  rintro ⟨u, hu⟩
  apply hne
  have h := hecke_relation β a q hβ hq
  rw [← hu] at h
  calc β + ↑ₐ (q - a) = ↑u⁻¹ * (↑u * (β + ↑ₐ (q - a))) := by
        rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = 0 := by rw [h, mul_zero]

/-- `β + q⁻¹` is not invertible unless `β = q`. -/
theorem not_isUnit_add_qinv (hβ : β ^ 2 = ↑ₐ a * β + 1) (hq : q ^ 2 = a * q + 1)
    (hne : β - ↑ₐ q ≠ 0) : ¬ IsUnit (β + ↑ₐ (q - a)) := by
  rintro ⟨u, hu⟩
  apply hne
  have h := hecke_relation β a q hβ hq
  rw [← hu] at h
  calc β - ↑ₐ q = (β - ↑ₐ q) * ↑u * ↑u⁻¹ := by
        rw [mul_assoc, Units.mul_inv, mul_one]
    _ = 0 := by rw [h, zero_mul]

end

/-- **The two roots**: `X² − aX − 1 = (X − q)(X + q⁻¹)`, so over a domain every root is `q` or
`−q⁻¹ = a − q`. -/
theorem root_cases [IsDomain R] (a q l : R) (hq : q ^ 2 = a * q + 1)
    (hl : l ^ 2 = a * l + 1) : l = q ∨ l = a - q := by
  have h : (l - q) * (l - (a - q)) = 0 := by linear_combination hl - hq
  rcases mul_eq_zero.mp h with h | h
  · exact Or.inl (sub_eq_zero.mp h)
  · exact Or.inr (sub_eq_zero.mp h)

/-- **Bundled**: `prop:braiding-eigenvalue-extraction` at ring level. -/
theorem braiding_eigenvalue_extraction (β : E) (a q : R)
    (hβ : β ^ 2 = ↑ₐ a * β + 1) (hq : q ^ 2 = a * q + 1) :
    q * (q - a) = 1 ∧
      β ^ 2 = ↑ₐ (q - (q - a)) * β + 1 ∧
      (β - ↑ₐ q) * (β + ↑ₐ (q - a)) = 0 ∧
      (∀ l : R, IsUnit (l ^ 2 - a * l - 1) → IsUnit (β - ↑ₐ l)) ∧
      (β + ↑ₐ (q - a) ≠ 0 → ¬ IsUnit (β - ↑ₐ q)) ∧
      (β - ↑ₐ q ≠ 0 → ¬ IsUnit (β + ↑ₐ (q - a))) :=
  ⟨q_mul_sub a q hq, (relation_q β a q hβ hq).1, hecke_relation β a q hβ hq,
    isUnit_sub_of_isUnit β a hβ, not_isUnit_sub_q β a q hβ hq,
    not_isUnit_add_qinv β a q hβ hq⟩

end QOU.PreTranscription.T2BraidingEigenvalue
