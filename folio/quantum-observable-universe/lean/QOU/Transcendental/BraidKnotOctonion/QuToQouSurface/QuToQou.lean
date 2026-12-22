/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.QuToQouSurface

/-!
# `QuToQouSurface`, step 2 of 2: `qu_to_qou`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 qu_to_qou
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace CentralExtension CentralExtension.CechGerbe
open CentralExtension.Cech

namespace QOU.LiftingDescent.QuToQou

universe w' w v u

/-- **`thm:qu-to-qou`, items 1, 2, 3 and 5.** Item 4 is cited (Forster, Thm. 17.14).

* Item 1: a strictly dropping sequence of dimensions reaches `0` at a first step `m ≤ d 0`.
* Items 2 and 3: `qu_to_qou_surface`, and a nonzero Euler number has finitely many divisors.
* Item 5: on a directed system of covers, a torsor with a local lift on overlaps lifts to an
  `𝓔`-torsor on some refinement iff its obstruction class in `Ȟ²(𝒜)` is trivial. -/
theorem qu_to_qou :
    -- item 1
    (∀ d : ℕ → ℕ, (∀ n, 0 < d n → d (n + 1) < d n) → ∃ m, m ≤ d 0 ∧ d m = 0 ∧ ∀ k < m, 0 < d k) ∧
    -- item 2, any paracompact Hausdorff base
    (∀ (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
      (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)),
      ∃! z, IsChernClass X z c) ∧
    -- items 2 and 3, triangulated surfaces
    (∀ {nV nF : ℕ} [NeZero nF] (T : OrientedTriangulation nV nF),
      (T.toTriSurface.kummerSurfaceData 1).deg
          (cechClass (Cov := SupForm.IsOpenCover (X := T.toTriSurface.Surf)) T.toTriSurface.cover
            T.toTriSurface.cover_isOpenCover (chernTwoCocycle T.toTriSurface.tangentCocycle
              T.toTriSurface.tangentRealLift T.toTriSurface.isRealLift_tangent)) =
        (nV : ℤ) - T.nE + nF ∧
      ∀ (n : ℕ) [NeZero n],
        (∃ e : CechH2 (contPresheaf T.toTriSurface.Surf (rootsOfUnityCircle n))
            (SupForm.IsOpenCover (X := T.toTriSurface.Surf)) ≃ ZMod n,
          (∀ x, e (CechH2.map (kappaMap n) x) =
            ((T.toTriSurface.kummerSurfaceData n).deg x : ℤ)) ∧
          -- the obstruction to an `n`-th root is the Euler number mod `n`
          ∀ (𝒰 : Cover.{0} (⊤ : Opens T.toTriSurface.Surf)) (h𝒰 : SupForm.IsOpenCover 𝒰)
            (γ : PresheafOfGroups.OneCocycle (contPresheaf T.toTriSurface.Surf Circle) 𝒰.obj)
            (ξ : PresheafOfGroups.OneCochain
              (contPresheaf T.toTriSurface.Surf (Multiplicative ℝ)) 𝒰.obj) (hξ : IsRealLift γ ξ),
            e ((kummerExtension n T.toTriSurface.Surf).cechObstruction 𝒰 h𝒰 γ (localRoot n ξ)
              (localRoot_lift n γ ξ hξ)) =
              ((T.toTriSurface.kummerSurfaceData n).deg
                (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ)) : ℤ)) ∧
        -- any circle bundle, given by a cocycle `γ` with real logarithms `ξ` on the overlaps
        ∀ (𝒰 : Cover.{0} (⊤ : Opens T.toTriSurface.Surf)) (h𝒰 : SupForm.IsOpenCover 𝒰)
          (γ : PresheafOfGroups.OneCocycle (contPresheaf T.toTriSurface.Surf Circle) 𝒰.obj)
          (ξ : PresheafOfGroups.OneCochain
            (contPresheaf T.toTriSurface.Surf (Multiplicative ℝ)) 𝒰.obj) (hξ : IsRealLift γ ξ),
          (∃ (𝒲 : Cover.{0} (⊤ : Opens T.toTriSurface.Surf)) (_ : SupForm.IsOpenCover 𝒲)
            (ρ : 𝒲.Refines 𝒰)
            (η : PresheafOfGroups.OneCocycle (contPresheaf T.toTriSurface.Surf Circle) 𝒲.obj),
            ∀ (j j' : 𝒲.ι) ⦃V : Opens T.toTriSurface.Surf⦄ (a : V ⟶ 𝒲.obj j) (b : V ⟶ 𝒲.obj j'),
              η.ev j j' a b ^ n = (pullOneCocycle 𝒰.obj ρ.r ρ.f γ).ev j j' a b) ↔
          (n : ℤ) ∣ (T.toTriSurface.kummerSurfaceData n).deg
            (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ))) ∧
    (∀ e : ℤ, e ≠ 0 → Set.Finite {n : ℕ | (n : ℤ) ∣ e}) ∧
    -- item 5
    ∀ {C : Type u} [Category.{v} C] {X : C} {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}}
      (E : PresheafCentralExtension 𝒜 𝓔 𝒢) {Cov : Cover.{w'} X → Prop} (_ : IsCoverDirected Cov)
      (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) (γ : PresheafOfGroups.OneCocycle 𝒢 𝒰.obj)
      (ξ : PresheafOfGroups.OneCochain 𝓔 𝒰.obj)
      (hξ : ∀ (i j : 𝒰.ι) ⦃T : C⦄ (a : T ⟶ 𝒰.obj i) (b : T ⟶ 𝒰.obj j),
        E.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b),
      E.cechObstruction 𝒰 h𝒰 γ ξ hξ = cechClass 𝒰 h𝒰 TwoCocycle.one ↔
        ∃ (𝒲 : Cover.{w'} X) (_ : Cov 𝒲) (ρ : 𝒲.Refines 𝒰)
          (η : PresheafOfGroups.OneCocycle 𝓔 𝒲.obj), ∀ (j j' : 𝒲.ι) ⦃T : C⦄
            (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
            E.π.app (op T) (η.ev j j' a b) = (pullOneCocycle 𝒰.obj ρ.r ρ.f γ).ev j j' a b :=
  ⟨descent_terminates, qu_to_qou_surface.1, qu_to_qou_surface.2, fun e he =>
    (kummer_arithmetic e).2 he, fun E _ hdir 𝒰 h𝒰 γ ξ hξ =>
      E.cechObstruction_eq_one_iff hdir 𝒰 h𝒰 γ ξ hξ⟩

end QOU.LiftingDescent.QuToQou
