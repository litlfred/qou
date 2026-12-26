import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs

/-!
# The regular ideal octahedron: `tri_sub_tri`

A step of `Octahedron.lean`.

Archimedean step: T3 tri_sub_tri
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- Two triangles over the same side, seen from the two ends of the axis. -/
theorem tri_sub_tri {n s a b : ℂ} (h1 : a - n ≠ 0) (h2 : b - n ≠ 0) (h3 : a - s ≠ 0) (h4 : b - s ≠ 0)
    (h5 : s - n ≠ 0) (h6 : a - b ≠ 0) :
    triVol n a b - triVol s a b =
      blochD ((a - s) * (b - n) / ((a - n) * (b - s))) + triVol n s b - triVol n s a := by
  have key := blochD_fiveTermSolution ((a - n) / (s - n)) ((b - n) / (s - n)) ?_
  · rw [show (b - n) / (s - n) / ((a - n) / (s - n)) = (b - n) / (a - n) by field_simp,
      show (1 - ((a - n) / (s - n))⁻¹) / (1 - ((b - n) / (s - n))⁻¹) =
        (a - s) * (b - n) / ((a - n) * (b - s)) by
          rw [inv_div, inv_div, show 1 - (s - n) / (a - n) = (a - s) / (a - n) by field_simp; ring,
            show 1 - (s - n) / (b - n) = (b - s) / (b - n) by field_simp; ring]
          field_simp,
      show (1 - (a - n) / (s - n)) / (1 - (b - n) / (s - n)) = ((b - s) / (a - s))⁻¹ by
          rw [show 1 - (a - n) / (s - n) = -(a - s) / (s - n) by field_simp; ring,
            show 1 - (b - n) / (s - n) = -(b - s) / (s - n) by field_simp; ring]
          field_simp, blochD_inv] at key
    simp only [triVol]
    linarith
  · refine ⟨div_ne_zero h1 h5, fun h => h3 ?_, div_ne_zero h2 h5, fun h => h4 ?_, fun h => h6 ?_⟩
    · rw [div_eq_one_iff_eq h5] at h; linear_combination h
    · rw [div_eq_one_iff_eq h5] at h; linear_combination h
    · rw [div_left_inj' h5] at h; linear_combination h

end QOU.HyperbolicVolume.TruncatedTetrahedron
