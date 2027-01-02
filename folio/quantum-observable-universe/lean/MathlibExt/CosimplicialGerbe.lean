/-
Copyright (c) 2027 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Monad.Basic
import MathlibExt.CosimplicialTwistedCocycle
import MathlibExt.CrossedGroupoidEquivalence

/-!
# Gerbes lift along the iterates of a monad

Let `M` be a monad on a category `𝒮`, for example `S ↦ S[ε]` on algebras, whose `n`-th iterate adds
`n` tangent directions. Let `𝒢` be a functor from `𝒮` to crossed groupoids, and let
`K : Δ ⥤ 𝒮` be the functions on the overlaps of a cover. A gerbe for `𝒢` on the cover is a
descent datum `(x, g, a)` in the cosimplicial crossed groupoid `K ⋙ 𝒢`, in Yekutieli's sense.

* `Monad.cosimplicialIdentities`: the iterates `Mⁿ⁺¹`, with cofaces `Mⁱ(η)` and codegeneracies `Mʲ(μ)`.
* `CrossedGroupoid.levels_cosimplicial`: so the levels `K ⋙ Mⁿ⁺¹ ⋙ 𝒢` form a cosimplicial object whose maps are
  morphisms of crossed groupoids: they respect composition, the feedback and the twisting.
* `CrossedGroupoid.exists_cosimplicial_lift`: every descent datum at level `0` extends to all levels,
  carried strictly to one another by every coface and codegeneracy.
* `CrossedGroupoid.existsUnique_lift`: if `M` has an augmentation `ρ : M ⟶ 𝟭` with `ρ η = 1`, such as
  `ε ↦ 0`, descent data that all cofaces carry strictly to one another come from exactly one at level `0`.

* `CrossedGroupoid.exists_cosimplicial_lift_of_gauge`: the same up to a prescribed gauge transformation at level `0`.
* `Comonad.iterAut`: for a comonad, an automorphism `g` of `X` acts on the iterates `Gⁿ X`, compatibly with products
  and with every face and degeneracy. This is the version in which the transition maps are automorphisms of the levels.

-- Ref: [yekutieli2014-descent] A. Yekutieli, *Combinatorial descent data for gerbes*, Section 1
-/

set_option autoImplicit false

open CategoryTheory

universe u v u₁ v₁ u₂ v₂ w₂ u₃ v₃

/-- A functor carries the cosimplicial identities to the cosimplicial identities. -/
theorem CosimplicialIdentities.map {𝒞 : Type u} [Category.{v} 𝒞] {𝒟 : Type u₁} [Category.{v₁} 𝒟] {X : ℕ → 𝒞}
    {δ : ∀ n : ℕ, ℕ → (X n ⟶ X (n + 1))} {σ : ∀ n : ℕ, ℕ → (X (n + 1) ⟶ X n)}
    (h : CosimplicialIdentities X δ σ) (F : 𝒞 ⥤ 𝒟) :
    CosimplicialIdentities (fun n => F.obj (X n)) (fun n i => F.map (δ n i)) (fun n j => F.map (σ n j)) where
  coface_coface n i j hi hj := by rw [← F.map_comp, ← F.map_comp, h.coface_coface n i j hi hj]
  codegen_codegen n i j hi hj := by rw [← F.map_comp, ← F.map_comp, h.codegen_codegen n i j hi hj]
  codegen_coface_of_le n i j hi hj := by rw [← F.map_comp, ← F.map_comp, h.codegen_coface_of_le n i j hi hj]
  codegen_coface_self n j hj := by rw [← F.map_comp, h.codegen_coface_self n j hj, F.map_id]
  codegen_coface_succ n j hj := by rw [← F.map_comp, h.codegen_coface_succ n j hj, F.map_id]
  codegen_coface_of_ge n i j hi hj := by rw [← F.map_comp, ← F.map_comp, h.codegen_coface_of_ge n i j hi hj]

namespace CategoryTheory.Monad

variable {𝒮 : Type u} [Category.{v} 𝒮] (M : Monad 𝒮)

/-- The iterates `Mⁿ`. -/
def iter : ℕ → 𝒮 ⥤ 𝒮
  | 0 => 𝟭 𝒮
  | n + 1 => iter n ⋙ M.toFunctor

