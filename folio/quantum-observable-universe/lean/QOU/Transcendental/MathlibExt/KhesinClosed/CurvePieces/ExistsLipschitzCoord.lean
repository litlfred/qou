import QOU.Transcendental.MathlibExt.KhesinCorrected
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# A step towards the next modules: `exists_lipschitz_coord`

One step towards `null_of_near`; see `CurvePieces.lean`.

Archimedean step: T2 exists_lipschitz_coord
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- In a chart a `C¹` curve is Lipschitz near each time. -/
lemma exists_lipschitz_coord [IsManifold I ∞ M] {b : ℝ → M} {a c : ℝ}
    (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c)) {t₀ : ℝ} (ht : t₀ ∈ Icc a c) {x₀ : M}
    (hx : b t₀ ∈ (extChartAt I x₀).source) :
    ∃ C : ℝ≥0, ∃ U ∈ 𝓝[Icc a c] t₀, LipschitzOnWith C (fun t => extChartAt I x₀ (b t)) U := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞)
    (WithTop.coe_le_coe.2 (le_top : (1 : ℕ∞) ≤ ⊤))
  have hd : ContDiffWithinAt ℝ 1 (fun t => extChartAt I x₀ (b t)) (Icc a c) t₀ := by
    have h1 : ContMDiffAt I 𝓘(ℝ, E3) 1 (extChartAt I x₀) (b t₀) :=
      contMDiffAt_extChartAt' (by simpa using hx)
    exact contMDiffWithinAt_iff_contDiffWithinAt.1 (h1.comp_contMDiffWithinAt t₀ (hb t₀ ht))
  exact hd.exists_lipschitzOnWith (convex_Icc a c)

end MathlibExt.KhesinClosed
