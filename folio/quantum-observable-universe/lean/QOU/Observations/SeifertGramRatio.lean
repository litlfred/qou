import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The Seifert ratio of `T(2,9)` and `T(3,5)` as a ratio of Gram determinants

For a Seifert pairing `V` with transpose `V*` put `G(s) = s V - s⁻¹ V*`. At `s = 1` this is the
intersection form of the surface. On rank `r` and with `q = s²`,
`s^r det G(s) = det (q V - V*)`, the Alexander determinant (`pow_mul_det_gram`).

* `seifert_gram_ratio`: two pairings of rank `8` with determinants `Δ_{T(2,9)}` and `Δ_{T(3,5)}` have
  `q⁸ det G₁(s) det G₂(s) = Δ_{T(2,9)}(q) Δ_{T(3,5)}(q)`.
* `prefactor_iff`: `q^k / (Δ_{T(2,9)} Δ_{T(3,5)})` is unchanged by `q ↦ q⁻¹` exactly when
  `q^(2k) = q^16`; for `q` not a root of unity only `k = 8` has this property.

That the two knots have Seifert pairings with these determinants is classical and is a hypothesis
here. Everything is over a commutative ring.

LaTeX label: `prop:seifert-gram-jacobian`
-/

set_option autoImplicit false

namespace QOU.Observations.SeifertGramRatio

