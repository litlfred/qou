/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Monad.Basic
import MathlibExt.TangentComonad

/-!
# The iterated tangent algebras satisfy the simplicial identities

For a commutative Hopf algebra `A` over a commutative ring, put `Xₙ = Tⁿ⁺¹(A)`, augmented to
`X₋₁ = A`. The faces are `dᵢ = Tⁱ(r)` and the degeneracies `sⱼ = Tʲ(lift₂)`, where `r` is the
augmentation and `lift₂` the comultiplication of the tangent comonad. All of them are maps of
bialgebras, and they satisfy every simplicial identity. This holds for the iterates of any comonad
(`CategoryTheory.Comonad.face_face`, `degen_face_of_le`, `degen_face_self`, `degen_face_succ`,
`degen_face_of_ge`, `degen_degen`), and `TangentAlgebra.tangentComonad` is a comonad on
commutative Hopf algebras whose iterates are the levels of the tower. Dually, for `A = 𝒪(G)`
the iterated tangent groups form a cosimplicial group, with zero sections as cofaces and the
addition of tangent vectors `T²X → TX` as codegeneracies.

Indices are natural numbers with the range as a hypothesis; outside the range the maps are junk
values. The identities are stated in this explicit form; they are not assembled into Mathlib's
`SimplicialObject`.
-/

open TensorProduct Coalgebra

universe u v

namespace TangentAlgebra

section Functor

variable {R : Type u} {A B C : Type v} [CommRing R] [CommRing A] [HopfAlgebra R A]
  [CommRing B] [HopfAlgebra R B] [CommRing C] [HopfAlgebra R C]

