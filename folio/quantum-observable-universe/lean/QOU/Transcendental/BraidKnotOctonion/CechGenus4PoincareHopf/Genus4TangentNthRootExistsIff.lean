import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.Genus4TangentKummerTrivialIff
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `genus4_tangent_nthRoot_exists_iff`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- **Unconditional `n`-th Root Existence Criterion on `Genus4.Surf` (`genus4_tangent_nthRoot_exists_iff`,
Bean `qou-bvxd` 4d):**
`tangentCocycle4` admits an `n`-th root `U(1)` 1-cocycle on an open refinement of `cover4` if and
only if `(n : ℤ) ∣ 6` (`n ∈ {1, 2, 3, 6}`). -/
theorem genus4_tangent_nthRoot_exists_iff (n : ℕ) [NeZero n] :
    (∃ (𝒲 : Cover.{0} (⊤ : Opens Surf)) (_ : SupForm.IsOpenCover 𝒲) (ρ : 𝒲.Refines cover4)
        (η : PresheafOfGroups.OneCocycle (contPresheaf Surf Circle) 𝒲.obj),
        ∀ (j j' : 𝒲.ι) ⦃T : Opens Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
          η.ev j j' a b ^ n = (pullOneCocycle cover4.obj ρ.r ρ.f tangentCocycle4).ev j j' a b) ↔
      (n : ℤ) ∣ 6 := by
  have h := exists_nthRoot_on_refinement_iff (D := kummerSurfaceData_genus4 n) n cover4
    cover4_isOpenCover tangentCocycle4 tangentRealLift4 isRealLift_tangent4
    isCoverDirected_isOpenCover (-6) (deg_chern_tangentCocycle_genus4 n)
  rwa [dvd_neg] at h

end CentralExtension.Cech.Genus4
