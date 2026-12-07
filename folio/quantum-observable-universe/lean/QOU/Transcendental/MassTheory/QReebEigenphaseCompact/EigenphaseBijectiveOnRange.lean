import QOU.Transcendental.MassTheory.QReebEigenphaseCompact.CharFromEigenphase

/-!
# `QReebEigenphaseCompact`, step 5 of 6: `eigenphase_bijective_on_range`

Split from `QOU.Transcendental.MassTheory.QReebEigenphaseCompact` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QReebEigenphaseCompact.lean`.

Archimedean step: T3 eigenphase_bijective_on_range
-/

namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **The eigenphase inverts the character on `[0,π]`**: `arccos(cos θ) = θ` for `θ ∈ [0,π]`, the
other half of the bijection. Together with `char_from_eigenphase` this makes `χ_λ ↦ θ_λ` a lossless
reparametrization on the compact blocks — the angular data is information-equivalent to the character
data already inside `S(K)`. -/
theorem eigenphase_bijective_on_range (θ : ℝ) (h1 : 0 ≤ θ) (h2 : θ ≤ Real.pi) :
    Real.arccos (Real.cos θ) = θ :=
  Real.arccos_cos h1 h2

end QOU.MassTheory.QReebEigenphaseCompact
