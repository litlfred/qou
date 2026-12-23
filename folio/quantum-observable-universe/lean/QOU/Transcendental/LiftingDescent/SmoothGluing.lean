/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.FineLayers
import QOU.Core.Cech.ExtendZero
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions

/-!
# Twisted deformations of the smooth functions on a manifold come from sheaves

`M` is a σ-compact Hausdorff smooth manifold and `𝒪` is the sheaf of smooth real functions on it.
The parameter algebra is a commutative ring `R` with a surjection `ε : R → ℝ` whose kernel is
finitely generated, for example a Noetherian local `ℝ`-algebra with residue field `ℝ`; `R` acts on
smooth functions through `ε` (`smoothAlgebra`). A smooth partition of unity contracts the Čech
complex of `𝒪` on every open cover (`smoothContraction`), so `𝒪` is fine relative to `ker ε`, and
`global_gluing_smooth` holds: every twisted `R`-deformation of `𝒪` comes from a sheaf deformation,
and gauge classes of deformations correspond bijectively to twisted gauge classes of twisted
deformations, over all open covers.

Archimedean step: T3 global_gluing_smooth

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2, Cor 7.5 and Ex. 2.5 (beans qou-dm62, qou-glgn)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace Function CentralExtension.Cech
  MathlibExt.AdicDeformation
open scoped Manifold ContDiff

universe w

namespace QOU.LiftingDescent

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type} [TopologicalSpace H]
  (J : ModelWithCorners ℝ E H) (M : Type w) [TopologicalSpace M] [ChartedSpace H M]

/-- Smooth real functions on `T`, as an algebra over `R` through `ε : R → ℝ`. -/
def SmoothFun {R : Type w} [CommRing R] (_ : R →+* ℝ) (T : Opens M) : Type w :=
  C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯

section

variable {R : Type w} [CommRing R] (ε : R →+* ℝ)

noncomputable instance (T : Opens M) : CommRing (SmoothFun J M ε T) :=
  inferInstanceAs (CommRing C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯)

noncomputable instance (T : Opens M) : Algebra R (SmoothFun J M ε T) :=
  ((algebraMap ℝ C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯).comp ε).toAlgebra

