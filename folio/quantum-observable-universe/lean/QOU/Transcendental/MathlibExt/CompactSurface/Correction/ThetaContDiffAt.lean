import QOU.Transcendental.MathlibExt.CompactSurface.Correction.ExistsPartition

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `θ_contDiffAt`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 θ_contDiffAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

/-- A `(0,1)`-form, given by its coefficients in the unit discs. -/
def Compat (Ω : ι → ℂ → ℂ) : Prop :=
  ∀ i j w, ‖w‖ < 1 → (C.e i).symm w ∈ (C.e j).source → ‖C.e j ((C.e i).symm w)‖ < 1 →
    Ω i w = Ω j (C.e j ((C.e i).symm w)) *
      (starRingEnd ℂ) (deriv (fun w => C.e j ((C.e i).symm w)) w)

/-- The coefficients of `∂̄χ`, for the cutoff function `χ` in the disc `l`. -/
noncomputable def θ (χ : ℂ → ℂ) (i l : ι) (w : ℂ) : ℂ :=
  dzbar (fun w => ext (C.e l) χ ((C.e i).symm w)) w

section cutoff

variable {χ : ℂ → ℂ} (hχ : ContDiff ℝ 2 χ) (h1 : ∀ w, ‖w‖ ≤ 2 → χ w = 1)
  (h0 : ∀ w, 3 < ‖w‖ → χ w = 0)

include hχ h1 h0

theorem θ_contDiffAt (i l : ι) {w : ℂ} (hw : w ∈ (C.e i).target) :
    ContDiffAt ℝ 1 (dzbar fun w => ext (C.e l) χ ((C.e i).symm w)) w :=
  dzbar_contDiffAt (ext_contDiffAt (C.md i) (C.md l) (C.ball l) hχ (by norm_num) h0 hw)

end cutoff

end DiscCover

end CompactSurface
