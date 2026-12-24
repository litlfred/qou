import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface.ExistsNthRootOnRefinementIff
import QOU.Core.Cech.CoefficientChange
import MathlibExt.CechColimitConverse
import QOU.Transcendental.MathlibExt.CechChernClassReal
import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootIff

/-!
# `CechKummerSurface`, step 4 of 4: `bring_kummer_trivial_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechKummerSurface` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bring_kummer_trivial_iff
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


/-- **Genus 4 (for example Bring's curve, `χ = 2 − 2·4 = −6`).** The Kummer class
of the tangent cocycle is trivial iff `n ∣ 6`. -/
theorem bring_kummer_trivial_iff [D : KummerSurfaceData X n Cov]
    (hχ : D.deg (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ)) = -6) :
    (kummerExtension n X).cechObstruction 𝒰 h𝒰 γ (localRoot n ξ) (localRoot_lift n γ ξ hξ) =
      cechClass 𝒰 h𝒰 TwoCocycle.one ↔ n ∣ 6 := by
  rw [kummer_class_trivial_iff n 𝒰 h𝒰 γ ξ hξ (-6) hχ, dvd_neg]
  exact_mod_cast Iff.rfl


end CentralExtension.Cech
