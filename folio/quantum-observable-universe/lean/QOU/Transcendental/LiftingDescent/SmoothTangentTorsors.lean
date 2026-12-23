/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.TangentTorsors
import QOU.Transcendental.LiftingDescent.SmoothGluing

/-!
# Torsors under a tangent group on a smooth manifold

`M` is a σ-compact Hausdorff smooth manifold, `ε : R → ℝ` a ring homomorphism (the identity of `ℝ`,
for instance), and `𝒪` the sheaf of smooth real functions on `M` as `R`-algebras through `ε`. A smooth
partition of unity averages sections of `𝒪` linearly over the global functions
(`smoothLinearContraction`), so `tower_map_bijective` applies on every open cover: with
`A₀ = 𝒪(G)` and `Aₙ₊₁ = T(Aₙ)`, a smooth torsor of level `n` has exactly one lift to level `n + 1`, up
to isomorphism. `tower_torsor_lifting` states this together with the two facts that hold for every
presheaf of algebras: the extension splits, and every cocycle lifts.

Archimedean step: T3 tower_torsor_lifting

No `sorry`, no axiom, no empirical input.

-- Ref: [frenkel1957] non-abelian H¹ (bean qou-plof)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace Function CentralExtension.Cech
  CentralExtension.CechGerbe
open scoped Manifold ContDiff

universe w u

namespace QOU.LiftingDescent

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type} [TopologicalSpace H]
  {J : ModelWithCorners ℝ E H} {M : Type w} [TopologicalSpace M] [ChartedSpace H M]
  {I : Type w} {U : I → Opens M}

/-- A smooth partition of unity averages smooth functions, linearly over the global ones. -/
noncomputable def smoothLinearContraction {R : Type w} [CommRing R] (ε : R →+* ℝ)
    (r : SmoothPartitionOfUnity I J M Set.univ) (hr : r.IsSubordinate fun i => (U i : Set M)) :
    LinearContraction (smoothAlgebra J M ε) U where
  P T := AddMonoidHom.mk' (fun f => Multiplicative.toAdd
    ((smoothContraction ε r hr).P T fun i => Multiplicative.ofAdd (f i))) fun f g =>
      congrArg Multiplicative.toAdd ((smoothContraction ε r hr).map_mul T _ _)
  map_mul T b f := by
    let b' : C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ := b
    refine ContMDiffMap.ext (f := (show C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ from _))
      (g := (show C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ from _)) fun x => ?_
    change (∑ᶠ i, r i x.1 * extendZero _ x) = b' x * ∑ᶠ i, r i x.1 * extendZero _ x
    rw [mul_finsum' _ _ ((r.locallyFinite.point_finite x.1).subset fun i hi =>
      left_ne_zero_of_mul hi)]
    refine finsum_congr fun i => ?_
    rw [mul_left_comm]
    congr 1
    by_cases h : x.1 ∈ U i
    · simp only [extendZero_of_mem _ _ h]; rfl
    · simp only [extendZero_of_notMem _ _ h, mul_zero]
  map_one T := congrArg Multiplicative.toAdd ((smoothContraction ε r hr).restrict T
    (Multiplicative.ofAdd (1 : (smoothAlgebra J M ε).obj (op T))))
  naturality φ f := congrArg Multiplicative.toAdd ((smoothContraction ε r hr).naturality φ _)

/-- **Torsors lift through the brane tower** (`prop:tangent-torsor-lifting`). `A₀` is a commutative Hopf
algebra over `R`, the coordinate algebra of a group `G`, and `Aₙ₊₁ = T(Aₙ)`, so that `Aₙ` is the
coordinate algebra of the `n`-fold tangent group `Gₙ` of `G`.

1. For every presheaf `𝒪` of commutative `R`-algebras, the projection `Gₙ₊₁(𝒪) → Gₙ(𝒪)` has a section
   that is a homomorphism, and its kernel is `Lie(Gₙ)(𝒪)`, which is central over an open set exactly
   when the adjoint action there is trivial.
2. Every 1-cocycle of `Gₙ(𝒪)` lifts to a 1-cocycle of `Gₙ₊₁(𝒪)`, on the same open sets.
3. If `𝒪` is the sheaf of smooth functions on a σ-compact Hausdorff smooth manifold `M`, the
   projection is a bijection `Ȟ¹(M, Gₙ₊₁(𝒪)) → Ȟ¹(M, Gₙ(𝒪))` on Čech classes over all open covers. -/
theorem tower_torsor_lifting {R : Type w} [CommRing R] (A₀ : TangentAlgebra.CommHopf R) (n : ℕ) :
    (∀ {X : Type u} [TopologicalSpace X] (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R),
      ∃ S : SplitExtension (liePoints (TangentAlgebra.tower A₀ n).carrier 𝒪)
          (points (TangentAlgebra.tower A₀ (n + 1)).carrier 𝒪)
          (points (TangentAlgebra.tower A₀ n).carrier 𝒪),
        S.p = tangentProj (TangentAlgebra.tower A₀ n).carrier 𝒪 ∧
        (∀ V, (∀ F v, F * S.ι.app V v = S.ι.app V v * F) ↔
          ∀ (g : MathlibExt.AffineGroupPoints.Pts R (TangentAlgebra.tower A₀ n).carrier (𝒪.obj V)) v,
            (TangentGroup.splitting R (TangentAlgebra.tower A₀ n).carrier (𝒪.obj V)).conjAct g v
              = v) ∧
        ∀ {I : Type w} {U : I → Opens X}
          (γ : PresheafOfGroups.OneCocycle (points (TangentAlgebra.tower A₀ n).carrier 𝒪) U),
          ∃ γ' : PresheafOfGroups.OneCocycle
            (points (TangentAlgebra.tower A₀ (n + 1)).carrier 𝒪) U, mapOneCocycle S.p γ' = γ) ∧
    ∀ [FiniteDimensional ℝ E] [IsManifold J ∞ M] [T2Space M] [SigmaCompactSpace M] (ε : R →+* ℝ),
      Bijective (CechH1.map (Cov := fun 𝒰 : Cover.{w} (⊤ : Opens M) => ⨆ i, 𝒰.obj i = ⊤)
        (tangentProj (TangentAlgebra.tower A₀ n).carrier (smoothAlgebra J M ε))) := by
  refine ⟨fun 𝒪 => ⟨tangentExtension _ 𝒪, rfl, fun V => TangentGroup.lieIncl_central_iff,
    fun γ => exists_tangent_lift _ 𝒪 γ⟩, fun ε => ?_⟩
  refine tower_map_bijective A₀ n fun 𝒰 hU => ?_
  obtain ⟨r, hr⟩ := SmoothPartitionOfUnity.exists_isSubordinate J (M := M) isClosed_univ
    (fun i => (𝒰.obj i : Set M)) (fun i => (𝒰.obj i).2) fun x _ =>
      Set.mem_iUnion.2 (Opens.mem_iSup.1 ((congrArg (x ∈ ·) hU).mpr (Opens.mem_top x)))
  exact ⟨smoothLinearContraction ε r hr⟩

end QOU.LiftingDescent
