import QOU.BringsSurface.LinkAnnulusGenerationIndex

/-!
# The annulus generation index on the ruled ladder (counter-check, not a replacement)

`LinkAnnulusGenerationIndex` gives `e, μ, C0 ↦ 0, 1, 2`. With the ruled τ word
`σ₀⁶σ₁⁻¹` (closure `T(2,6)`) the index takes the values `0, 1, 1` (source theorem
`torus_genIndex`), so it does **not** separate μ from τ. This file records, by `decide`, the
checks used in the verdict:
* the ruled τ word has two components and linking number `3`; with `e, μ` this is `1, 2, 3`;
* the parallel genus of `T(2,2k)` is `k − 1` (source `torus_profiles`): `0, 1, 2`, i.e. `lk − 1`;
* `lk mod 3 = 1, 2, 0` and the lift count is `1, 1, 3`, exactly as for `C0`;
* the `PSL(2,5)` orders are `2, 3, 5` (they were `2, 3, 2` with `C0`); this is an invariant of
  the braid word, not of the link (`σ₀²σ₁⁻¹`, also a Hopf-link word, has order `3`).
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.T26.AnnulusIndexCheck

open QOU.BringsSurface.EssentialSeparatingLinkCount QOU.BringsSurface.LinkAnnulusGenerationIndex

/-- The ruled τ word `σ₀⁶σ₁⁻¹` in the file's encoding (`1 = σ₀`, `-2 = σ₁⁻¹`). -/
def tau6Word : Word := [1, 1, 1, 1, 1, 1, -2]
/-- `σ₀²σ₁⁻¹`, another Hopf-link word. -/
def hopfShortWord : Word := [1, 1, -2]

theorem tau6_components_and_linking :
    components tau6Word = 2 ∧ linking tau6Word = 3 := by decide

theorem ladder_genIndex_ruled :
    genIndex (alexProfile (deltaTorus 1)) = 0 ∧ genIndex (alexProfile (deltaTorus 2)) = 1 ∧
      genIndex (alexProfile (deltaTorus 3)) = 1 ∧
      (alexProfile (deltaTorus 1)).1 = 0 ∧ (alexProfile (deltaTorus 2)).1 = 1 ∧
      (alexProfile (deltaTorus 3)).1 = 2 := by decide

theorem tau6_alternatives :
    linking tau6Word % 3 = 0 ∧ liftComponents (linking tau6Word) = 3 ∧
      pslOrder (img5 tau6Word) = 5 ∧ pslOrder (img5 hopfShortWord) = 3 := by decide

end QOU.StandardModel.T26.AnnulusIndexCheck
