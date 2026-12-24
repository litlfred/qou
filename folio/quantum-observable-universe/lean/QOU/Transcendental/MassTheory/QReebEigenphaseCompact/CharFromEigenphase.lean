import QOU.Transcendental.MassTheory.QReebEigenphaseCompact.EigenphaseRecoversRatio

/-!
# `QReebEigenphaseCompact`, step 4 of 6: `char_from_eigenphase`

Split from `QOU.Transcendental.MassTheory.QReebEigenphaseCompact` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QReebEigenphaseCompact.lean`.

Archimedean step: T3 char_from_eigenphase
-/

namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **The character is reconstructed from its eigenphase**: `χ = d · cos θ_λ` with
`θ_λ = arccos(χ/d)`, on any compact block (`d ≠ 0`, `|χ/d| ≤ 1`). So the eigenphase encoding of a
compact block is invertible — it carries the full character, no more, no less. -/
theorem char_from_eigenphase (d χ : ℝ) (hd : d ≠ 0) (h1 : -1 ≤ χ / d) (h2 : χ / d ≤ 1) :
    d * Real.cos (Real.arccos (χ / d)) = χ := by
  rw [Real.cos_arccos h1 h2]
  field_simp

end QOU.MassTheory.QReebEigenphaseCompact