/-- The coface `δⁱ = Mⁱ(η) : Mⁿ ⟶ Mⁿ⁺¹`, for `i ≤ n`. -/
def coface : (n i : ℕ) → (M.iter n ⟶ M.iter (n + 1))
  | n, 0 => { app := fun S => M.η.app ((M.iter n).obj S), naturality := fun _ _ f => M.η.naturality ((M.iter n).map f) }
  | 0, _ + 1 => { app := fun S => M.η.app S, naturality := fun _ _ f => M.η.naturality f }
  | n + 1, i + 1 => Functor.whiskerRight (coface n i) M.toFunctor

/-- The codegeneracy `σʲ = Mʲ(μ) : Mⁿ⁺² ⟶ Mⁿ⁺¹`, for `j ≤ n`. -/
def codegen : (n j : ℕ) → (M.iter (n + 2) ⟶ M.iter (n + 1))
  | n, 0 => { app := fun S => M.μ.app ((M.iter n).obj S), naturality := fun _ _ f => M.μ.naturality ((M.iter n).map f) }
  | 0, _ + 1 => { app := fun S => M.μ.app S, naturality := fun _ _ f => M.μ.naturality f }
  | n + 1, j + 1 => Functor.whiskerRight (codegen n j) M.toFunctor

variable {M}

theorem coface_coface (n i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) :
    M.coface n i ≫ M.coface (n + 1) (j + 1) = M.coface n j ≫ M.coface (n + 1) i := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 0 := by omega
    ext S; exact (M.η.naturality ((M.coface 0 0).app S)).symm
  | succ n ih =>
    rcases i with _ | i
    · ext S; exact (M.η.naturality ((M.coface (n + 1) j).app S)).symm
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    exact (Functor.whiskerRight_comp _ _ _).symm.trans
      ((congrArg (fun t => Functor.whiskerRight t M.toFunctor) (ih i j (by omega) (by omega))).trans
        (Functor.whiskerRight_comp _ _ _))

theorem coface_codegen_of_le (n i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) :
    M.coface (n + 2) i ≫ M.codegen (n + 1) (j + 1) = M.codegen n j ≫ M.coface (n + 1) i := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 0 := by omega
    ext S; exact (M.η.naturality ((M.codegen 0 0).app S)).symm
  | succ n ih =>
    rcases i with _ | i
    · ext S; exact (M.η.naturality ((M.codegen (n + 1) j).app S)).symm
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    exact (Functor.whiskerRight_comp _ _ _).symm.trans
      ((congrArg (fun t => Functor.whiskerRight t M.toFunctor) (ih i j (by omega) (by omega))).trans
        (Functor.whiskerRight_comp _ _ _))

