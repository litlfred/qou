import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq

/-!
# `HyperbolicManifoldVolume`, step 4 of 11: `quotientVolume_eq_sum`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 quotientVolume_eq_sum
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

variable (Γ : Subgroup SL2C)

/-- **A fundamental domain cut into finitely many pieces.** If the pieces are
null-measurable and overlap only in null sets, the quotient volume is the sum of their
volumes. -/
theorem quotientVolume_eq_sum [Countable Γ] {ι : Type*} [Fintype ι] (P : ι → Set (Fin 3 → ℝ))
    (hP : ∀ i, NullMeasurableSet (P i) hypVolume)
    (hdisj : Pairwise fun i j => AEDisjoint hypVolume (P i) (P j))
    (hD : IsFundamentalDomain Γ (⋃ i, P i) hypVolume) :
    quotientVolume Γ = ∑ i, hypVolume (P i) := by
  rw [quotientVolume_eq Γ hD, measure_iUnion₀ hdisj hP, tsum_fintype]

end QOU.Archimedean.HyperbolicManifoldVolume
