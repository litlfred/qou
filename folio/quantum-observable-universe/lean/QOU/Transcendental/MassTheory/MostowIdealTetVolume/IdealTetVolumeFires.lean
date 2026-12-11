import QOU.Transcendental.MassTheory.MostowIdealTetVolume.IdealTetVolumeOfVertices

/-!
# `MostowIdealTetVolume`, step 3 of 4: `idealTetVolume_fires`

Split from `QOU.Transcendental.MassTheory.MostowIdealTetVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MostowIdealTetVolume.lean`.

Archimedean step: T3 idealTetVolume_fires
-/

set_option linter.dupNamespace false
namespace QOU.Archimedean.MostowIdealTetVolume

open MeasureTheory
open QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky
open QOU.Archimedean.HyperbolicVolume

/-- **`idealTetVolume_eq_lambda_sum` fires unconditionally** — confirming the
class is inhabited by the real instance above.  For the Milnor-normalized
ideal-tetrahedron region of acute dihedral angles `(α, β, γ)`, the genuine
hyperbolic volume is `Λ(α) + Λ(β) + Λ(γ)`.

Closed modulo the cited totally-geodesic / normalized-position identification (the
one fact Mathlib cannot express); everything else is Lean-proved, sorry-free. -/
theorem idealTetVolume_fires {α β γ : ℝ} (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < Real.pi / 2) (hβ : β < Real.pi / 2) (hγ : γ < Real.pi / 2)
    (hsum : α + β + γ = Real.pi) :
    hypVolume (MostowIdealTetVolume.tetRegion α β γ)
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) :=
  idealTetVolume_eq_lambda_sum hα0 hβ0 hγ0 hα hβ hγ hsum

end QOU.Archimedean.MostowIdealTetVolume
