import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.WedgeEqUnion

/-!
# `OrthoschemeWedgePair`, step 9 of 13: `lintegral_reflY_orthoBase`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T3 lintegral_reflY_orthoBase
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 3. The two halves carry equal mass

The mirror image of `orthoBase` has the same base integral, because the
integrand depends on `y` only through `y²` and reflection preserves the
measure.  Proved, not waved at. -/

/-- **The lower half of the wedge carries the same base integral as the
upper.**  This is the `2` in `2 · ½Λ = Λ`. -/
theorem lintegral_reflY_orthoBase {R ψ : ℝ} :
    ∫⁻ w in reflY ⁻¹' orthoBase R ψ, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2)))
      = ∫⁻ w in orthoBase R ψ, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) := by
  set g : ℝ × ℝ → ENNReal :=
    fun w => ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) with hg
  -- the integrand is reflection-invariant: it sees `y` only as `y²`
  have hinv : ∀ w : ℝ × ℝ, g (reflY w) = g w := by
    intro w
    simp [hg, reflY_apply]
  calc ∫⁻ w in reflY ⁻¹' orthoBase R ψ, g w
      = ∫⁻ w in reflY ⁻¹' orthoBase R ψ, g (reflY w) := by
        exact (lintegral_congr fun w => hinv w).symm
    _ = ∫⁻ w in orthoBase R ψ, g w :=
        measurePreserving_reflY.setLIntegral_comp_preimage_emb
          reflY.measurableEmbedding g (orthoBase R ψ)

end QOU.Archimedean.HyperbolicVolume
