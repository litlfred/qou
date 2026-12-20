import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.Genus4TangentNthRootExistsIff
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `genus4_tangent_spin_sqrt_exists`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- **Spin Structure (`n = 2`) Existence Corollary on `Genus4.Surf`:**
because `(2 : ℤ) ∣ 6`, `tangentCocycle4` unconditionally admits a square-root `U(1)` 1-cocycle on
an open refinement of `cover4`. -/
theorem genus4_tangent_spin_sqrt_exists :
    ∃ (𝒲 : Cover.{0} (⊤ : Opens Surf)) (_ : SupForm.IsOpenCover 𝒲) (ρ : 𝒲.Refines cover4)
      (η : PresheafOfGroups.OneCocycle (contPresheaf Surf Circle) 𝒲.obj),
      ∀ (j j' : 𝒲.ι) ⦃T : Opens Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
        η.ev j j' a b ^ 2 = (pullOneCocycle cover4.obj ρ.r ρ.f tangentCocycle4).ev j j' a b :=
  (genus4_tangent_nthRoot_exists_iff 2).mpr ⟨3, by norm_num⟩

end CentralExtension.Cech.Genus4
