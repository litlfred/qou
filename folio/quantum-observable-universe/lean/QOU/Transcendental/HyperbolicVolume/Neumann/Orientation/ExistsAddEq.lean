import QOU.BraidsAndKnots.NeumannFrames.ComplexVolumeMirror
import QOU.BraidsAndKnots.NeumannFrames.ComplexVolumeTranslate
import QOU.Transcendental.HyperbolicVolume.Neumann.ChernSimonsWellDefined

/-!
# The Chern–Simons invariants of two manifolds with opposite orientations

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 IsChernSimons.exists_add_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **An isometry `ℍ³/Γ → ℍ³/Γ'` that reverses the orientation.** Let `Γ` act freely on `ℍ³` with finite covolume, and let `Γ` be conjugate in
`SL(2, ℂ)` to the complex conjugate of `Γ'`. Then the Chern–Simons invariants of the two manifolds have sum `0` modulo `π²`. -/
theorem IsChernSimons.exists_add_eq [Countable Γ] (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1)
    (hvol : quotientVolume Γ ≠ ⊤) {Γ' : Subgroup SL2C} {g : SL2C} (hg : conjGroup g (Γ'.map bar.toMonoidHom) = Γ) {x y : ℝ}
    (hx : IsChernSimons Γ x) (hy : IsChernSimons Γ' y) : ∃ n : ℤ, x + y = n * Real.pi ^ 2 := by
  have h' : IsChernSimons Γ (-y) := hg ▸ hy.mirror.translate g
  obtain ⟨n, hn⟩ := hx.exists_sub_eq hfree hvol h'
  exact ⟨n, by rw [← hn]; ring⟩

end QOU.HyperbolicVolume.Neumann
