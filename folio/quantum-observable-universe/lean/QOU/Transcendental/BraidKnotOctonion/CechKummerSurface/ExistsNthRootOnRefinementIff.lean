import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface.KummerClassTrivialIff
import QOU.Core.Cech.CoefficientChange
import MathlibExt.CechColimitConverse
import QOU.Transcendental.MathlibExt.CechChernClassReal
import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootIff

/-!
# `CechKummerSurface`, step 3 of 4: `exists_nthRoot_on_refinement_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechKummerSurface` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_nthRoot_on_refinement_iff
-/


open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
variable {X : Type} [TopologicalSpace X]
variable (n : ℕ) [NeZero n]
variable {Cov : Cover.{0} (⊤ : Opens X) → Prop} (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : Cov 𝒰)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) 𝒰.obj)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒰.obj)
  (hξ : IsRealLift γ ξ)


/-- **R3 with the converse (G1b).** On a directed system of covers, `γ` has an
`n`-th root `η` (a `U(1)`-cocycle with `ηⁿ = γ`) on some finer admissible cover
iff `n ∣ χ`. -/
theorem exists_nthRoot_on_refinement_iff [D : KummerSurfaceData X n Cov]
    (hdir : IsCoverDirected Cov) (χ : ℤ)
    (hχ : D.deg (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ)) = χ) :
    (∃ (𝒲 : Cover.{0} (⊤ : Opens X)) (_ : Cov 𝒲) (ρ : 𝒲.Refines 𝒰)
        (η : PresheafOfGroups.OneCocycle (contPresheaf X Circle) 𝒲.obj),
        ∀ (j j' : 𝒲.ι) ⦃T : Opens X⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
          η.ev j j' a b ^ n = (pullOneCocycle 𝒰.obj ρ.r ρ.f γ).ev j j' a b) ↔
      (n : ℤ) ∣ χ := by
  rw [← kummer_class_trivial_iff n 𝒰 h𝒰 γ ξ hξ χ hχ,
    PresheafCentralExtension.cechObstruction_eq_one_iff _ hdir (hξ := localRoot_lift n γ ξ hξ)]
  rfl


end CentralExtension.Cech
