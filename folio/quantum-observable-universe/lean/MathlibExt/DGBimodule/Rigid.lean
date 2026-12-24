import MathlibExt.DGBimodule.Square
import Mathlib.RingTheory.Flat.Basic

/-!
# Rigid dualizing complexes, by elements

* `homOuter P F`: the complex of maps `P → F ⊗ F` linear for the outer action, with the inner action. If `P` is a
  projective resolution of `L` as a bimodule and `F` is flat over `R`, this is `RHom (L, F ⊗ F)` over the enveloping
  algebra.
* `IsRigid`, `IsRigidDualizing`: Yekutieli–Zhang, Definition 3.1.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

section Hom

variable {F : Bi 𝓛}

/-- The differential of the complex of maps: `φ ↦ d φ - (-1)^m φ d` on maps of cohomological degree `m`. The sign is
written as conjugation by the signs of the two complexes. -/
def homD (P F : Bi 𝓛) : (P.X →ₗ[R] SqX F) →ₗ[R] P.X →ₗ[R] SqX F where
  toFun φ := sqD F ∘ₗ φ - sqSgn F ∘ₗ φ ∘ₗ P.sgn ∘ₗ P.d
  map_add' φ ψ := by
    rw [LinearMap.comp_add, LinearMap.add_comp, LinearMap.comp_add]; abel
  map_smul' r φ := by
    rw [LinearMap.comp_smul, LinearMap.smul_comp, LinearMap.comp_smul, RingHom.id_apply, smul_sub]

theorem homD_apply (P F : Bi 𝓛) (φ : P.X →ₗ[R] SqX F) (x : P.X) :
    homD P F φ x = sqD F (φ x) - sqSgn F (φ (P.sgn (P.d x))) := rfl

/-- The maps `P → F ⊗ F` that are linear for the outer action and of degree `i`. -/
def homGr (P F : Bi 𝓛) (i : ℤ × G) : Submodule R (P.X →ₗ[R] SqX F) where
  carrier := {φ | OuterLinear P F φ ∧ ∀ j, ∀ x ∈ P.gr j, φ x ∈ sqGr F (j + i)}
  add_mem' {φ ψ} hφ hψ := ⟨⟨fun a x => by
      rw [LinearMap.add_apply, LinearMap.add_apply, hφ.1.1, hψ.1.1, map_add], fun a x => by
      rw [LinearMap.add_apply, LinearMap.add_apply, hφ.1.2, hψ.1.2, map_add]⟩,
    fun j x hx => add_mem (hφ.2 j x hx) (hψ.2 j x hx)⟩
  zero_mem' := ⟨⟨fun a x => (map_zero _).symm, fun a x => (map_zero _).symm⟩, fun j x hx => zero_mem _⟩
  smul_mem' r φ hφ := ⟨⟨fun a x => by
      rw [LinearMap.smul_apply, LinearMap.smul_apply, hφ.1.1, map_smul], fun a x => by
      rw [LinearMap.smul_apply, LinearMap.smul_apply, hφ.1.2, map_smul]⟩,
    fun j x hx => Submodule.smul_mem _ r (hφ.2 j x hx)⟩

