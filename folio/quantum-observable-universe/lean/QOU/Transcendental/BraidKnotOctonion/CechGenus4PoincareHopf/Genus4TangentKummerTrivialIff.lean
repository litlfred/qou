import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.DegChernTangentCocycleGenus4
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `genus4_tangent_kummer_trivial_iff`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- **Unconditional Kummer Class Criterion on `Genus4.Surf` (discharging `hχ` of `CechGenus4Good`):**
the `μₙ`-Kummer obstruction class of `tangentCocycle4` in `Ȟ²(Surf; C(-, μₙ))` is trivial if and
only if `n ∣ 6`. -/
theorem genus4_tangent_kummer_trivial_iff (n : ℕ) [NeZero n] :
    (kummerExtension n Surf).cechObstruction cover4 cover4_isOpenCover tangentCocycle4
        (localRoot n tangentRealLift4)
        (localRoot_lift n tangentCocycle4 tangentRealLift4 isRealLift_tangent4) =
      cechClass cover4 cover4_isOpenCover TwoCocycle.one ↔ n ∣ 6 :=
  genus4_kummer_trivial_iff n cover4 cover4_isOpenCover tangentCocycle4 tangentRealLift4
    isRealLift_tangent4 (deg_chern_tangentCocycle_genus4 n)

end CentralExtension.Cech.Genus4
