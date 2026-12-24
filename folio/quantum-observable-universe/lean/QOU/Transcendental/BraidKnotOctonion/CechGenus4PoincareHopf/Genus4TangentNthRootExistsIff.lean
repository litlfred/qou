import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.Genus4TangentKummerTrivialIff
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tangent_nthRoot_exists_iff`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- **`n`-th Root Existence Criterion on `S.Surf` when `χ = −6` (`S.tangent_nthRoot_exists_iff`,
Bean `qou-bvxd` 4d):**
`S.tangentCocycle` admits an `n`-th root `U(1)` 1-cocycle on an open refinement of `S.cover` if and
only if `(n : ℤ) ∣ 6` (`n ∈ {1, 2, 3, 6}`). -/
theorem tangent_nthRoot_exists_iff (hχ : ∑ f, S.faceChernInt f = -6) (n : ℕ) [NeZero n] :
    (∃ (𝒲 : Cover.{0} (⊤ : Opens S.Surf)) (_ : SupForm.IsOpenCover 𝒲) (ρ : 𝒲.Refines S.cover)
        (η : PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) 𝒲.obj),
        ∀ (j j' : 𝒲.ι) ⦃T : Opens S.Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
          η.ev j j' a b ^ n = (pullOneCocycle S.cover.obj ρ.r ρ.f S.tangentCocycle).ev j j' a b) ↔
      (n : ℤ) ∣ 6 := by
  have h := exists_nthRoot_on_refinement_iff (D := S.kummerSurfaceData n) n S.cover
    S.cover_isOpenCover S.tangentCocycle S.tangentRealLift S.isRealLift_tangent
    isCoverDirected_isOpenCover (-6) ((S.deg_chern_tangentCocycle n).trans hχ)
  rwa [dvd_neg] at h

end CentralExtension.Cech.TriSurface
