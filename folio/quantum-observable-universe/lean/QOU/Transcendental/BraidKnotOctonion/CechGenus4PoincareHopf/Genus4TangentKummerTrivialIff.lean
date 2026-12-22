import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.DegChernTangentCocycleGenus4
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tangent_kummer_trivial_iff`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- **Kummer Class Criterion on `S.Surf` when `χ = −6` (discharging `hχ` of `CechGenus4Good`):**
the `μₙ`-Kummer obstruction class of `S.tangentCocycle` in `Ȟ²(S.Surf; C(-, μₙ))` is trivial if and
only if `n ∣ 6`. -/
theorem tangent_kummer_trivial_iff (hχ : ∑ f, S.faceChernInt f = -6) (n : ℕ) [NeZero n] :
    (kummerExtension n S.Surf).cechObstruction S.cover S.cover_isOpenCover S.tangentCocycle
        (localRoot n S.tangentRealLift)
        (localRoot_lift n S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) =
      cechClass S.cover S.cover_isOpenCover TwoCocycle.one ↔ n ∣ 6 :=
  S.kummer_trivial_iff n S.cover S.cover_isOpenCover S.tangentCocycle S.tangentRealLift
    S.isRealLift_tangent ((S.deg_chern_tangentCocycle n).trans hχ)

end CentralExtension.Cech.TriSurface
