import MathlibContrib.Analysis.LatticeFermion.WilsonDeterminant
import MathlibContrib.Analysis.LatticeFermion.FilledSea
import MathlibContrib.Analysis.LinearAlgebra.LogDetTangent

/-!
# One spin 1/2 strand near one loop: what is proved in Lean

This file only imports. The statements hold for any Wilson fermion on a lattice, so they are in
`MathlibContrib` (litlfred/mathlib4), namespace `LatticeFermion`. By hand:
`docs/audits/2026-12-29-fine-structure-spin-half-near-one-loop.md`.

* Section 4, complete: `norm_det_wilson_le_det`, no photon field raises the determinant,
  `|det M(A)| ≤ det M(0)`, for bare mass above `-1`, antiperiodic fermions, any sides, any number of axes.
* Lower side for all fields (part 3 of the result): `free_energy_le`, in every finite box and for any law of
  the photon.
* Upper side (section 2), only the matrix facts it uses: `conj_chainStep_mul`, `half_filling`,
  `charge_cost_le_sites`, `Matrix.PosDef.norm_dotProduct_sq_le`, `Matrix.PosDef.log_det_le`.

Not in Lean: the upper side itself (the photon's ground state, the trial vector, the size of the change under a
photon field, the limit of long time) and the lower side at a gap (section 3).
-/
