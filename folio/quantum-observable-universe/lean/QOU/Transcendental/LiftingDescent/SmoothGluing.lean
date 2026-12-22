/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.GluedDeformation
import QOU.Core.Cech.ExtendZero
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions

/-!
# Twisted deformations of the smooth functions on a manifold glue

On a paracompact smooth manifold `M`, a smooth partition of unity contracts the Čech complex of
the sheaf of smooth real functions (`smoothContraction`). So
`QOU.LiftingDescent.global_gluing` holds for it on every open cover: `global_gluing_smooth`.

Archimedean step: T3 global_gluing_smooth

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2, Cor 7.5 and Ex. 2.5 (bean qou-dm62)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace Function CentralExtension.Cech
open scoped Manifold ContDiff

universe w

namespace QOU.LiftingDescent

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type} [TopologicalSpace H]
  (J : ModelWithCorners ℝ E H) (M : Type w) [TopologicalSpace M] [ChartedSpace H M]

/-- The presheaf of smooth real functions on `M`. -/
noncomputable def smoothFunctions : (Opens M)ᵒᵖ ⥤ CommRingCat.{w} where
  obj T := CommRingCat.of C^∞⟮J, T.unop; 𝓘(ℝ, ℝ), ℝ⟯
  map f := CommRingCat.ofHom (ContMDiffMap.restrictRingHom J 𝓘(ℝ, ℝ) ℝ (leOfHom f.unop))
  map_id _ := rfl
  map_comp _ _ := rfl

variable {J M} {I : Type w} {U : I → Opens M}

