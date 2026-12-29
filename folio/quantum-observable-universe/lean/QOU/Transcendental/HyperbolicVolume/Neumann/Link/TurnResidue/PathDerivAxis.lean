import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit

/-!
# `pathDeriv_axis`

The derivative along the axis.

Archimedean step: T1 pathDeriv_axis
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The residue** for a frame `E` and a unitary map `G` along a curve. -/
noncomputable def pathResidue (ψ : ℝ → ℝ) (E G : ℝ → SL2C) (x : ℝ) : ℂ :=
  -(2 * Real.pi * Complex.I) * (formH (E x) (pathDeriv E x) - formH (G x) (pathDeriv G x)) -
    4 * ((∫ θ in (-Real.pi)..Real.pi, torusForm ψ (G x 0 0) (G x 0 1) (pathDeriv G x 0 0) (pathDeriv G x 0 1) (halfTurn θ) : ℝ) : ℂ)

/-- The derivative along the axis. -/
theorem pathDeriv_axis {β : (Fin 3 → ℝ) → SL2C} {x : ℝ} (h : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) ![x, 0, 0]) (i j : Fin 2) :
    pathDeriv (fun x => β ![x, 0, 0]) x i j = partialDeriv β ![x, 0, 0] 0 i j := by
  have h1 : HasDerivAt (fun x : ℝ => (![x, 0, 0] : Fin 3 → ℝ)) (Pi.single 0 1) x := hasDerivAt_pi.2 fun i => by
    fin_cases i
    exacts [hasDerivAt_id x, hasDerivAt_const x 0, hasDerivAt_const x 0]
  exact ((h i j).hasFDerivAt.comp_hasDerivAt x h1).deriv

end QOU.HyperbolicVolume.Neumann
