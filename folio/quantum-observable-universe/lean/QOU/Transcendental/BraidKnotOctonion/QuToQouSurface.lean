/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.QuToQou
import QOU.Transcendental.BraidKnotOctonion.SurfaceKummer.EulerNumberTangent
import QOU.Transcendental.MathlibExt.CechCircleClassesH2.ExistsUniqueIsChernClass

/-!
# `thm:qu-to-qou`

`qu_to_qou`, in `QuToQouSurface/QuToQou.lean`, bundles items 1, 2, 3 and 5. `qu_to_qou_surface` proves the cohomological statements of
items 2 and 3:

* circle bundles on a paracompact Hausdorff space are classified by their Chern class in
  `Ȟ²(X; ℤ)`, the connecting map of `ℤ → ℝ → U(1)`;
* on a closed connected oriented triangulated surface the tangent circle bundle has Euler number
  `V − E + F`;
* `Ȟ²(S; μₙ) ≃ ℤ/n`, with `ℤ → μₙ` inducing reduction mod `n`, and a circle bundle has an `n`-th
  root iff `n` divides its Euler number `e`; the obstruction is `e mod n`.

Item 4 is Riemann–Hurwitz: `BranchedCover.Cover.riemann_hurwitz_sphere` for combinatorial branched
covers, cited for holomorphic maps.

Archimedean step: T3 qu_to_qou_surface

No `sorry`, no axiom, no empirical input (bean qou-tx5g).
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace CentralExtension CentralExtension.CechGerbe
open CentralExtension.Cech

namespace QOU.LiftingDescent.QuToQou

/-- **`thm:qu-to-qou`, items 2 and 3.** -/
theorem qu_to_qou_surface :
    -- item 2: the exponential sequence classifies circle bundles by their Chern class
    (∀ (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
      (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)),
      ∃! z, IsChernClass X z c) ∧
    -- items 2 and 3 on a closed oriented triangulated surface
    ∀ {nV nF : ℕ} [NeZero nF] (T : OrientedTriangulation nV nF),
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
            (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ)) :=
  ⟨fun X _ _ _ c => existsUnique_isChernClass X c, fun T => ⟨T.euler_number_tangent, fun n _ =>
    ⟨⟨T.toTriSurface.cechMuEquiv n, T.toTriSurface.cechMuEquiv_map n, fun 𝒰 h𝒰 γ ξ hξ => by
        rw [cechKummer_eq_map_chern n 𝒰 h𝒰 γ ξ hξ, T.toTriSurface.cechMuEquiv_map]; rfl⟩,
      fun 𝒰 h𝒰 γ ξ hξ => exists_nthRoot_on_refinement_iff (D := T.toTriSurface.kummerSurfaceData n)
        n 𝒰 h𝒰 γ ξ hξ isCoverDirected_isOpenCover _ rfl⟩⟩⟩

end QOU.LiftingDescent.QuToQou