/-- A bump function supported in `V` times a smooth function on `T ∩ V`, extended by zero, is a
smooth function on `T`. -/
noncomputable def smoothBumpMul (T V : Opens M) (r : C^∞⟮J, M; 𝓘(ℝ, ℝ), ℝ⟯) (hr : tsupport r ⊆ V)
    (f : C^∞⟮J, (T ⊓ V : Opens M); 𝓘(ℝ, ℝ), ℝ⟯) : C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ where
  val x := r x.1 * extendZero f x
  property := by
    intro x
    by_cases hx : x.1 ∈ V
    · let F : M → ℝ := fun y => r y * Function.extend (Subtype.val : (T ⊓ V : Opens M) → M) f 0 y
      have hF : ∀ y : (T ⊓ V : Opens M), F y = r y.1 * f y := fun y =>
        congrArg (r y.1 * ·) (Subtype.val_injective.extend_apply f 0 y)
      have e : (fun x : T => r x.1 * extendZero f x) = fun x : T => F x := by
        funext y
        by_cases hy : y.1 ∈ V
        · rw [extendZero_of_mem _ _ hy]; exact (hF ⟨y.1, y.2, hy⟩).symm
        · rw [extendZero_of_notMem _ _ hy]
          refine congrArg (r y.1 * ·) (Function.extend_apply' f (0 : M → ℝ) y.1 ?_).symm
          rintro ⟨z, hz⟩
          exact hy (hz ▸ z.2.2)
      rw [e, contMDiffAt_subtype_iff]
      refine (contMDiffAt_subtype_iff (U := T ⊓ V) (x := ⟨x.1, x.2, hx⟩)).1 ?_
      rw [funext hF]
      exact ((r.contMDiff.comp contMDiff_subtype_val).mul f.contMDiff).contMDiffAt
    · have h0 : ∀ᶠ y : T in nhds x, r y.1 = 0 :=
        continuous_subtype_val.continuousAt.eventually
          (notMem_tsupport_iff_eventuallyEq.1 fun h => hx (hr h))
      refine (contMDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
      filter_upwards [h0] with y hy
      rw [hy, zero_mul]

/-- **Smooth functions are fine**: a smooth partition of unity subordinate to `U` contracts the
Čech complex of the smooth functions. -/
noncomputable def smoothContraction (r : SmoothPartitionOfUnity I J M Set.univ)
    (hr : r.IsSubordinate fun i => (U i : Set M)) :
    Contraction (layer (smoothFunctions J M)) U where
  P T f := Multiplicative.ofAdd (α := C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯)
    ⟨fun x => ∑ᶠ i, smoothBumpMul T (U i) (r i) (hr i) (Multiplicative.toAdd (f i)) x,
      contMDiff_finsum (fun i => (smoothBumpMul T (U i) (r i) (hr i) _).contMDiff)
        ((r.locallyFinite.preimage_continuous continuous_subtype_val).subset fun i x hx =>
          left_ne_zero_of_mul hx)⟩
  map_mul T f g := by
    refine congrArg Multiplicative.ofAdd (ContMDiffMap.ext fun x => ?_)
    have hfin : ∀ F : I → ℝ, (support fun i => r i x.1 * F i).Finite := fun F =>
      (r.locallyFinite.point_finite x.1).subset fun i hi => left_ne_zero_of_mul hi
    refine Eq.trans ?_ (finsum_add_distrib (hfin _) (hfin _))
    refine finsum_congr fun i => ?_
    change r i x.1 * extendZero _ x = r i x.1 * extendZero _ x + r i x.1 * extendZero _ x
    rw [← mul_add]
    congr 1
    by_cases h : x.1 ∈ U i
    · simp only [extendZero_of_mem _ _ h]; rfl
    · simp only [extendZero_of_notMem _ _ h, add_zero]
  naturality φ f := by
    refine congrArg Multiplicative.ofAdd (ContMDiffMap.ext fun x => finsum_congr fun i => ?_)
    exact congrArg (r i x.1 * ·) (extendZero_restrict (leOfHom φ) _ x)
  restrict T a := by
    refine congrArg Multiplicative.ofAdd (ContMDiffMap.ext fun x => ?_)
    change ∑ᶠ i, _ = _
    rw [finsum_congr (g := fun i => r i x.1 *
        (show C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ from Multiplicative.toAdd a) x) fun i => ?_,
      ← finsum_mul' _ _ (r.locallyFinite.point_finite x.1), r.sum_eq_one (Set.mem_univ _), one_mul]
    · rfl
    · change r i x.1 * extendZero _ x = _
      by_cases h : x.1 ∈ U i
      · rw [extendZero_of_mem _ _ h]; rfl
      · dsimp only
        rw [image_eq_zero_of_notMem_tsupport fun h' => h (hr i h'), zero_mul, zero_mul]

variable [FiniteDimensional ℝ E] [IsManifold J ∞ M] [T2Space M] [SigmaCompactSpace M]

/-- **Global gluing on a smooth manifold** (`prop:global-gluing`, items 1 and 2, on a fixed
cover).

1. Every twisted deformation `G` of the smooth functions is twisted gauge equivalent to an
   untwisted one, `H`. The overlap maps of `H` compose on the nose. Its glued presheaf of
   algebras is a sheaf when the local algebras are sheaves on the `Uᵢ`. Inside `Uₖ` it is the
   `k`-th local algebra, compatibly with restriction and with the overlap maps.
2. Two untwisted deformations that are twisted gauge equivalent are gauge equivalent. -/
theorem global_gluing_smooth (hU : ⨆ i, U i = ⊤) :
    (∀ {D : ∀ i, Deformation (smoothFunctions J M) (U i)} (G : TwistedDeformation U D),
      ∃ (H : TwistedDeformation U D) (_ : TwistedGaugeEquiv G H),
        (∀ (i j k : I) ⦃T : Opens M⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
          H.g i j k p q r = 1) ∧
        H.IsStrict ∧
        ((∀ i, HasGluing (U i) (D i).A) → HasGluing ⊤ H.glued) ∧
        ∃ e : ∀ (k : I) ⦃T : Opens M⦄ (_ : T ⟶ U k),
            H.glued.obj (op T) ≃+* (D k).A.obj (op T),
          (∀ (k : I) ⦃T S : Opens M⦄ (f : T ⟶ S) (a : S ⟶ U k) (s : H.glued.obj (op S)),
            e k (f ≫ a) ((H.glued.map f.op).hom s) = ((D k).A.map f.op).hom (e k a s)) ∧
          ∀ (i j : I) ⦃T : Opens M⦄ (p : T ⟶ U i) (q : T ⟶ U j) (s : H.glued.obj (op T)),
            e i p s = H.ψ i j p q (e j q s)) ∧
    ∀ {D D' : ∀ i, Deformation (smoothFunctions J M) (U i)} {G : TwistedDeformation U D}
      {G' : TwistedDeformation U D'} (_ : TwistedGaugeEquiv G G'),
      (∀ (i j k : I) ⦃T : Opens M⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G.g i j k p q r = 1) →
      (∀ (i j k : I) ⦃T : Opens M⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G'.g i j k p q r = 1) →
      ∃ F : LocalIso U D D', ∀ (i j : I) ⦃T : Opens M⦄ (p : T ⟶ U i) (q : T ⟶ U j)
        (x : (D j).A.obj (op T)), G'.ψ i j p q (F.θ j q x) = F.θ i p (G.ψ i j p q x) := by
  obtain ⟨r, hr⟩ := SmoothPartitionOfUnity.exists_isSubordinate J (M := M) isClosed_univ
    (fun i => (U i : Set M)) (fun i => (U i).2) fun x _ =>
      Set.mem_iUnion.2 (Opens.mem_iSup.1 (hU ▸ Opens.mem_top x))
  exact global_gluing (smoothContraction r hr)

end QOU.LiftingDescent
