import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface
import QOU.Core.Cech.CoefficientChange
import MathlibExt.CechColimitConverse
import QOU.Transcendental.MathlibExt.CechChernClassReal
import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootIff

/-!
# `CechKummerSurface`, step 2 of 4: `kummer_class_trivial_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechKummerSurface` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kummer_class_trivial_iff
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


/-- **R3, conditional.** If `c₁(γ)` has degree `χ`, the Kummer class of `γ` is
trivial iff `n ∣ χ`. For `γ` the transition cocycle of the tangent bundle, `χ`
is the Euler characteristic (Poincaré–Hopf, assumed through `hχ`). -/
theorem kummer_class_trivial_iff [D : KummerSurfaceData X n Cov] (χ : ℤ)
    (hχ : D.deg (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ)) = χ) :
    (kummerExtension n X).cechObstruction 𝒰 h𝒰 γ (localRoot n ξ) (localRoot_lift n γ ξ hξ) =
      cechClass 𝒰 h𝒰 TwoCocycle.one ↔ (n : ℤ) ∣ χ := by
  rw [cechKummer_eq_map_chern n 𝒰 h𝒰 γ ξ hξ, ← D.degN_eq_zero_iff 𝒰 h𝒰, D.degN_map, hχ,
    ZMod.intCast_zmod_eq_zero_iff_dvd]


end CentralExtension.Cech
