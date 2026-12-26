/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.DeformationClasses
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions

/-!
# The sheaf of smooth functions, as algebras over a parameter ring

`M` is a smooth manifold, `R` a commutative ring and `ε : R → ℝ` a ring homomorphism. `R` acts on
the smooth real functions on open subsets of `M` through `ε`, which gives a presheaf of
`R`-algebras (`smoothAlgebra`) on which `ker ε` acts as zero (`smoothAlgebra_algebraMap`). It is a
sheaf: compatible sections glue uniquely (`smoothAlgebra_hasGluing`). No partition of unity is
used here.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Ex. 2.5 (bean qou-glgn)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace Function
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

end QOU.LiftingDescent
