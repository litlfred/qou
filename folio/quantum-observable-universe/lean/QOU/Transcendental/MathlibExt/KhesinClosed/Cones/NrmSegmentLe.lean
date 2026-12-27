import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.IsCompactNrmLe

/-!
# Cones over spread points: `nrm_segment_le`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 nrm_segment_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A point of a segment is in every ball that contains the end points. -/
lemma nrm_segment_le {p q : R3} {R t : ℝ} (hp : nrm p ≤ R) (hq : nrm q ≤ R)
    (ht : t ∈ Icc (0 : ℝ) 1) : nrm (p + t • (q - p)) ≤ R := by
  have h1 : p + t • (q - p) = (1 - t) • p + t • q := by
    ext i; simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
  rw [h1]
  refine (nrm_add_le _ _).trans ?_
  rw [nrm_smul, nrm_smul, abs_of_nonneg ht.1, abs_of_nonneg (by linarith [ht.2])]
  nlinarith [ht.1, ht.2]

end

end MathlibExt.KhesinClosed
