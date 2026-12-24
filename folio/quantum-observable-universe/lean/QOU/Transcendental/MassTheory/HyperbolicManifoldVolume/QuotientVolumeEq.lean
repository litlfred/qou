import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# `HyperbolicManifoldVolume`, step 3 of 11: `quotientVolume_eq`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 quotientVolume_eq
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

variable (Γ : Subgroup SL2C)

/-- **The quotient volume is the volume of any fundamental domain.** -/
theorem quotientVolume_eq [Countable Γ] {D : Set (Fin 3 → ℝ)}
    (hD : IsFundamentalDomain Γ D hypVolume) : quotientVolume Γ = hypVolume D :=
  hD.covolume_eq_volume hypVolume

end QOU.Archimedean.HyperbolicManifoldVolume