theorem coface_codegen_self (n j : ℕ) (hj : j ≤ n) : M.coface (n + 1) j ≫ M.codegen n j = 𝟙 _ := by
  induction n generalizing j with
  | zero =>
    obtain rfl : j = 0 := by omega
    ext S; exact M.left_unit _
  | succ n ih =>
    rcases j with _ | j
    · ext S; exact M.left_unit _
    exact (Functor.whiskerRight_comp _ _ _).symm.trans
      ((congrArg (fun t => Functor.whiskerRight t M.toFunctor) (ih j (by omega))).trans (Functor.whiskerRight_id' _))

theorem coface_codegen_succ (n j : ℕ) (hj : j ≤ n) : M.coface (n + 1) (j + 1) ≫ M.codegen n j = 𝟙 _ := by
  induction n generalizing j with
  | zero =>
    obtain rfl : j = 0 := by omega
    ext S; exact M.right_unit _
  | succ n ih =>
    rcases j with _ | j
    · ext S; exact M.right_unit _
    exact (Functor.whiskerRight_comp _ _ _).symm.trans
      ((congrArg (fun t => Functor.whiskerRight t M.toFunctor) (ih j (by omega))).trans (Functor.whiskerRight_id' _))

theorem coface_codegen_of_ge (n i j : ℕ) (hij : j ≤ i) (hi : i ≤ n) :
    M.coface (n + 2) (i + 2) ≫ M.codegen (n + 1) j = M.codegen n j ≫ M.coface (n + 1) (i + 1) := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : i = 0 := by omega
    obtain rfl : j = 0 := by omega
    ext S; exact M.μ.naturality ((M.coface 0 0).app S)
  | succ n ih =>
    rcases j with _ | j
    · ext S; exact M.μ.naturality ((M.coface (n + 1) i).app S)
    obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    exact (Functor.whiskerRight_comp _ _ _).symm.trans
      ((congrArg (fun t => Functor.whiskerRight t M.toFunctor) (ih i j (by omega) (by omega))).trans
        (Functor.whiskerRight_comp _ _ _))

theorem codegen_codegen (n i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) :
    M.codegen (n + 1) i ≫ M.codegen n j = M.codegen (n + 1) (j + 1) ≫ M.codegen n i := by
  induction n generalizing i j with
  | zero =>
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 0 := by omega
    ext S; exact (M.assoc _).symm
  | succ n ih =>
    rcases i with _ | i
    · rcases j with _ | j
      · ext S; exact (M.assoc _).symm
      · ext S; exact (M.μ.naturality ((M.codegen n j).app S)).symm
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    exact (Functor.whiskerRight_comp _ _ _).symm.trans
      ((congrArg (fun t => Functor.whiskerRight t M.toFunctor) (ih i j (by omega) (by omega))).trans
        (Functor.whiskerRight_comp _ _ _))

/-- **The iterates of a monad are cosimplicial**, as functors. -/
theorem cosimplicialIdentities (M : Monad 𝒮) :
    CosimplicialIdentities (fun n => M.iter (n + 1)) (fun n i => M.coface (n + 1) i) (fun n j => M.codegen n j) where
  coface_coface n i j hij hj := coface_coface (n + 1) i j hij hj
  codegen_codegen n i j hij hj := codegen_codegen n i j hij hj
  codegen_coface_of_le n i j hij hj := coface_codegen_of_le n i j hij hj
  codegen_coface_self n j hj := coface_codegen_self n j hj
  codegen_coface_succ n j hj := coface_codegen_succ n j hj
  codegen_coface_of_ge n i j hij hi := coface_codegen_of_ge n i j hij hi

/-- The constant map `𝟭 ⟶ Mⁿ⁺¹`. -/
def const (M : Monad 𝒮) (n : ℕ) : M.iter 0 ⟶ M.iter (n + 1) :=
  CosimplicialIdentities.const (X := fun n => M.iter (n + 1)) (fun n i => M.coface (n + 1) i) (M.coface 0 0) n

theorem const_coface (n i : ℕ) (hi : i ≤ n + 1) : M.const n ≫ M.coface (n + 1) i = M.const (n + 1) :=
  M.cosimplicialIdentities.const_coface _ (coface_coface 0 0 0 le_rfl le_rfl).symm n i hi

theorem const_codegen (n j : ℕ) (hj : j ≤ n) : M.const (n + 1) ≫ M.codegen n j = M.const n :=
  M.cosimplicialIdentities.const_codegen _ (coface_coface 0 0 0 le_rfl le_rfl).symm n j hj

/-- **Strictly compatible elements are constant.** Let `ρ : M ⟶ 𝟭` satisfy `ρ η = 1`. Let `P` be a
functor of endofunctors with values in sets, written out as `P` on objects and `m` on maps. Elements
`xₙ ∈ P(Mⁿ⁺¹)` that every coface carries to the next one come from exactly one element of `P(𝟭)`. -/
theorem existsUnique_const (ρ : M.toFunctor ⟶ 𝟭 𝒮) (hρ : ∀ S, M.η.app S ≫ ρ.app S = 𝟙 S)
    (P : (𝒮 ⥤ 𝒮) → Type u₁) (m : ∀ {N N' : 𝒮 ⥤ 𝒮}, (N ⟶ N') → P N → P N')
    (m_id : ∀ (N : 𝒮 ⥤ 𝒮) (y : P N), m (𝟙 N) y = y)
    (m_comp : ∀ {N N' N'' : 𝒮 ⥤ 𝒮} (f : N ⟶ N') (g : N' ⟶ N'') (y : P N), m (f ≫ g) y = m g (m f y))
    (x : ∀ n, P (M.iter (n + 1))) (hx : ∀ n i, i ≤ n + 1 → m (M.coface (n + 1) i) (x n) = x (n + 1)) :
    ∃! y : P (M.iter 0), ∀ n, x n = m (M.const n) y := by
  let r₁ : M.iter 1 ⟶ M.iter 0 := { app := fun S => ρ.app S, naturality := fun _ _ f => ρ.naturality f }
  let r₂ : M.iter 2 ⟶ M.iter 1 :=
    { app := fun S => ρ.app (M.obj S), naturality := fun _ _ f => ρ.naturality (M.map f) }
  have e₀ : M.coface 1 0 ≫ r₂ = 𝟙 _ := by ext S; exact hρ _
  have e₁ : M.coface 1 1 ≫ r₂ = r₁ ≫ M.coface 0 0 := by ext S; exact ρ.naturality (M.η.app S)
  have e₂ : M.coface 0 0 ≫ r₁ = 𝟙 _ := by ext S; exact hρ _
  have key : m (M.coface 0 0) (m r₁ (x 0)) = x 0 := by
    have h : m (M.coface 1 0) (x 0) = m (M.coface 1 1) (x 0) :=
      (hx 0 0 (Nat.zero_le _)).trans (hx 0 1 le_rfl).symm
    calc m (M.coface 0 0) (m r₁ (x 0)) = m (M.coface 1 1 ≫ r₂) (x 0) := by rw [e₁, m_comp]
      _ = m (M.coface 1 0 ≫ r₂) (x 0) := by rw [m_comp, m_comp, h]
      _ = x 0 := by rw [e₀, m_id]
  refine ⟨m r₁ (x 0), fun n => ?_, fun y hy => ?_⟩
  · induction n with
    | zero => exact key.symm
    | succ n ih => rw [← const_coface n 0 (Nat.zero_le _), m_comp, ← ih, hx n 0 (Nat.zero_le _)]
  · rw [hy 0]
    exact ((m_comp (M.coface 0 0) r₁ y).symm.trans (by rw [e₂, m_id])).symm

end CategoryTheory.Monad

namespace CategoryTheory.Comonad

variable {𝒞 : Type u} [Category.{v} 𝒞] (G : Comonad 𝒞) {X Y Z : 𝒞}

/-- The map `Gⁿ(f) : Gⁿ X ⟶ Gⁿ Y`. -/
def iterMap (f : X ⟶ Y) : ∀ n, G.iter X n ⟶ G.iter Y n
  | 0 => f
  | n + 1 => G.map (iterMap f n)

theorem iterMap_id (n : ℕ) : G.iterMap (𝟙 X) n = 𝟙 _ := by
  induction n with
  | zero => rfl
  | succ n ih => exact (congrArg G.map ih).trans (G.map_id _)

theorem iterMap_comp (f : X ⟶ Y) (g : Y ⟶ Z) (n : ℕ) : G.iterMap (f ≫ g) n = G.iterMap f n ≫ G.iterMap g n := by
  induction n with
  | zero => rfl
  | succ n ih => exact (congrArg G.map ih).trans (G.map_comp _ _)

/-- Every face commutes with the maps `Gⁿ(f)`. -/
theorem iterMap_face (f : X ⟶ Y) (n i : ℕ) (hi : i ≤ n) :
    G.iterMap f (n + 1) ≫ G.face Y n i = G.face X n i ≫ G.iterMap f n := by
  induction n generalizing i with
  | zero =>
    obtain rfl : i = 0 := by omega
    exact G.ε.naturality f
  | succ n ih =>
    rcases i with _ | i
    · exact G.ε.naturality (G.iterMap f (n + 1))
    exact (G.map_comp _ _).symm.trans ((congrArg G.map (ih i (by omega))).trans (G.map_comp _ _))

/-- Every degeneracy commutes with the maps `Gⁿ(f)`. -/
theorem iterMap_degen (f : X ⟶ Y) (n j : ℕ) (hj : j ≤ n) :
    G.iterMap f (n + 1) ≫ G.degen Y n j = G.degen X n j ≫ G.iterMap f (n + 2) := by
  induction n generalizing j with
  | zero =>
    obtain rfl : j = 0 := by omega
    exact G.δ.naturality f
  | succ n ih =>
    rcases j with _ | j
    · exact G.δ.naturality (G.iterMap f (n + 1))
    exact (G.map_comp _ _).symm.trans ((congrArg G.map (ih j (by omega))).trans (G.map_comp _ _))

/-- **Automorphisms of `X` act on all iterates**: `g ↦ Gⁿ(g)` is a homomorphism of groups. -/
def iterAut (X : 𝒞) (n : ℕ) : Aut X →* Aut (G.iter X n) where
  toFun g := .of ⟨G.iterMap g.asIso.hom n, G.iterMap g.asIso.inv n, by rw [← iterMap_comp, g.asIso.hom_inv_id, iterMap_id],
    by rw [← iterMap_comp, g.asIso.inv_hom_id, iterMap_id]⟩
  map_one' := Aut.ext (Iso.ext (G.iterMap_id n))
  map_mul' g h := Aut.ext (Iso.ext (G.iterMap_comp h.asIso.hom g.asIso.hom n))

/-- **Twisted cocycles of automorphisms lift with the same twist.** Let `g₁₂ g₂₃ = ∂(e) g₁₃` in `Aut X`, with `e` in a
group `B`. Then the same relation holds for `Gⁿ(g)` in `Aut (Gⁿ X)`, with the same `e`, at every level; and every
face and degeneracy commutes with the automorphisms `Gⁿ(g)`. -/
theorem iterAut_twisted {B : Type u₁} [Group B] (bd : B →* Aut X) (g₁₂ g₂₃ g₁₃ : Aut X) (e : B)
    (h : g₁₂ * g₂₃ = bd e * g₁₃) :
    (∀ n, G.iterAut X n g₁₂ * G.iterAut X n g₂₃ = (G.iterAut X n).comp bd e * G.iterAut X n g₁₃) ∧
    (∀ (g : Aut X) (n i : ℕ), i ≤ n →
      (G.iterAut X (n + 1) g).asIso.hom ≫ G.face X n i = G.face X n i ≫ (G.iterAut X n g).asIso.hom) ∧
    ∀ (g : Aut X) (n j : ℕ), j ≤ n →
      (G.iterAut X (n + 1) g).asIso.hom ≫ G.degen X n j = G.degen X n j ≫ (G.iterAut X (n + 2) g).asIso.hom :=
  ⟨fun n => by rw [← map_mul, h, map_mul]; rfl, fun g n i hi => G.iterMap_face g.asIso.hom n i hi,
    fun g n j hj => G.iterMap_degen g.asIso.hom n j hj⟩

end CategoryTheory.Comonad

namespace MathlibExt.CrossedGroupoid

section Functorial

variable {J : Type u₁} [Category.{v₁} J] {F : Faces J} {G H K : J ⥤ CrossedGroupoid.{u₂, v₂, w₂}}

theorem descMap_id (d : Descent F G) : descMap (𝟙 G) d = d := by
  refine Descent.ext rfl (heq_of_eq ?_) (heq_of_eq rfl)
  show 𝟙 _ ≫ d.g ≫ 𝟙 _ = d.g
  rw [Category.id_comp, Category.comp_id]

theorem descMap_comp (Φ : G ⟶ H) (Ψ : H ⟶ K) (d : Descent F G) :
    descMap (Φ ≫ Ψ) d = descMap Ψ (descMap Φ d) :=
  Descent.ext rfl
    (heq_of_eq (Hom.arr_arr _ (app_pt Φ F.v₀ d.x) (app_pt Φ F.v₁ d.x) _ rfl (app_pt Ψ F.v₀ _) (app_pt Ψ F.v₁ _)
      (app_pt (Φ ≫ Ψ) F.v₀ d.x) (app_pt (Φ ≫ Ψ) F.v₁ d.x) d.g).symm)
    (heq_of_eq (Hom.cel_cel _ (app_pt Φ F.p₀ d.x) _ rfl (app_pt Ψ F.p₀ _) (app_pt (Φ ≫ Ψ) F.p₀ d.x) d.a).symm)

end Functorial

variable {𝒮 : Type u} [Category.{v} 𝒮] {J : Type u₁} [Category.{v₁} J]

/-- `N ↦ K ⋙ N ⋙ 𝒢`: the diagram of crossed groupoids on the overlaps `K`, after the endofunctor `N`. -/
def levels (𝒢 : 𝒮 ⥤ CrossedGroupoid.{u₂, v₂, w₂}) (K : J ⥤ 𝒮) : (𝒮 ⥤ 𝒮) ⥤ (J ⥤ CrossedGroupoid.{u₂, v₂, w₂}) :=
  (Functor.whiskeringRight 𝒮 𝒮 _).obj 𝒢 ⋙ (Functor.whiskeringLeft J 𝒮 _).obj K

variable (M : Monad 𝒮) (𝒢 : 𝒮 ⥤ CrossedGroupoid.{u₂, v₂, w₂}) (K : J ⥤ 𝒮)

/-- **The levels form a cosimplicial object**, whose maps are morphisms of diagrams of crossed groupoids. -/
theorem levels_cosimplicial :
    CosimplicialIdentities (fun n => (levels 𝒢 K).obj (M.iter (n + 1)))
      (fun n i => (levels 𝒢 K).map (M.coface (n + 1) i)) (fun n j => (levels 𝒢 K).map (M.codegen n j)) :=
  M.cosimplicialIdentities.map _

/-- **Descent data lift to all levels.** The descent datum `d` of a gerbe extends to descent data `dₙ` with
values in `𝒢(Mⁿ⁺¹ -)`, the images of `d` under the constant maps. Every coface carries `dₙ` to
`dₙ₊₁`, and every codegeneracy carries `dₙ₊₁` to `dₙ`. -/
theorem exists_cosimplicial_lift {F : Faces J} (d : Descent F ((levels 𝒢 K).obj (M.iter 0))) :
    ∃ dn : ∀ n, Descent F ((levels 𝒢 K).obj (M.iter (n + 1))),
      dn 0 = descMap ((levels 𝒢 K).map (M.coface 0 0)) d ∧
      (∀ n i, i ≤ n + 1 → descMap ((levels 𝒢 K).map (M.coface (n + 1) i)) (dn n) = dn (n + 1)) ∧
      ∀ n j, j ≤ n → descMap ((levels 𝒢 K).map (M.codegen n j)) (dn (n + 1)) = dn n := by
  refine ⟨fun n => descMap ((levels 𝒢 K).map (M.const n)) d, rfl, fun n i hi => ?_, fun n j hj => ?_⟩
  · rw [← descMap_comp, ← Functor.map_comp, Monad.const_coface n i hi]
  · rw [← descMap_comp, ← Functor.map_comp, Monad.const_codegen n j hj]

/-- **The lift with a prescribed comparison at level `0`.** Let `(f, c)` be a gauge transformation of `d` at level `0`,
for example `(𝟙, a)` with `a` comparing the transition maps of the two lowest levels. Then there are strictly compatible
`dₙ` such that `d₀` is the image of the transformed datum, and the image of `(f, c)` carries the image of `d` to `d₀`. -/
theorem exists_cosimplicial_lift_of_gauge {F : Faces J} (d : Descent F ((levels 𝒢 K).obj (M.iter 0))) {y}
    (f : d.x ⟶ y) (c : (((levels 𝒢 K).obj (M.iter 0)).obj F.o₁).two (pt ((levels 𝒢 K).obj (M.iter 0)) F.v₀ d.x)) :
    ∃ dn : ∀ n, Descent F ((levels 𝒢 K).obj (M.iter (n + 1))),
      dn 0 = descMap ((levels 𝒢 K).map (M.coface 0 0)) (transport d f c) ∧
      IsGauge (descMap ((levels 𝒢 K).map (M.coface 0 0)) d)
        (descMap ((levels 𝒢 K).map (M.coface 0 0)) (transport d f c))
        (Hom.arr (((levels 𝒢 K).map (M.coface 0 0)).app F.o₀) rfl rfl f) (nc ((levels 𝒢 K).map (M.coface 0 0)) c) ∧
      (∀ n i, i ≤ n + 1 → descMap ((levels 𝒢 K).map (M.coface (n + 1) i)) (dn n) = dn (n + 1)) ∧
      ∀ n j, j ≤ n → descMap ((levels 𝒢 K).map (M.codegen n j)) (dn (n + 1)) = dn n := by
  obtain ⟨dn, h₀, h⟩ := exists_cosimplicial_lift M 𝒢 K (transport d f c)
  have hg : IsGauge d (transport d f c) f c := ⟨rfl, rfl⟩
  exact ⟨dn, h₀, hg.map _, h⟩

/-- **The strict lift is unique.** Let `ρ : M ⟶ 𝟭` satisfy `ρ η = 1`. Descent data `dₙ` that every coface
carries to the next one are the constant images of exactly one descent datum at level `0`. -/
theorem existsUnique_lift {M : Monad 𝒮} (ρ : M.toFunctor ⟶ 𝟭 𝒮) (hρ : ∀ S, M.η.app S ≫ ρ.app S = 𝟙 S) {F : Faces J}
    (dn : ∀ n, Descent F ((levels 𝒢 K).obj (M.iter (n + 1))))
    (h : ∀ n i, i ≤ n + 1 → descMap ((levels 𝒢 K).map (M.coface (n + 1) i)) (dn n) = dn (n + 1)) :
    ∃! d : Descent F ((levels 𝒢 K).obj (M.iter 0)), ∀ n, dn n = descMap ((levels 𝒢 K).map (M.const n)) d :=
  Monad.existsUnique_const ρ hρ (fun N => Descent F ((levels 𝒢 K).obj N)) (fun f => descMap ((levels 𝒢 K).map f))
    (fun N y => by rw [(levels 𝒢 K).map_id, descMap_id])
    (fun f g y => by rw [(levels 𝒢 K).map_comp, descMap_comp]) dn h

end MathlibExt.CrossedGroupoid