/-- **The sheaf of smooth real functions on `M`**, as `R`-algebras through `ε : R → ℝ`. -/
noncomputable def smoothAlgebra : (Opens M)ᵒᵖ ⥤ CommAlgCat.{w} R where
  obj T := CommAlgCat.of R (SmoothFun J M ε T.unop)
  map f := CommAlgCat.ofHom
    { ContMDiffMap.restrictRingHom J 𝓘(ℝ, ℝ) ℝ (leOfHom f.unop) with commutes' := fun _ => rfl }
  map_id _ := rfl
  map_comp _ _ := rfl

theorem smoothAlgebra_algebraMap (T : (Opens M)ᵒᵖ) (r : R) (hr : r ∈ RingHom.ker ε) :
    algebraMap R ((smoothAlgebra J M ε).obj T) r = 0 := by
  change algebraMap ℝ C^∞⟮J, T.unop; 𝓘(ℝ, ℝ), ℝ⟯ (ε r) = 0
  rw [(RingHom.mem_ker).1 hr, map_zero]

/-- Smooth functions glue. -/
theorem smoothAlgebra_hasGluing : HasGluing ⊤ (asAlg (smoothAlgebra J M ε)) := by
  intro K T _ V hV hT s hs
  let σ : ∀ k, C^∞⟮J, V k; 𝓘(ℝ, ℝ), ℝ⟯ := s
  have hσ : ∀ (k l : K) (x : M) (hk : x ∈ V k) (hl : x ∈ V l), σ k ⟨x, hk⟩ = σ l ⟨x, hl⟩ :=
    fun k l x hk hl => congrArg
      (fun f : C^∞⟮J, (V k ⊓ V l : Opens M); 𝓘(ℝ, ℝ), ℝ⟯ => f ⟨x, hk, hl⟩)
      (hs k l (W := V k ⊓ V l) (homOfLE inf_le_left) (homOfLE inf_le_right))
  have ex : ∀ x : T, ∃ k, x.1 ∈ V k := fun x => Opens.mem_iSup.1 (hT x.2)
  choose κ hκ using ex
  have key : ∀ (k : K) (x : T) (hx : x.1 ∈ V k), σ (κ x) ⟨x.1, hκ x⟩ = σ k ⟨x.1, hx⟩ :=
    fun k x hx => hσ _ _ _ _ _
  let F : M → ℝ := Function.extend (Subtype.val : T → M) (fun x => σ (κ x) ⟨x.1, hκ x⟩) 0
  have hF : ∀ x : T, F x = σ (κ x) ⟨x.1, hκ x⟩ := fun x =>
    Subtype.val_injective.extend_apply _ _ x
  have hsm : ContMDiff J 𝓘(ℝ, ℝ) ∞ fun x : T => σ (κ x) ⟨x.1, hκ x⟩ := by
    intro x
    rw [← funext hF]
    refine contMDiffAt_subtype_iff.2 ?_
    refine (contMDiffAt_subtype_iff (U := V (κ x)) (x := ⟨x.1, hκ x⟩)).1 ?_
    have e : (fun y : V (κ x) => F y) = σ (κ x) := funext fun y =>
      (hF ⟨y.1, hV _ y.2⟩).trans (key (κ x) ⟨y.1, hV _ y.2⟩ y.2)
    rw [e]
    exact (σ (κ x)).contMDiff.contMDiffAt
  let t : C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ := ⟨_, hsm⟩
  refine ⟨t, fun k => ?_, fun y hy => ?_⟩
  · refine ContMDiffMap.ext (f := (show C^∞⟮J, V k; 𝓘(ℝ, ℝ), ℝ⟯ from _)) (g := σ k) fun x => ?_
    exact key k ⟨x.1, hV k x.2⟩ x.2
  · refine ContMDiffMap.ext (f := (show C^∞⟮J, T; 𝓘(ℝ, ℝ), ℝ⟯ from y)) (g := t) fun x => ?_
    exact congrArg (fun f : C^∞⟮J, V (κ x); 𝓘(ℝ, ℝ), ℝ⟯ => f ⟨x.1, hκ x⟩) (hy (κ x))

end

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
noncomputable def smoothContraction {R : Type w} [CommRing R] (ε : R →+* ℝ)
    (r : SmoothPartitionOfUnity I J M Set.univ)
    (hr : r.IsSubordinate fun i => (U i : Set M)) :
    Contraction (additive (smoothAlgebra J M ε)) U where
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

/-- The smooth functions are fine relative to every parameter algebra. -/
theorem smoothAlgebra_isFine {R : Type w} [CommRing R] {ε : R →+* ℝ} (hε : Function.Surjective ε)
    (hfg : (RingHom.ker ε).FG) : IsFine (RingHom.ker ε) (smoothAlgebra J M ε) := by
  haveI : (RingHom.ker ε).IsMaximal := RingHom.ker_isMaximal_of_surjective ε hε
  refine isFine_of_contraction hfg (smoothAlgebra_algebraMap J M ε) fun I U hU => ?_
  obtain ⟨r, hr⟩ := SmoothPartitionOfUnity.exists_isSubordinate J (M := M) isClosed_univ
    (fun i => (U i : Set M)) (fun i => (U i).2) fun x _ =>
      Set.mem_iUnion.2 (Opens.mem_iSup.1 (hU ▸ Opens.mem_top x))
  exact ⟨smoothContraction ε r hr⟩

/-- **Global gluing on a smooth manifold** (`prop:global-gluing`, items 1 and 2). `R` is a
commutative ring with a surjection `ε : R → ℝ` whose kernel `𝔞` is finitely generated, such as a
Noetherian local `ℝ`-algebra with residue field `ℝ`.

1. Every twisted `R`-deformation of the smooth functions, on any open cover of `M`, has a global
   object: it is twisted gauge equivalent, on that cover, to the one generated by a sheaf of
   `R`-deformations on `M`.
2. The map from gauge classes of sheaf deformations to twisted gauge classes of twisted
   deformations, over all open covers, is a bijection, and the classes are those of an equivalence
   relation.
3. If the algebras of a direct system `S` are, compatibly with the transition maps, the global
   sections of sheaf deformations `B n`, the direct limit of `S` is that of the algebras of global
   sections. The parameter `ε' n` may depend on the level. -/
theorem global_gluing_smooth {R : Type w} [CommRing R] {ε : R →+* ℝ} (hε : Function.Surjective ε)
    (hfg : (RingHom.ker ε).FG) :
    (∀ P : TwistedData (RingHom.ker ε) (smoothAlgebra J M ε),
      ∃ (A : SheafDeformation (RingHom.ker ε) (smoothAlgebra J M ε)) (h : A.IsOn P.U),
        Nonempty (TwistedGaugeEquiv P.G (A.twisted h))) ∧
    Function.Bijective (toTwistedClasses (RingHom.ker ε) (smoothAlgebra J M ε)) ∧
    Equivalence (TwistedData.Rel (𝔞 := RingHom.ker ε) (𝒪 := smoothAlgebra J M ε)) ∧
    ∀ (ε' : ℕ → R →+* ℝ) (S : ℕ ⥤ AlgCat.{w} R)
      (B : ∀ n, SheafDeformation (RingHom.ker (ε' n)) (smoothAlgebra J M (ε' n)))
      (e : ∀ n, S.obj n ≅ (B n).A.obj (op ⊤))
      (τ : ∀ {m n : ℕ}, (m ⟶ n) → ((B m).A.obj (op ⊤) ⟶ (B n).A.obj (op ⊤)))
      (h : ∀ {m n : ℕ} (f : m ⟶ n), S.map f ≫ (e n).hom = (e m).hom ≫ τ f)
      (c : Limits.Cocone S) (_ : Limits.IsColimit c),
      ∃ c' : Limits.Cocone (sectionsSystem S B e τ h), c'.pt = c.pt ∧
        Nonempty (Limits.IsColimit c') ∧
          ∃ i : c.pt ≅ c'.pt, ∀ n, (e n).hom ≫ c'.ι.app n = c.ι.app n ≫ i.hom :=
  ⟨TwistedData.exists_sheaf (smoothAlgebra_hasGluing J M ε) (smoothAlgebra_isFine hε hfg),
    classes_bijective (smoothAlgebra_hasGluing J M ε) (smoothAlgebra_isFine hε hfg),
    TwistedData.rel_equivalence (smoothAlgebra_hasGluing J M ε) (smoothAlgebra_isFine hε hfg),
    fun _ S B e τ h c hc => directLimit_sections S B e τ h c hc⟩

end QOU.LiftingDescent
