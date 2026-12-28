import QOU.Nuclear.AlphaQuartetPauliWignerSaturation

/-! # The isobaric line with an isospin factor: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear

/-- The binding energy along the isobar of mass number `A`, where `u` is the inverse of `A`:
`s (4 Z N / A²) - a (N - Z)² / A - c Z (Z - 1)` with `N = A - Z`. -/
def isobarBinding {R : Type*} [CommRing R] (s a c A u Z : R) : R :=
  s * (4 * Z * (A - Z) * u ^ 2) - a * ((A - Z - Z) ^ 2 * u) - c * (Z * (Z - 1))

/-- **The isobaric line with an isospin factor, every item.** Over an ordered commutative ring let
`A > 0` have the inverse `u`, and let `s ≥ 0`, `a > 0`, `c ≥ 0`. (a) The second difference of the
binding energy in `Z` is `-(8 s / A² + 8 a / A + 2 c)`, and it is negative. (b) The step from `Z`
to `Z + 1` with the mass difference `Δ` releases energy exactly when
`2 c A² Z < A² Δ + 4 (s + a A)(A - 2 Z - 1)`. -/
theorem isobaric_line_every_item {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s a c A u : R} (hA : 0 < A) (hu : A * u = 1) (hs : 0 ≤ s) (ha : 0 < a) (hc : 0 ≤ c)
    (Δ Z : R) :
    (isobarBinding s a c A u (Z + 1) - 2 * isobarBinding s a c A u Z
          + isobarBinding s a c A u (Z - 1) = -(8 * s * u ^ 2 + 8 * a * u + 2 * c) ∧
      -(8 * s * u ^ 2 + 8 * a * u + 2 * c) < 0) ∧
    (0 < Δ + (isobarBinding s a c A u (Z + 1) - isobarBinding s a c A u Z) ↔
      2 * c * A ^ 2 * Z < A ^ 2 * Δ + 4 * (s + a * A) * (A - 2 * Z - 1)) := by
  have hu0 : 0 < u := (pos_iff_pos_of_mul_pos (hu ▸ one_pos)).1 hA
  refine ⟨⟨by simp only [isobarBinding]; ring, ?_⟩, ?_⟩
  · have := mul_pos ha hu0
    have := mul_nonneg hs (sq_nonneg u)
    nlinarith
  · have key : A ^ 2 * (Δ + (isobarBinding s a c A u (Z + 1) - isobarBinding s a c A u Z))
        = A ^ 2 * Δ + 4 * (s + a * A) * (A - 2 * Z - 1) - 2 * c * A ^ 2 * Z := by
      simp only [isobarBinding]
      linear_combination (4 * s * (A - 2 * Z - 1) * (A * u + 1)
        + 4 * a * A * (A - 2 * Z - 1)) * hu
    rw [← mul_pos_iff_of_pos_left (pow_pos hA 2), key, sub_pos]

end QOU.Nuclear
