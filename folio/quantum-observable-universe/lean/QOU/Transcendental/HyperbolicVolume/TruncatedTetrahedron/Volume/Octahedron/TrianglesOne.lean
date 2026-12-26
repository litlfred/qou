import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.ExpNegOne
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.SurfaceCollapse
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSubTri
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.ZptOne

/-!
# The regular ideal octahedron: `triangles_one`

A step of `Octahedron.lean`.

Archimedean step: T3 triangles_one
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- **The surface of the regular octahedron.** -/
theorem triangles_one : triangles (idealPt fun _ => 1) = 8 * blochD I := by
  have hs : ∀ i j, idealPt (fun _ => 1) (i, j) = idealPt (fun _ => 1) (j, i) := fun i j => by
    by_cases h : i = j
    · rw [h]
    · simp only [idealPt, edgePt, expNeg_one h, expNeg_one (Ne.symm h), one_smul,
        add_comm (vert (fun _ => 1) i)]
  obtain ⟨z01, z02, z03, z12, z13, z23⟩ := zpt_one
  have nr : ∀ {w : ℂ}, w.re ≠ 0 → w ≠ 0 := fun h h0 => h (by rw [h0]; rfl)
  have shape : ∀ {n s a b : ℂ}, a - n ≠ 0 → b - n ≠ 0 → a - s ≠ 0 → b - s ≠ 0 → s - n ≠ 0 →
      a - b ≠ 0 → (a - s) * (b - n) = I * ((a - n) * (b - s)) →
      triVol n a b - triVol s a b = blochD I + triVol n s b - triVol n s a := by
    intro n s a b h1 h2 h3 h4 h5 h6 h
    rw [tri_sub_tri h1 h2 h3 h4 h5 h6, h, mul_div_assoc, div_self (mul_ne_zero h1 h4), mul_one]
  have a1 : (1 - 2 * I) / 5 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have a2 : (3 - 4 * I) / 5 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have a3 : 1 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have a4 : 1 / 3 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have b1 : (1 - 2 * I) / 5 - -1 ≠ 0 := nr (by simp; norm_num)
  have b2 : (3 - 4 * I) / 5 - -1 ≠ 0 := nr (by simp; norm_num)
  have b3 : (1 : ℂ) - -1 ≠ 0 := nr (by simp)
  have b4 : (1 : ℂ) / 3 - -1 ≠ 0 := nr (by simp; norm_num)
  have c : -1 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have d1 : (1 - 2 * I) / 5 - (3 - 4 * I) / 5 ≠ 0 := nr (by simp; norm_num)
  have d2 : (3 - 4 * I) / 5 - 1 ≠ 0 := nr (by simp; norm_num)
  have d3 : (1 : ℂ) - 1 / 3 ≠ 0 := nr (by simp; norm_num)
  have d4 : 1 / 3 - (1 - 2 * I) / 5 ≠ 0 := nr (by simp; norm_num)
  rw [surface_collapse hs, z01, z02, z03, z12, z13, z23,
    shape a1 a2 b1 b2 c d1 (by linear_combination (24/325 - 24*I/325) * I_sq),
    shape a2 a3 b2 b3 c d2 (by linear_combination (48/65) * I_sq),
    shape a3 a4 b3 b4 c d3 (by linear_combination (-16/39) * I_sq),
    shape a4 a1 b4 b1 c d4 (by linear_combination (8*I/65 - 88/195) * I_sq)]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
