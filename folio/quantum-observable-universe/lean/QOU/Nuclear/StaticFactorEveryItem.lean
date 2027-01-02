import QOU.Nuclear.NeutronStaticReading

/-!
# A factor that keeps a sign change is itself unchanged: every item in one theorem

`static_factor_every_item` states together the three parts of the page: the factor of an odd split
is even; the squares of `1 ± o`, `o = (q - q⁻¹)/(q + q⁻¹)`; and `(q + q⁻¹)² ≥ 4` in an ordered ring.
-/

namespace QOU.Nuclear.NeutronStaticReading

/-- **The factor of an odd split is even.** -/
theorem static_factor_every_item :
    (∀ {R : Type*} [CommRing R] [NoZeroDivisors R] (e eb G Gb : R), e ≠ 0 → eb = -e →
      Gb * eb = -(G * e) → Gb = G) ∧
    (∀ {R : Type*} [CommRing R] (q qi t : R), q * qi = 1 → (q + qi) * t = 1 →
      (1 + (q - qi) * t) ^ 2 * (q + qi) ^ 2 = 4 * q ^ 2 ∧
      (1 - (q - qi) * t) ^ 2 * (q + qi) ^ 2 = 4 * qi ^ 2) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q qi : R), q * qi = 1 →
      4 ≤ (q + qi) ^ 2) := by
  refine ⟨static_factor_bar_invariant, fun q qi t _ ht => ?_, inv_part_ge_one⟩
  have ho : (q - qi) * t * (q + qi) = q - qi := by linear_combination (q - qi) * ht
  exact ⟨factor_split q qi _ ho, factor_bar q qi _ ho⟩

end QOU.Nuclear.NeutronStaticReading
