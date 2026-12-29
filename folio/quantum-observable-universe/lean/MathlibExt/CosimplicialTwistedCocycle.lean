/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.AffineGroupPoints
import MathlibExt.CosimplicialIdentities

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Twisted cocycles lift along the cosimplicial group of iterated tangent groups

Let `G = Spec A` for a commutative Hopf algebra `A`, and let `B = Spec E` be an affine group with
a homomorphism `∂ : B → G`, for example the inclusion of central scalars `𝔾ₘ → G`.

* `CosimplicialIdentities.const`: the composite of a coaugmentation with cofaces. Every coface
  and every codegeneracy carries it to itself (`const_coface`, `const_codegen`).
* `CechCover R I`: the function rings of the double and triple overlaps of a cover.
* `TwistedCocycle d U`: transition functions `g i j ∈ G(U i j)` and a twist `e i j k ∈ B(U i j k)`
  with `g i j * g j k = ∂ (e i j k) * g i k` on triple overlaps: the cocycle description of a
  gerbe with band `B` whose transition functions lie in `G`.
* `TangentAlgebra.exists_cosimplicial_lift`: every twisted cocycle for `G` extends to twisted
  cocycles for all `Tⁿ⁺¹G` that every coface and codegeneracy carries strictly to one another,
  with the same twist.

* `TangentAlgebra.existsUnique_const`: a sequence of points that all cofaces carry to one another
  comes from exactly one point of `G`, so the strict lift is the only one.

The lift is the constant one: at every level the transition functions are the images of those of
`G` under the zero sections, so their tangent parts are zero. Centrality of `∂` is not used.
-/

open CategoryTheory Opposite

universe u v

namespace CosimplicialIdentities

variable {𝒞 : Type u} [Category.{v} 𝒞] {X : ℕ → 𝒞} {δ : ∀ n : ℕ, ℕ → (X n ⟶ X (n + 1))}
  {σ : ∀ n : ℕ, ℕ → (X (n + 1) ⟶ X n)} {Y : 𝒞}

/-- The composite of the coaugmentation with the cofaces `δ⁰`. -/
def const (δ : ∀ n : ℕ, ℕ → (X n ⟶ X (n + 1))) (ε : Y ⟶ X 0) : ∀ n, Y ⟶ X n
  | 0 => ε
  | n + 1 => const δ ε n ≫ δ n 0

/-- Every coface carries the constant map to the constant map. -/
theorem const_coface (h : CosimplicialIdentities X δ σ) (ε : Y ⟶ X 0)
    (hε : ε ≫ δ 0 0 = ε ≫ δ 0 1) (n i : ℕ) (hi : i ≤ n + 1) :
    const δ ε n ≫ δ n i = const δ ε (n + 1) := by
  induction n generalizing i with
  | zero =>
    obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
    · rfl
    · exact hε.symm
  | succ n ih =>
    rcases i with _ | j
    · rfl
    · have hj : j ≤ n + 1 := by omega
      calc const δ ε (n + 1) ≫ δ (n + 1) (j + 1)
          = const δ ε n ≫ δ n 0 ≫ δ (n + 1) (j + 1) := Category.assoc _ _ _
        _ = const δ ε n ≫ δ n j ≫ δ (n + 1) 0 := by
          rw [h.coface_coface n 0 j (Nat.zero_le _) hj]
        _ = const δ ε (n + 1) ≫ δ (n + 1) 0 := by rw [← Category.assoc, ih j hj]

/-- Every codegeneracy carries the constant map to the constant map. -/
theorem const_codegen (h : CosimplicialIdentities X δ σ) (ε : Y ⟶ X 0)
    (hε : ε ≫ δ 0 0 = ε ≫ δ 0 1) (n j : ℕ) (hj : j ≤ n) :
    const δ ε (n + 1) ≫ σ n j = const δ ε n := by
  rw [← h.const_coface ε hε n j (by omega), Category.assoc, h.codegen_coface_self n j hj,
    Category.comp_id]

end CosimplicialIdentities

open MathlibExt.AffineGroupPoints
open scoped TensorProduct

