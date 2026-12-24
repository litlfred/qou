import QOU.Transcendental.MathlibExt.RamanujanMaster
import QOU.Transcendental.Zeta.HasseFractionalDividedPower

/-!
# Ramanujan's master theorem holds

The named statement `RamanujanMasterTheorem` is `Complex.RamanujanMaster.Admissible.hasMellin`.

Archimedean step: T3 ramanujanMasterTheorem_holds
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex

/-- **Ramanujan's master theorem**, proved. -/
theorem ramanujanMasterTheorem_holds : RamanujanMasterTheorem :=
  fun _ _ _ _ _ _ hA hδ hd hb hF _ h0 h1 =>
    ((⟨hA, hδ, hd, hb⟩ : RamanujanMaster.Admissible _ _ _ _ _).hasMellin hF h0 h1).2

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
