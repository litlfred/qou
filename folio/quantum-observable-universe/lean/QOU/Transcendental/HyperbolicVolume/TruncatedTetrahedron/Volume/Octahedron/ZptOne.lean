import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.ExpNegOne
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.VertOne

/-!
# The regular ideal octahedron: `zpt_one`

A step of `Octahedron.lean`.

Archimedean step: T3 zpt_one
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- The ideal points of the regular octahedron. -/
theorem zpt_one : idealPt (fun _ => 1) (0, 1) = (7 - 4 * I) / 13 ∧
    idealPt (fun _ => 1) (0, 2) = (1 - 2 * I) / 5 ∧ idealPt (fun _ => 1) (0, 3) = 1 / 3 ∧
    idealPt (fun _ => 1) (1, 2) = (3 - 4 * I) / 5 ∧ idealPt (fun _ => 1) (1, 3) = 1 ∧
    idealPt (fun _ => 1) (2, 3) = -1 := by
  have e : ∀ i j, i ≠ j → idealPt (fun _ => 1) (i, j) =
      ((vert (fun _ => 1) i).2.1 + (vert (fun _ => 1) j).2.1) /
        (((vert (fun _ => 1) i).2.2 + (vert (fun _ => 1) j).2.2 : ℝ) : ℂ) := fun i j hij => by
    simp only [idealPt, edgePt, expNeg_one hij, one_smul]; rfl
  rw [vert_one] at e
  refine ⟨(e 0 1 (by decide)).trans ?_, (e 0 2 (by decide)).trans ?_, (e 0 3 (by decide)).trans ?_,
    (e 1 2 (by decide)).trans ?_, (e 1 3 (by decide)).trans ?_, (e 2 3 (by decide)).trans ?_⟩ <;>
  · refine Complex.ext ?_ ?_ <;> simp [Complex.div_re, Complex.div_im, Complex.normSq_apply] <;>
      norm_num

end QOU.HyperbolicVolume.TruncatedTetrahedron