namespace MathlibExt.AffineGroupPoints.Pts

variable {R : Type*} [CommRing R] {H H' H'' S : Type*} [CommRing H] [HopfAlgebra R H]
  [CommRing H'] [HopfAlgebra R H'] [CommRing H''] [HopfAlgebra R H''] [CommRing S] [Algebra R S]

lemma productMap_comp_map (f g : H' →ₐ[R] S) (φ : H →ₐ[R] H') (y : H ⊗[R] H) :
    Algebra.TensorProduct.productMap f g (Algebra.TensorProduct.map φ φ y) =
      Algebra.TensorProduct.productMap (f.comp φ) (g.comp φ) y := by
  induction y using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul a b => simp only [Algebra.TensorProduct.map_tmul,
      Algebra.TensorProduct.productMap_apply_tmul, AlgHom.comp_apply]
  | add y z hy hz => simp only [map_add, hy, hz]

lemma mulHom_comp (f g : H' →ₐ[R] S) (φ : H →ₐc[R] H') :
    (mulHom f g).comp (φ : H →ₐ[R] H') =
      mulHom (f.comp (φ : H →ₐ[R] H')) (g.comp (φ : H →ₐ[R] H')) := by
  ext x
  have h : Algebra.TensorProduct.map (φ : H →ₐ[R] H') (φ : H →ₐ[R] H')
      (Coalgebra.comul (R := R) x) = Coalgebra.comul (R := R) (φ x) :=
    LinearMap.congr_fun (CoalgHomClass.map_comp_comul φ) x
  have k := productMap_comp_map f g (φ : H →ₐ[R] H') (Coalgebra.comul (R := R) x)
  rw [h] at k
  exact k

lemma oneHom_comp (φ : H →ₐc[R] H') :
    (oneHom (R := R) (S := S)).comp (φ : H →ₐ[R] H') = oneHom := by
  ext x
  exact congrArg (algebraMap R S) (CoalgHomClass.counit_comp_apply φ x)

/-- A map of Hopf algebras `H → H'` induces a homomorphism `Spec H' (S) → Spec H (S)`. -/
noncomputable def pull (φ : H →ₐc[R] H') : Pts R H' S →* Pts R H S where
  toFun f := f.toAlgHom.comp (φ : H →ₐ[R] H')
  map_one' := oneHom_comp φ
  map_mul' f g := mulHom_comp f.toAlgHom g.toAlgHom φ

theorem pull_comp (ψ : H' →ₐc[R] H'') (φ : H →ₐc[R] H') (f : Pts R H'' S) :
    pull (ψ.comp φ) f = pull φ (pull ψ f) := rfl

end MathlibExt.AffineGroupPoints.Pts

/-- The function rings of the double and triple overlaps of a cover, with the restrictions. -/
structure CechCover (R : Type*) [CommRing R] (I : Type*) where
  /-- Functions on `U i ∩ U j`. -/
  S₂ : I → I → Type*
  /-- Functions on `U i ∩ U j ∩ U k`. -/
  S₃ : I → I → I → Type*
  [ring₂ : ∀ i j, CommRing (S₂ i j)]
  [ring₃ : ∀ i j k, CommRing (S₃ i j k)]
  [alg₂ : ∀ i j, Algebra R (S₂ i j)]
  [alg₃ : ∀ i j k, Algebra R (S₃ i j k)]
  /-- Restriction from `U i ∩ U j`. -/
  r₁₂ : ∀ i j k, S₂ i j →ₐ[R] S₃ i j k
  /-- Restriction from `U j ∩ U k`. -/
  r₂₃ : ∀ i j k, S₂ j k →ₐ[R] S₃ i j k
  /-- Restriction from `U i ∩ U k`. -/
  r₁₃ : ∀ i j k, S₂ i k →ₐ[R] S₃ i j k

attribute [instance] CechCover.ring₂ CechCover.ring₃ CechCover.alg₂ CechCover.alg₃

section Twisted

variable {R : Type*} [CommRing R] {I : Type*} {A A' E : Type*} [CommRing A] [HopfAlgebra R A]
  [CommRing A'] [HopfAlgebra R A'] [CommRing E] [HopfAlgebra R E]

/-- Transition functions in `Spec A` that form a cocycle up to a twist in `Spec E`. -/
@[ext] structure TwistedCocycle (d : A →ₐc[R] E) (U : CechCover R I) where
  /-- The transition functions. -/
  g : ∀ i j, Pts R A (U.S₂ i j)
  /-- The twist. -/
  e : ∀ i j k, Pts R E (U.S₃ i j k)
  /-- `g` is a cocycle up to the twist. -/
  twisted : ∀ i j k, Pts.map (U.r₁₂ i j k) (g i j) * Pts.map (U.r₂₃ i j k) (g j k) =
    Pts.pull d (e i j k) * Pts.map (U.r₁₃ i j k) (g i k)

/-- Push a twisted cocycle forward along a homomorphism of groups `Spec A → Spec A'`. -/
noncomputable def TwistedCocycle.push {d : A →ₐc[R] E} {U : CechCover R I}
    (z : TwistedCocycle d U) (φ : A' →ₐc[R] A) : TwistedCocycle (d.comp φ) U where
  g i j := Pts.pull φ (z.g i j)
  e := z.e
  twisted i j k := by
    have h := congrArg (Pts.pull φ) (z.twisted i j k)
    rw [map_mul, map_mul] at h
    exact h

/-- Two maps into `Spec A` that agree induce the same twisted cocycle from `z`. -/
theorem TwistedCocycle.pull_eq {d : A →ₐc[R] E} {U : CechCover R I} (z : TwistedCocycle d U)
    {φ ψ : A' →ₐc[R] A} (h : φ = ψ) (a b : I) : Pts.pull φ (z.g a b) = Pts.pull ψ (z.g a b) := by
  rw [h]

end Twisted

namespace TangentAlgebra

variable {R : Type u} [CommRing R]

/-- The composite `Tⁿ⁺¹(A) → A` of augmentations, dual to the zero section `G → Tⁿ⁺¹G`. -/
noncomputable def toBase (A : CommHopf.{u, v} R) (n : ℕ) :
    (tangentComonad R).iter A (n + 1) ⟶ A :=
  (CosimplicialIdentities.const (X := fun n => op ((tangentComonad R).iter A (n + 1)))
    (fun n i => ((tangentComonad R).face A (n + 1) i).op)
    ((tangentComonad R).face A 0 0).op n).unop

theorem face_toBase (A : CommHopf.{u, v} R) (n i : ℕ) (hi : i ≤ n + 1) :
    (tangentComonad R).face A (n + 1) i ≫ toBase A n = toBase A (n + 1) :=
  congrArg Quiver.Hom.unop ((tangentGroup_cosimplicial R A).const_coface _
    (tangentGroup_coaugmentation R A) n i hi)

theorem degen_toBase (A : CommHopf.{u, v} R) (n j : ℕ) (hj : j ≤ n) :
    (tangentComonad R).degen A n j ≫ toBase A (n + 1) = toBase A n :=
  congrArg Quiver.Hom.unop ((tangentGroup_cosimplicial R A).const_codegen _
    (tangentGroup_coaugmentation R A) n j hj)

/-- **Twisted cocycles lift to the cosimplicial tangent group.** Every twisted cocycle `z` with
transition functions in `G = Spec A` extends to twisted cocycles `zₙ` with transition functions in
`Tⁿ⁺¹G` and the same twist, such that every coface carries `zₙ` to `zₙ₊₁` and every codegeneracy
carries `zₙ₊₁` to `zₙ`. The transition functions of `zₙ`, and its homomorphism from `Spec E`, are
the images of those of `z` under the zero section `toBase A n`. -/
theorem exists_cosimplicial_lift (A : CommHopf.{u, v} R) {E : Type*} [CommRing E]
    [HopfAlgebra R E] (d : A.carrier →ₐc[R] E) {I : Type*} (U : CechCover R I)
    (z : TwistedCocycle d U) :
    ∃ (dn : ∀ n, ((tangentComonad R).iter A (n + 1)).carrier →ₐc[R] E)
      (zn : ∀ n, TwistedCocycle (dn n) U),
      (∀ n, dn n = BialgHom.comp d (toBase A n)) ∧
      (∀ n a b, (zn n).g a b = Pts.pull (toBase A n) (z.g a b)) ∧
      (∀ n, (zn n).e = z.e) ∧
      (∀ n i, i ≤ n + 1 →
        BialgHom.comp (dn n) ((tangentComonad R).face A (n + 1) i) = dn (n + 1) ∧
        ∀ a b, Pts.pull ((tangentComonad R).face A (n + 1) i) ((zn n).g a b) =
          (zn (n + 1)).g a b) ∧
      (∀ n j, j ≤ n →
        BialgHom.comp (dn (n + 1)) ((tangentComonad R).degen A n j) = dn n ∧
        ∀ a b, Pts.pull ((tangentComonad R).degen A n j) ((zn (n + 1)).g a b) =
          (zn n).g a b) := by
  refine ⟨fun n => d.comp (toBase A n), fun n => z.push (toBase A n), fun _ => rfl,
    fun _ _ _ => rfl, fun _ => rfl, fun n i hi => ⟨?_, fun a b => ?_⟩, fun n j hj => ⟨?_, fun a b => ?_⟩⟩
  · exact congrArg (BialgHom.comp d) (face_toBase A n i hi)
  · exact z.pull_eq (face_toBase A n i hi) a b
  · exact congrArg (BialgHom.comp d) (degen_toBase A n j hj)
  · exact z.pull_eq (degen_toBase A n j hj) a b

section Unique

variable {A : Type v} [CommRing A] [HopfAlgebra R A] {S : Type*} [CommRing S] [Algebra R S]

/-- An algebra map on `T(A)` that agrees after `r_{T(A)}` and after `T(r)` factors through the
augmentation `r`: a tangent vector equal to its own image under both zero sections is zero. -/
theorem factors_of_coface_eq (f : TangentAlgebra R A →ₐ[R] S)
    (h : f.comp (retr R) = f.comp (map (retr R))) :
    f = (f.comp (incl R)).comp (retr R) := by
  refine hom_ext (fun a => ?_) (fun a => ?_)
  · simp
  · have k := DFunLike.congr_fun h (incl R (diff R a))
    simpa using k

end Unique

/-- **The strict lift is unique.** A sequence of points `gₙ ∈ Tⁿ⁺¹G(S)` that every coface carries
to the next one is the image under the zero sections of exactly one point of `G(S)`. -/
theorem existsUnique_const (A : CommHopf.{u, v} R) {S : Type*} [CommRing S] [Algebra R S]
    (g : ∀ n, Pts R ((tangentComonad R).iter A (n + 1)).carrier S)
    (hg : ∀ n i, i ≤ n + 1 → Pts.pull ((tangentComonad R).face A (n + 1) i) (g n) = g (n + 1)) :
    ∃! x : Pts R A.carrier S, ∀ n, g n = Pts.pull (toBase A n) x := by
  have h0 : (g 0).toAlgHom.comp (retr R) = (g 0).toAlgHom.comp (map (retr R)) :=
    (hg 0 0 (Nat.zero_le _)).trans (hg 0 1 le_rfl).symm
  have hx := factors_of_coface_eq (A := A.carrier) (g 0).toAlgHom h0
  refine ⟨((g 0).toAlgHom.comp (incl R) : A.carrier →ₐ[R] S), fun n => ?_, fun y hy => ?_⟩
  · induction n with
    | zero => exact hx
    | succ n ih =>
      rw [← hg n 0 (Nat.zero_le _), ih]
      rfl
  · have h1 : (g 0).toAlgHom = y.toAlgHom.comp (retr R) := hy 0
    refine AlgHom.ext fun a => ?_
    exact (congrArg y.toAlgHom (retr_incl (R := R) a)).symm.trans
      (DFunLike.congr_fun h1 (incl R a)).symm

end TangentAlgebra