lemma map_map_incl₂ (f : A →ₐ[R] B) (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (map f) (map f) (incl₂ R A t) =
      incl₂ R B (Algebra.TensorProduct.map f f t) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma map_map_diff₂ (f : A →ₐ[R] B) (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (map f) (map f) (diff₂ R A t) =
      diff₂ R B (Algebra.TensorProduct.map f f t) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma comul_bialgHom (f : A →ₐc[R] B) (a : A) :
    Algebra.TensorProduct.map (f : A →ₐ[R] B) (f : A →ₐ[R] B) (comul (R := R) a) =
      comul (R := R) (f a) :=
  LinearMap.congr_fun (CoalgHomClass.map_comp_comul f) a

lemma comul_map_incl (f : A →ₐc[R] B) (a : A) :
    comul (R := R) (map (f : A →ₐ[R] B) (incl R a)) = incl₂ R B (comul (f a)) :=
  (congrArg _ (map_incl (f : A →ₐ[R] B) a)).trans (comul_incl _)

lemma comul_map_diff (f : A →ₐc[R] B) (a : A) :
    comul (R := R) (map (f : A →ₐ[R] B) (diff R a)) = diff₂ R B (comul (f a)) :=
  (congrArg _ (map_diff (f : A →ₐ[R] B) a)).trans (comul_diff _)

/-- **`T` preserves maps of Hopf algebras.** -/
noncomputable def mapHom (f : A →ₐc[R] B) : TangentAlgebra R A →ₐc[R] TangentAlgebra R B :=
  BialgHom.ofAlgHom (map (f : A →ₐ[R] B))
    (by
      refine hom_ext (fun a => ?_) (fun a => ?_)
      · change counit (R := R) (map (f : A →ₐ[R] B) (incl R a)) = counit (R := R) (incl R a)
        rw [map_incl, counit_incl, counit_incl]
        exact CoalgHomClass.counit_comp_apply f a
      · change counit (R := R) (map (f : A →ₐ[R] B) (diff R a)) = counit (R := R) (diff R a)
        rw [map_diff, counit_diff, counit_diff])
    (by
      refine hom_ext (fun a => ?_) (fun a => ?_)
      · exact (congrArg _ (comul_incl a)).trans ((map_map_incl₂ _ _).trans
          ((congrArg _ (comul_bialgHom f a)).trans (comul_map_incl f a).symm))
      · exact (congrArg _ (comul_diff a)).trans ((map_map_diff₂ _ _).trans
          ((congrArg _ (comul_bialgHom f a)).trans (comul_map_diff f a).symm)))

lemma mapHom_apply (f : A →ₐc[R] B) (x : TangentAlgebra R A) :
    mapHom f x = map (f : A →ₐ[R] B) x := rfl

theorem mapHom_id : mapHom (BialgHom.id R A) = BialgHom.id R (TangentAlgebra R A) := by
  ext x
  exact DFunLike.congr_fun (map_id (R := R) (A := A)) x

theorem mapHom_comp (g : B →ₐc[R] C) (f : A →ₐc[R] B) :
    mapHom (g.comp f) = (mapHom g).comp (mapHom f) := by
  ext x
  exact DFunLike.congr_fun (map_comp (g : B →ₐ[R] C) (f : A →ₐ[R] B)) x

theorem retrHom_comp_mapHom (f : A →ₐc[R] B) :
    (retrHom R B).comp (mapHom f) = f.comp (retrHom R A) := by
  ext x
  exact DFunLike.congr_fun (retr_natural (f : A →ₐ[R] B)) x

theorem mapHom_comp_lift₂Hom (f : A →ₐc[R] B) :
    (mapHom (mapHom f)).comp (lift₂Hom R A) = (lift₂Hom R B).comp (mapHom f) := by
  ext x
  exact DFunLike.congr_fun (lift₂_natural (f : A →ₐ[R] B)) x

theorem retrHom_comp_lift₂Hom :
    (retrHom R _).comp (lift₂Hom R A) = BialgHom.id R (TangentAlgebra R A) := by
  ext x
  exact DFunLike.congr_fun (retr_comp_lift₂ (R := R) (A := A)) x

theorem mapHom_retrHom_comp_lift₂Hom :
    (mapHom (retrHom R A)).comp (lift₂Hom R A) = BialgHom.id R (TangentAlgebra R A) := by
  ext x
  exact DFunLike.congr_fun (map_retr_comp_lift₂ (R := R) (A := A)) x

theorem lift₂Hom_coassoc : (mapHom (lift₂Hom R A)).comp (lift₂Hom R A) =
    (lift₂Hom R (TangentAlgebra R A)).comp (lift₂Hom R A) := by
  ext x
  exact DFunLike.congr_fun (lift₂_coassoc (R := R) (A := A)) x

end Functor

end TangentAlgebra

/-! ### The simplicial identities of a comonad -/

namespace CategoryTheory.Comonad

open CategoryTheory

variable {𝒞 : Type u} [Category.{v} 𝒞] (G : Comonad 𝒞) (X : 𝒞)

/-- The iterates `Gⁿ X`. -/
def iter : ℕ → 𝒞
  | 0 => X
  | n + 1 => G.obj (iter n)

/-- The face `dᵢ = Gⁱ(ε) : Gⁿ⁺¹ X ⟶ Gⁿ X`, for `i ≤ n`. -/
def face : (n i : ℕ) → (G.iter X (n + 1) ⟶ G.iter X n)
  | n, 0 => G.ε.app (G.iter X n)
  | 0, _ + 1 => G.ε.app (G.iter X 0)
  | n + 1, i + 1 => G.map (face n i)

/-- The degeneracy `sⱼ = Gʲ(δ) : Gⁿ⁺¹ X ⟶ Gⁿ⁺² X`, for `j ≤ n`. -/
def degen : (n j : ℕ) → (G.iter X (n + 1) ⟶ G.iter X (n + 2))
  | n, 0 => G.δ.app (G.iter X n)
  | 0, _ + 1 => G.δ.app (G.iter X 0)
  | n + 1, j + 1 => G.map (degen n j)

variable {G X}

/-- `dᵢ dⱼ₊₁ = dⱼ dᵢ` for `i ≤ j`, in the order of functions. -/
theorem face_face (n i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) :
    G.face X (n + 1) (j + 1) ≫ G.face X n i = G.face X (n + 1) i ≫ G.face X n j := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 0 := by omega
    exact G.ε.naturality (G.face X 0 0)
  | succ n ih =>
    rcases i with _ | i
    · exact G.ε.naturality (G.face X (n + 1) j)
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    exact (G.map_comp _ _).symm.trans
      ((congrArg G.map (ih i j (by omega) (by omega))).trans (G.map_comp _ _))

/-- `dᵢ sⱼ₊₁ = sⱼ dᵢ` for `i ≤ j`. -/
theorem degen_face_of_le (n i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) :
    G.degen X (n + 1) (j + 1) ≫ G.face X (n + 2) i = G.face X (n + 1) i ≫ G.degen X n j := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 0 := by omega
    exact G.ε.naturality (G.degen X 0 0)
  | succ n ih =>
    rcases i with _ | i
    · exact G.ε.naturality (G.degen X (n + 1) j)
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    exact (G.map_comp _ _).symm.trans
      ((congrArg G.map (ih i j (by omega) (by omega))).trans (G.map_comp _ _))

/-- `dⱼ sⱼ = id`. -/
theorem degen_face_self (n j : ℕ) (hj : j ≤ n) :
    G.degen X n j ≫ G.face X (n + 1) j = 𝟙 _ := by
  induction n generalizing j with
  | zero =>
    obtain rfl : j = 0 := by omega
    exact G.left_counit _
  | succ n ih =>
    rcases j with _ | j
    · exact G.left_counit _
    exact (G.map_comp _ _).symm.trans
      ((congrArg G.map (ih j (by omega))).trans (G.map_id _))

/-- `dⱼ₊₁ sⱼ = id`. -/
theorem degen_face_succ (n j : ℕ) (hj : j ≤ n) :
    G.degen X n j ≫ G.face X (n + 1) (j + 1) = 𝟙 _ := by
  induction n generalizing j with
  | zero =>
    obtain rfl : j = 0 := by omega
    exact G.right_counit _
  | succ n ih =>
    rcases j with _ | j
    · exact G.right_counit _
    exact (G.map_comp _ _).symm.trans
      ((congrArg G.map (ih j (by omega))).trans (G.map_id _))

/-- `dᵢ₊₂ sⱼ = sⱼ dᵢ₊₁` for `j ≤ i`. -/
theorem degen_face_of_ge (n i j : ℕ) (hij : j ≤ i) (hi : i ≤ n) :
    G.degen X (n + 1) j ≫ G.face X (n + 2) (i + 2) =
      G.face X (n + 1) (i + 1) ≫ G.degen X n j := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : i = 0 := by omega
    obtain rfl : j = 0 := by omega
    exact (G.δ.naturality (G.face X 0 0)).symm
  | succ n ih =>
    rcases j with _ | j
    · exact (G.δ.naturality (G.face X (n + 1) i)).symm
    obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    exact (G.map_comp _ _).symm.trans
      ((congrArg G.map (ih i j (by omega) (by omega))).trans (G.map_comp _ _))

/-- `sᵢ sⱼ = sⱼ₊₁ sᵢ` for `i ≤ j`. -/
theorem degen_degen (n i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) :
    G.degen X n j ≫ G.degen X (n + 1) i = G.degen X n i ≫ G.degen X (n + 1) (j + 1) := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 0 := by omega
    exact (G.coassoc _).symm
  | succ n ih =>
    rcases i with _ | i
    · rcases j with _ | j
      · exact (G.coassoc _).symm
      · exact G.δ.naturality (G.degen X n j)
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    exact (G.map_comp _ _).symm.trans
      ((congrArg G.map (ih i j (by omega) (by omega))).trans (G.map_comp _ _))

end CategoryTheory.Comonad

/-! ### The tangent comonad on commutative Hopf algebras -/

namespace TangentAlgebra

open CategoryTheory

variable (R : Type u) [CommRing R]

/-- Commutative Hopf algebras over `R`, with bialgebra maps. -/
noncomputable instance : Category (CommHopf.{u, v} R) where
  Hom B C := B.carrier →ₐc[R] C.carrier
  id B := BialgHom.id R B.carrier
  comp f g := BialgHom.comp g f

/-- The tangent algebra as an endofunctor of commutative Hopf algebras. -/
noncomputable def tangentFunctor : CommHopf.{u, v} R ⥤ CommHopf.{u, v} R where
  obj B := B.tangent
  map f := mapHom f
  map_id _ := mapHom_id
  map_comp f g := mapHom_comp g f

/-- The counit `r` of the tangent comonad. -/
noncomputable def tangentCounit : tangentFunctor.{u, v} R ⟶ 𝟭 (CommHopf.{u, v} R) where
  app B := retrHom R B.carrier
  naturality B C f := retrHom_comp_mapHom (A := B.carrier) (B := C.carrier) f

/-- The comultiplication of the tangent comonad. -/
noncomputable def tangentComult :
    tangentFunctor.{u, v} R ⟶ tangentFunctor R ⋙ tangentFunctor R where
  app B := lift₂Hom R B.carrier
  naturality B C f := (mapHom_comp_lift₂Hom (A := B.carrier) (B := C.carrier) f).symm

lemma tangent_coassoc (B : CommHopf.{u, v} R) :
    (tangentComult R).app B ≫ (tangentFunctor R).map ((tangentComult R).app B) =
      (tangentComult R).app B ≫ (tangentComult R).app ((tangentFunctor R).obj B) := by
  refine BialgHom.ext fun x => ?_
  exact DFunLike.congr_fun (lift₂_coassoc (R := R) (A := B.carrier)) x

/-- **The tangent comonad on commutative Hopf algebras**: counit `r`, comultiplication
`d a ↦ d(ℓ a) + ℓ(d a)`. Its iterates on `A` are the levels of the brane tower. -/
noncomputable def tangentComonad : Comonad (CommHopf.{u, v} R) where
  toFunctor := tangentFunctor R
  ε := tangentCounit R
  δ := tangentComult R
  coassoc B := tangent_coassoc R B
  left_counit B := retrHom_comp_lift₂Hom (R := R) (A := B.carrier)
  right_counit B := mapHom_retrHom_comp_lift₂Hom (R := R) (A := B.carrier)

/-- The levels of the tower are the iterates of the comonad. -/
theorem tangentComonad_iter (A : CommHopf.{u, v} R) (n : ℕ) :
    (tangentComonad R).iter A n = tower A n := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg CommHopf.tangent ih

end TangentAlgebra
