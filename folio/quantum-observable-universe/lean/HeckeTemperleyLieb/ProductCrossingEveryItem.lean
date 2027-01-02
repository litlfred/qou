import HeckeTemperleyLieb.ProductCrossingCubic

/-!
# The product of two commuting Hecke crossings, every item

The product satisfies a cubic relation, and in the diagonal model no monic quadratic relation; the
Hecke relation is the monic quadratic `x² + (q⁻¹ − q) x − 1`. Over a commutative ring.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.ProductCrossing

/-- **Every item of the page.** (1) If `a` and `b` satisfy the Hecke relation, `a b` satisfies
`(x − q²)(x + 1)(x − q⁻²) = 0`. (2) `modelA = (q, q, −q⁻¹)` and `modelB = (q, −q⁻¹, −q⁻¹)` satisfy the
Hecke relation; if the ring is nonzero and `q² + 1`, `q² − q⁻²`, `1 + q⁻²` are units, their product
satisfies no monic quadratic relation, in particular not the Hecke relation, which is the monic
quadratic with `c = q⁻¹ − q` and `d = −1`. The three unit conditions hold together exactly when
`q⁴ − 1` is a unit. -/
theorem product_crossing_every_item {R : Type*} [CommRing R] (q : Rˣ) :
    (∀ a b : R, (a - q) * (a + ((q⁻¹ : Rˣ) : R)) = 0 → (b - q) * (b + ((q⁻¹ : Rˣ) : R)) = 0 →
      (a * b - (q : R) ^ 2) * (a * b + 1) * (a * b - ((q⁻¹ : Rˣ) : R) ^ 2) = 0) ∧
    (modelA (q : R) ((q⁻¹ : Rˣ) : R) = ![(q : R), q, -((q⁻¹ : Rˣ) : R)] ∧
      modelB (q : R) ((q⁻¹ : Rˣ) : R) = ![(q : R), -((q⁻¹ : Rˣ) : R), -((q⁻¹ : Rˣ) : R)] ∧
      (∀ i, (modelA (q : R) ((q⁻¹ : Rˣ) : R) i - q) *
        (modelA (q : R) ((q⁻¹ : Rˣ) : R) i + ((q⁻¹ : Rˣ) : R)) = 0) ∧
      ∀ i, (modelB (q : R) ((q⁻¹ : Rˣ) : R) i - q) *
        (modelB (q : R) ((q⁻¹ : Rˣ) : R) i + ((q⁻¹ : Rˣ) : R)) = 0) ∧
    (Nontrivial R → IsUnit ((q : R) ^ 2 + 1) → IsUnit ((q : R) ^ 2 - ((q⁻¹ : Rˣ) : R) ^ 2) →
      IsUnit (1 + ((q⁻¹ : Rˣ) : R) ^ 2) →
      (∀ c d : R, ¬ ∀ i, let x := modelA (q : R) ((q⁻¹ : Rˣ) : R) * modelB (q : R) ((q⁻¹ : Rˣ) : R)
        x i ^ 2 + c * x i + d = 0) ∧
      ¬ ∀ i, let x := modelA (q : R) ((q⁻¹ : Rˣ) : R) * modelB (q : R) ((q⁻¹ : Rˣ) : R)
        (x i - q) * (x i + ((q⁻¹ : Rˣ) : R)) = 0) ∧
    (∀ x : R, (x - q) * (x + ((q⁻¹ : Rˣ) : R)) = x ^ 2 + (((q⁻¹ : Rˣ) : R) - q) * x + (-1)) ∧
    (IsUnit ((q : R) ^ 2 + 1) ∧ IsUnit ((q : R) ^ 2 - ((q⁻¹ : Rˣ) : R) ^ 2) ∧
      IsUnit (1 + ((q⁻¹ : Rˣ) : R) ^ 2) ↔ IsUnit ((q : R) ^ 4 - 1)) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hx : ∀ x : R, (x - q) * (x + ((q⁻¹ : Rˣ) : R)) =
      x ^ 2 + (((q⁻¹ : Rˣ) : R) - q) * x + (-1) := fun x => by linear_combination -hq
  have hA : modelA (q : R) ((q⁻¹ : Rˣ) : R) = ![(q : R), q, -((q⁻¹ : Rˣ) : R)] := rfl
  have hB : modelB (q : R) ((q⁻¹ : Rˣ) : R) =
      ![(q : R), -((q⁻¹ : Rˣ) : R), -((q⁻¹ : Rˣ) : R)] := rfl
  have hu : IsUnit (((q⁻¹ : Rˣ) : R) ^ 2) := (Units.isUnit _).pow 2
  have hn : Nontrivial R → IsUnit ((q : R) ^ 2 + 1) →
      IsUnit ((q : R) ^ 2 - ((q⁻¹ : Rˣ) : R) ^ 2) → IsUnit (1 + ((q⁻¹ : Rˣ) : R) ^ 2) →
      ∀ c d : R, ¬ ∀ i, let x := modelA (q : R) ((q⁻¹ : Rˣ) : R) * modelB (q : R) ((q⁻¹ : Rˣ) : R)
        x i ^ 2 + c * x i + d = 0 := by
    intro _ g1 g2 g3 c d h
    exact product_not_monic_quadratic (q : R) _ c d hq g1 g2 g3 (funext fun i => h i)
  refine ⟨fun a b ha hb => prod_crossing_cubic _ _ a b hq ha hb, ⟨hA, hB, fun i => ?_, fun i => ?_⟩,
    fun h0 g1 g2 g3 => ⟨hn h0 g1 g2 g3, fun h => hn h0 g1 g2 g3 (((q⁻¹ : Rˣ) : R) - q) (-1) fun i => ?_⟩, hx, ?_⟩
  · rw [hA]; fin_cases i <;> simp
  · rw [hB]; fin_cases i <;> simp
  · exact (hx _).symm.trans (h i)
  · have e1 : (q : R) ^ 4 - 1 = ((q : R) ^ 2 + 1) * ((q : R) ^ 2 - 1) := by ring
    have e2 : (q : R) ^ 2 - ((q⁻¹ : Rˣ) : R) ^ 2 = ((q⁻¹ : Rˣ) : R) ^ 2 * ((q : R) ^ 4 - 1) := by
      linear_combination (-(q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) - (q : R) ^ 2) * hq
    have e3 : 1 + ((q⁻¹ : Rˣ) : R) ^ 2 = ((q⁻¹ : Rˣ) : R) ^ 2 * ((q : R) ^ 2 + 1) := by
      linear_combination (-(q : R) * ((q⁻¹ : Rˣ) : R) - 1) * hq
    rw [e2, e3, IsUnit.mul_iff, IsUnit.mul_iff]
    refine ⟨fun h => h.2.1.2, fun h => ?_⟩
    have h1 : IsUnit ((q : R) ^ 2 + 1) := by rw [e1] at h; exact (IsUnit.mul_iff.1 h).1
    exact ⟨h1, ⟨hu, h⟩, hu, h1⟩

end QOU.HeckeTemperleyLieb.ProductCrossing
