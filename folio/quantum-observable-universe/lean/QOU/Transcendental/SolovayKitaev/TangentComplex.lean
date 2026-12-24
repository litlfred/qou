import QOU.Transcendental.SolovayKitaev.TangentComplex.ConjMemCspan

/-!
# The complex span of the tangent space

For a subgroup `K` of the unitary group of a C*-algebra, the complex span of the tangent directions
is closed under brackets. It is also closed under the two off-diagonal corners `P Z (1 - P)` and
`(1 - P) Z P` of every projection `P` that belongs to a unitary `a + (b - a) P` normalising `K`, if
`b ≠ ± a` (`corner_mem_span`): conjugation by this unitary has the eigenvalue `1` on the diagonal
corners and the eigenvalues `b / a` and `a / b` on the two others. A skew element of the span is
itself a tangent direction (`mem_tangentSpace_of_mem_span`), so nothing is lost by passing to
complex coefficients.

Archimedean step: T3 `corner_mem_span`
-/

namespace QOU.InformationTheory

open Complex

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡] {K : Subgroup (unitary 𝓡)}

/-- **The off-diagonal corners.** Let `u = a + (b - a) P` be a unitary with projection `P` that
normalises `K`, and let `b ≠ ± a`. Then the complex span of the tangent directions contains both
off-diagonal corners of each of its elements. -/
theorem corner_mem_span {P : 𝓡} (hs : star P = P) {a b : ℂ} (hab : a ≠ b)
    (hab' : a ≠ -b) (ha : star a * a = 1) (hb : star b * b = 1) {u : unitary 𝓡}
    (hu : (u : 𝓡) = a • 1 + (b - a) • P) (hh : ∀ g ∈ K, u * g * u⁻¹ ∈ K)
    (hh' : ∀ g ∈ K, u⁻¹ * g * u ∈ K) {Z : 𝓡} (hZ : Z ∈ cspan K) :
    P * Z * (1 - P) ∈ cspan K ∧ (1 - P) * Z * P ∈ cspan K := by
  have hus : star (u : 𝓡) = star a • 1 + (star b - star a) • P := by
    rw [hu, star_add, star_smul, star_smul, star_one, hs, star_sub]
  have h1 := conj_mem_cspan hZ hh
  have h2 := conj_mem_cspan hZ (h := u⁻¹) (fun g hg => by rw [inv_inv]; exact hh' g hg)
  have h2' : star (u : 𝓡) * Z * u ∈ cspan K := by
    have e : ((u⁻¹ : unitary 𝓡) : 𝓡) = star (u : 𝓡) := rfl
    rwa [e, star_star] at h2
  set w := star a * b with hw
  set w' := star b * a with hw'
  set A := P * Z * (1 - P) with hA
  set B := (1 - P) * Z * P with hB
  have hD : (u : 𝓡) * Z * star (u : 𝓡) - Z = (w - 1) • A + (w' - 1) • B := by
    rw [hus, hu]
    simp only [hA, hB, hw, hw', mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, smul_sub]
    linear_combination (norm := module) ha • (Z - P * Z - Z * P + P * Z * P) + hb • (P * Z * P)
  have hD' : star (u : 𝓡) * Z * (u : 𝓡) - Z = (w' - 1) • A + (w - 1) • B := by
    rw [hus, hu]
    simp only [hA, hB, hw, hw', mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, smul_sub]
    linear_combination (norm := module) ha • (Z - P * Z - Z * P + P * Z * P) + hb • (P * Z * P)
  have m1 : (w - 1) • A + (w' - 1) • B ∈ cspan K := hD ▸ Submodule.sub_mem _ h1 hZ
  have m2 : (w' - 1) • A + (w - 1) • B ∈ cspan K := hD' ▸ Submodule.sub_mem _ h2' hZ
  have hww : w * w' = 1 := by
    calc w * w' = (star a * a) * (star b * b) := by rw [hw, hw']; ring
      _ = 1 := by rw [ha, hb, one_mul]
  have hw1 : w ≠ 1 := fun h => hab (by linear_combination b * ha - a * h)
  have hw2 : w ≠ -1 := fun h => hab' (by linear_combination a * h - b * ha)
  -- the determinant of the two relations
  have hdet : (w - 1) ^ 2 - (w' - 1) ^ 2 ≠ 0 := by
    intro h
    have h3 : (w - 1) ^ 3 * (w + 1) = 0 := by
      have : w ^ 2 * ((w - 1) ^ 2 - (w' - 1) ^ 2) = 0 := by rw [h, mul_zero]
      linear_combination this + (w * w' + 1 - 2 * w) * hww
    rcases mul_eq_zero.1 h3 with h3 | h3
    · exact hw1 (sub_eq_zero.1 (pow_eq_zero_iff (by norm_num) |>.1 h3))
    · exact hw2 (eq_neg_of_add_eq_zero_left h3)
  have cancel : ∀ W : 𝓡, ((w - 1) ^ 2 - (w' - 1) ^ 2) • W ∈ cspan K → W ∈ cspan K := by
    intro W hW
    have := Submodule.smul_mem _ ((w - 1) ^ 2 - (w' - 1) ^ 2)⁻¹ hW
    rwa [smul_smul, inv_mul_cancel₀ hdet, one_smul] at this
  constructor
  · refine cancel _ ?_
    have := Submodule.sub_mem _ (Submodule.smul_mem _ (w - 1) m1) (Submodule.smul_mem _ (w' - 1) m2)
    convert this using 1; module
  · refine cancel _ ?_
    have := Submodule.sub_mem _ (Submodule.smul_mem _ (w - 1) m2) (Submodule.smul_mem _ (w' - 1) m1)
    convert this using 1; module

end QOU.InformationTheory