section Form

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The symmetric form of the Seifert pairing: `s V - s⁻¹ V*`, for `V` and its transpose `V*`
written as endomorphisms of the first homology. At `s = 1` it is the intersection form. -/
def gram (s : Rˣ) (V V' : M →ₗ[R] M) : M →ₗ[R] M := (s : R) • V - ((s⁻¹ : Rˣ) : R) • V'

/-- On first homology of rank `r` the form `s V - s⁻¹ V*` has determinant `s^(-r)` times the
Alexander determinant `det (q V - V*)`, with `q = s²`. -/
theorem pow_mul_det_gram [Module.Free R M] (s : Rˣ) (V V' : M →ₗ[R] M) :
    (s : R) ^ Module.finrank R M * LinearMap.det (gram s V V') =
      LinearMap.det ((s : R) ^ 2 • V - V') := by
  rw [← LinearMap.det_smul]
  congr 1
  rw [gram, smul_sub, smul_smul, smul_smul, Units.mul_inv, one_smul, sq]

end Form

section Ratio

variable {R : Type*} [CommRing R]

/-- Alexander polynomial of `T(2,9)`. -/
def alex29 (q : R) : R := 1 - q + q ^ 2 - q ^ 3 + q ^ 4 - q ^ 5 + q ^ 6 - q ^ 7 + q ^ 8

/-- Alexander polynomial of `T(3,5)`. -/
def alex35 (q : R) : R := 1 - q + q ^ 3 - q ^ 4 + q ^ 5 - q ^ 7 + q ^ 8

theorem alex29_torus (q : R) : alex29 q * ((q ^ 2 - 1) * (q ^ 9 - 1)) =
    (q ^ 18 - 1) * (q - 1) := by unfold alex29; ring

theorem alex35_torus (q : R) : alex35 q * ((q ^ 3 - 1) * (q ^ 5 - 1)) =
    (q ^ 15 - 1) * (q - 1) := by unfold alex35; ring

theorem alex29_one : alex29 (1 : R) = 1 := by unfold alex29; ring
theorem alex35_one : alex35 (1 : R) = 1 := by unfold alex35; ring

theorem alex29_inv (q : Rˣ) : (q : R) ^ 8 * alex29 ((q⁻¹ : Rˣ) : R) = alex29 (q : R) := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have p : ∀ k j : ℕ, (q : R) ^ (j + k) * ((q⁻¹ : Rˣ) : R) ^ k = (q : R) ^ j := fun k j => by
    rw [pow_add, mul_assoc, ← mul_pow, h, one_pow, mul_one]
  unfold alex29
  linear_combination -p 1 7 + p 2 6 - p 3 5 + p 4 4 - p 5 3 + p 6 2 - p 7 1 + p 8 0

theorem alex35_inv (q : Rˣ) : (q : R) ^ 8 * alex35 ((q⁻¹ : Rˣ) : R) = alex35 (q : R) := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have p : ∀ k j : ℕ, (q : R) ^ (j + k) * ((q⁻¹ : Rˣ) : R) ^ k = (q : R) ^ j := fun k j => by
    rw [pow_add, mul_assoc, ← mul_pow, h, one_pow, mul_one]
  unfold alex35
  linear_combination -p 1 7 + p 3 5 - p 4 4 + p 5 3 - p 7 1 + p 8 0

/-- **The Seifert ratio is a ratio of Gram determinants.** Let `V₁`, `V₂` be Seifert pairings of
rank `8` with Alexander determinants `Δ_{T(2,9)}(q)` and `Δ_{T(3,5)}(q)`, `q = s²`. Then
`q⁸ · det G₁(s) · det G₂(s) = Δ_{T(2,9)}(q) Δ_{T(3,5)}(q)`, where `G(s) = s V - s⁻¹ V*`. -/
theorem seifert_gram_ratio {M₁ M₂ : Type*} [AddCommGroup M₁] [Module R M₁] [AddCommGroup M₂]
    [Module R M₂] [Module.Free R M₁] [Module.Free R M₂] (h₁ : Module.finrank R M₁ = 8) (h₂ : Module.finrank R M₂ = 8) (s : Rˣ)
    {V₁ V₁' : M₁ →ₗ[R] M₁} {V₂ V₂' : M₂ →ₗ[R] M₂}
    (a₁ : LinearMap.det ((s : R) ^ 2 • V₁ - V₁') = alex29 ((s : R) ^ 2))
    (a₂ : LinearMap.det ((s : R) ^ 2 • V₂ - V₂') = alex35 ((s : R) ^ 2)) :
    ((s : R) ^ 2) ^ 8 * (LinearMap.det (gram s V₁ V₁') * LinearMap.det (gram s V₂ V₂')) =
      alex29 ((s : R) ^ 2) * alex35 ((s : R) ^ 2) := by
  have b₁ := pow_mul_det_gram s V₁ V₁'
  have b₂ := pow_mul_det_gram s V₂ V₂'
  rw [h₁, a₁] at b₁
  rw [h₂, a₂] at b₂
  rw [← b₁, ← b₂]; ring

/-- **The power `q⁸` is forced.** Where the two Alexander values are units, the ratio
`q^k / (Δ_{T(2,9)} Δ_{T(3,5)})` is unchanged by `q ↦ q⁻¹` exactly when `q^(2k) = q^16`. -/
theorem prefactor_iff (q : Rˣ) (k : ℕ) {x y : R}
    (hx : x * (alex29 (q : R) * alex35 (q : R)) = (q : R) ^ k)
    (hy : y * (alex29 ((q⁻¹ : Rˣ) : R) * alex35 ((q⁻¹ : Rˣ) : R)) = ((q⁻¹ : Rˣ) : R) ^ k)
    (hu : IsUnit (alex29 (q : R) * alex35 (q : R))) :
    x = y ↔ (q : R) ^ (2 * k) = (q : R) ^ 16 := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hk : (q : R) ^ k * ((q⁻¹ : Rˣ) : R) ^ k = 1 := by rw [← mul_pow, h, one_pow]
  have hqk : IsUnit ((q : R) ^ k) := q.isUnit.pow k
  have e : (q : R) ^ k * (y * (alex29 (q : R) * alex35 (q : R))) = (q : R) ^ 16 := by
    rw [← alex29_inv q, ← alex35_inv q]
    linear_combination (q : R) ^ k * (q : R) ^ 16 * hy + (q : R) ^ 16 * hk
  rw [← hu.mul_left_inj, hx, ← hqk.mul_right_inj, e, ← pow_add, two_mul]

/-- **The ratio, its value at `s = 1`, and the power of `q`.** The statement of
`prop:seifert-gram-jacobian`. -/
theorem seifert_gram_jacobian {M₁ M₂ : Type*} [AddCommGroup M₁] [Module R M₁] [AddCommGroup M₂]
    [Module R M₂] [Module.Free R M₁] [Module.Free R M₂] (h₁ : Module.finrank R M₁ = 8)
    (h₂ : Module.finrank R M₂ = 8) {V₁ V₁' : M₁ →ₗ[R] M₁} {V₂ V₂' : M₂ →ₗ[R] M₂}
    (a₁ : ∀ s : Rˣ, LinearMap.det ((s : R) ^ 2 • V₁ - V₁') = alex29 ((s : R) ^ 2))
    (a₂ : ∀ s : Rˣ, LinearMap.det ((s : R) ^ 2 • V₂ - V₂') = alex35 ((s : R) ^ 2)) :
    (∀ s : Rˣ, ((s : R) ^ 2) ^ 8 *
        (LinearMap.det (gram s V₁ V₁') * LinearMap.det (gram s V₂ V₂')) =
      alex29 ((s : R) ^ 2) * alex35 ((s : R) ^ 2)) ∧
    LinearMap.det (gram 1 V₁ V₁') * LinearMap.det (gram 1 V₂ V₂') = 1 ∧
    ∀ (q : Rˣ) (k : ℕ) (x y : R), x * (alex29 (q : R) * alex35 (q : R)) = (q : R) ^ k →
      y * (alex29 ((q⁻¹ : Rˣ) : R) * alex35 ((q⁻¹ : Rˣ) : R)) = ((q⁻¹ : Rˣ) : R) ^ k →
      IsUnit (alex29 (q : R) * alex35 (q : R)) →
      (x = y ↔ (q : R) ^ (2 * k) = (q : R) ^ 16) := by
  refine ⟨fun s => seifert_gram_ratio h₁ h₂ s (a₁ s) (a₂ s), ?_,
    fun q k x y hx hy hu => prefactor_iff q k hx hy hu⟩
  have h := seifert_gram_ratio h₁ h₂ 1 (a₁ 1) (a₂ 1)
  simpa [alex29_one, alex35_one] using h

end Ratio

end QOU.Observations.SeifertGramRatio
