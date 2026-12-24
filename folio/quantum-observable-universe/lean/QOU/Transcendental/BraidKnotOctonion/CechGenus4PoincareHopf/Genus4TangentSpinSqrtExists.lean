import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.Genus4TangentNthRootExistsIff
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tangent_spin_sqrt_exists`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- **Spin Structure (`n = 2`) Existence on `S.Surf` when `χ = −6`:**
because `(2 : ℤ) ∣ 6`, `S.tangentCocycle` admits a square-root `U(1)` 1-cocycle on
an open refinement of `S.cover`. -/
theorem tangent_spin_sqrt_exists (hχ : ∑ f, S.faceChernInt f = -6) :
    ∃ (𝒲 : Cover.{0} (⊤ : Opens S.Surf)) (_ : SupForm.IsOpenCover 𝒲) (ρ : 𝒲.Refines S.cover)
      (η : PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) 𝒲.obj),
      ∀ (j j' : 𝒲.ι) ⦃T : Opens S.Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
        η.ev j j' a b ^ 2 = (pullOneCocycle S.cover.obj ρ.r ρ.f S.tangentCocycle).ev j j' a b :=
  (S.tangent_nthRoot_exists_iff hχ 2).mpr ⟨3, by norm_num⟩

end CentralExtension.Cech.TriSurface