/-- **The complex of maps `P → F ⊗ F` linear for the outer action**, with the inner action
`(a φ b) x = a (φ x) b`. -/
def homOuter (P F : Bi 𝓛) (hL : IsInternal 𝓛) : Bi 𝓛 :=
  ofFamily (V := P.X →ₗ[R] SqX F) hL (opGr_internal hL) (homGr P F) (homPart P.internal (sqGr_internal F))
    (fun _ _ hφ => homPart_same _ _ hφ.2) (fun _ _ hij _ hφ => homPart_ne _ _ hij hφ.2)
    (fun {p g h a φ} ha hφ => ⟨⟨fun c x => by
        rw [LinearMap.smul_apply, LinearMap.smul_apply, hφ.1.1, outerL_inner], fun c x => by
        rw [LinearMap.smul_apply, LinearMap.smul_apply, hφ.1.2, outerR_inner]⟩, fun j x hx => by
        have := (sq F hL).left_mem (p := j.1 + p) (h := j.2 + h) ha (hφ.2 j x hx)
        rw [add_left_comm] at this
        exact this⟩)
    (fun {p g h a φ} ha hφ => ⟨⟨fun c x => by
        rw [LinearMap.smul_apply, LinearMap.smul_apply, hφ.1.1, outerL_inner'], fun c x => by
        rw [LinearMap.smul_apply, LinearMap.smul_apply, hφ.1.2, outerR_inner']⟩, fun j x hx => by
        have := (sq F hL).right_mem (p := j.1 + p) (h := j.2 + h) ha (hφ.2 j x hx)
        rw [add_left_comm] at this
        exact this⟩)
    (homD P F)
    (fun a φ => LinearMap.ext fun x => by
      rw [LinearMap.smul_apply, homD_apply, homD_apply, LinearMap.smul_apply, LinearMap.smul_apply, smul_sub,
        sqSgn_left hL]
      exact congrArg (· - _) ((sq F hL).d_left a _))
    (fun a φ => LinearMap.ext fun x => by
      rw [LinearMap.smul_apply, homD_apply, homD_apply, LinearMap.smul_apply, LinearMap.smul_apply, smul_sub,
        sqSgn_right hL]
      exact congrArg (· - _) ((sq F hL).d_right a _))
    (fun {p g φ} hφ => ⟨⟨fun a x => by
        rw [homD_apply, homD_apply, P.d_left, P.sgn_left hL, hφ.1.1, hφ.1.1, map_sub, ← outerL_sgn hL, outerL_sqD hL],
        fun a x => by
        rw [homD_apply, homD_apply, P.d_right, P.sgn_right (opGr_internal hL), hφ.1.2, hφ.1.2, map_sub, ← outerR_sgn hL,
          outerR_sqD]⟩, fun j x hx => by
        have h1 := sqD_mem hL (p := j.1 + p) (g := j.2 + g) (hφ.2 j x hx)
        have h2 := sqSgn_mem (hφ.2 (j.1 + 1, j.2) _ (P.sgn_mem (P.d_mem (p := j.1) (g := j.2) hx)))
        have e : ((j.1 + 1, j.2) + (p, g) : ℤ × G) = j + (p + 1, g) :=
          Prod.ext (show j.1 + 1 + p = j.1 + (p + 1) by ring) rfl
        rw [e] at h2
        rw [add_assoc] at h1
        exact sub_mem h1 h2⟩)
    fun φ => LinearMap.ext fun x => by
      have h : P.d (P.sgn (P.d x)) = 0 := by rw [← neg_eq_zero, ← P.sgn_d, P.d_d, map_zero]
      rw [homD_apply, homD_apply, homD_apply, map_sub, map_sub, sqD_sqD hL, sqSgn_sqD hL, h, map_zero, map_zero, map_zero,
        map_zero]
      simp

end Hom

/-! ### Rigid complexes -/

/-- Every term is projective in the category of graded bimodules: a bimodule map `P^p → N` of degree zero lifts along every
surjective bimodule map `M → N` of degree zero. The differentials of `M` and `N` play no role. -/
def IsProjective (P : Bi 𝓛) : Prop := ∀ (M N : Bi 𝓛) (π : M.X →ₗ[R] N.X), Function.Surjective π →
  (∀ (a : L) x, π (a • x) = a • π x) → (∀ (a : Lᵐᵒᵖ) x, π (a • x) = a • π x) → (∀ i, ∀ x ∈ M.gr i, π x ∈ N.gr i) →
  ∀ φ : P.X →ₗ[R] N.X, (∀ (a : L) x, φ (a • x) = a • φ x) → (∀ (a : Lᵐᵒᵖ) x, φ (a • x) = a • φ x) →
    (∀ i, ∀ x ∈ P.gr i, φ x ∈ N.gr i) → ∃ ψ : P.X →ₗ[R] M.X, (∀ (a : L) x, ψ (a • x) = a • ψ x) ∧
      (∀ (a : Lᵐᵒᵖ) x, ψ (a • x) = a • ψ x) ∧ (∀ i, ∀ x ∈ P.gr i, ψ x ∈ M.gr i) ∧ ∀ x, π (ψ x) = φ x

/-- `P` is a projective resolution of `L` as a graded bimodule. -/
structure IsBimoduleResolution (h : IsGradedAlg 𝓛) (P : Bi 𝓛) : Prop where
  exists_hom : ∃ φ : BiCpx.Hom P (reg h), φ.IsQuasiIso
  nonpos : ∀ (p : ℤ) (g : G), 0 < p → P.gr (p, g) = ⊥
  projective : IsProjective P

/-- **Rigid complex** (Van den Bergh; Yekutieli–Zhang, Definition 3.1): `X` is isomorphic to `RHom (L, X ⊗ X)`, taken over
the enveloping algebra for the outer action, in the derived category of bimodules. The tensor product is derived over `R`:
it is formed from a bounded complex `F` of flat `R`-modules quasi-isomorphic to `X`. Over a field every bounded `X` is
such an `F`. -/
def IsRigid (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : Prop :=
  ∃ F : Bi 𝓛, F.Bounded ∧ Module.Flat R F.X ∧ (∃ φ : BiCpx.Hom F X, φ.IsQuasiIso) ∧
    ∃ P : Bi 𝓛, IsBimoduleResolution h P ∧ BiCpx.QIso X (homOuter P F h.internal)

/-- **Rigid dualizing complex.** -/
def IsRigidDualizing (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : Prop := X.IsDualizing ∧ IsRigid h X

end MathlibExt.DGBimodule
