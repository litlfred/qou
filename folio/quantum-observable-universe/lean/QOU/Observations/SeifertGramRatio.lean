import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The Seifert ratio of `T(2,9)` and `T(3,5)` as a ratio of Gram determinants

For a Seifert pairing `V` with transpose `V*` put `G(s) = s V - s⁻¹ V*`. At `s = 1` this is the
intersection form of the surface. On rank `r` and with `q = s²`,
`s^r det G(s) = det (q V - V*)`, the Alexander determinant (`pow_mul_det_gram`).

Two properties of the determinant on rank `r` are used: it is multiplicative, and it is `s^r` on the
scalar `s`. So the pairings are elements of an `R`-algebra `E` (the endomorphisms of the first
homology), and `det : E →* R` is any multiplicative map with `det s = s^r`.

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

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The symmetric form of the Seifert pairing: `s V - s⁻¹ V*`, for `V` and its transpose `V*`
written as endomorphisms of the first homology. At `s = 1` it is the intersection form. -/
def gram (s : Rˣ) (V V' : E) : E := (s : R) • V - ((s⁻¹ : Rˣ) : R) • V'

/-- On first homology of rank `r` the form `s V - s⁻¹ V*` has determinant `s^(-r)` times the
Alexander determinant `det (q V - V*)`, with `q = s²`. -/
theorem pow_mul_det_gram {r : ℕ} (det : E →* R) (hdet : ∀ s : R, det (algebraMap R E s) = s ^ r)
    (s : Rˣ) (V V' : E) : (s : R) ^ r * det (gram s V V') = det ((s : R) ^ 2 • V - V') := by
  rw [← hdet, ← map_mul, ← Algebra.smul_def]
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
theorem seifert_gram_ratio {E₁ E₂ : Type*} [Ring E₁] [Algebra R E₁] [Ring E₂]
    [Algebra R E₂] (det₁ : E₁ →* R) (det₂ : E₂ →* R)
    (h₁ : ∀ s : R, det₁ (algebraMap R E₁ s) = s ^ 8)
    (h₂ : ∀ s : R, det₂ (algebraMap R E₂ s) = s ^ 8) (s : Rˣ)
    {V₁ V₁' : E₁} {V₂ V₂' : E₂}
    (a₁ : det₁ ((s : R) ^ 2 • V₁ - V₁') = alex29 ((s : R) ^ 2))
    (a₂ : det₂ ((s : R) ^ 2 • V₂ - V₂') = alex35 ((s : R) ^ 2)) :
    ((s : R) ^ 2) ^ 8 * (det₁ (gram s V₁ V₁') * det₂ (gram s V₂ V₂')) =
      alex29 ((s : R) ^ 2) * alex35 ((s : R) ^ 2) := by
  have b₁ := pow_mul_det_gram det₁ h₁ s V₁ V₁'
  have b₂ := pow_mul_det_gram det₂ h₂ s V₂ V₂'
  rw [a₁] at b₁
  rw [a₂] at b₂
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
theorem seifert_gram_jacobian {E₁ E₂ : Type*} [Ring E₁] [Algebra R E₁] [Ring E₂]
    [Algebra R E₂] (det₁ : E₁ →* R) (det₂ : E₂ →* R)
    (h₁ : ∀ s : R, det₁ (algebraMap R E₁ s) = s ^ 8)
    (h₂ : ∀ s : R, det₂ (algebraMap R E₂ s) = s ^ 8)
    {V₁ V₁' : E₁} {V₂ V₂' : E₂}
    (a₁ : ∀ s : Rˣ, det₁ ((s : R) ^ 2 • V₁ - V₁') = alex29 ((s : R) ^ 2))
    (a₂ : ∀ s : Rˣ, det₂ ((s : R) ^ 2 • V₂ - V₂') = alex35 ((s : R) ^ 2)) :
    (∀ s : Rˣ, ((s : R) ^ 2) ^ 8 * (det₁ (gram s V₁ V₁') * det₂ (gram s V₂ V₂')) =
      alex29 ((s : R) ^ 2) * alex35 ((s : R) ^ 2)) ∧
    det₁ (gram (1 : Rˣ) V₁ V₁') * det₂ (gram (1 : Rˣ) V₂ V₂') = 1 ∧
    ∀ (q : Rˣ) (k : ℕ) (x y : R), x * (alex29 (q : R) * alex35 (q : R)) = (q : R) ^ k →
      y * (alex29 ((q⁻¹ : Rˣ) : R) * alex35 ((q⁻¹ : Rˣ) : R)) = ((q⁻¹ : Rˣ) : R) ^ k →
      IsUnit (alex29 (q : R) * alex35 (q : R)) →
      (x = y ↔ (q : R) ^ (2 * k) = (q : R) ^ 16) := by
  refine ⟨fun s => seifert_gram_ratio det₁ det₂ h₁ h₂ s (a₁ s) (a₂ s), ?_,
    fun q k x y hx hy hu => prefactor_iff q k hx hy hu⟩
  have h := seifert_gram_ratio det₁ det₂ h₁ h₂ 1 (a₁ 1) (a₂ 1)
  simpa [alex29_one, alex35_one] using h

end Ratio

end QOU.Observations.SeifertGramRatio
