/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.InformationTheory.AeonInheritance
import Mathlib.CategoryTheory.WithTerminal.Basic
import Mathlib.CategoryTheory.Functor.OfSequence
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects

/-!
# Adjacent aeons with unrelated boundary data

Two sequences of configurations run into one boundary object `*`. The degree-0 algebra is an object
`U ≠ 0` along both sequences, with zero transition maps, and it vanishes at `*`; it is continuous
there. In degree 1 the algebra is `A₀ ⊕ X` along the first sequence and `A₀ ⊕ X'` along the second,
and `X` at `*`.

* `aeon_ne`: the two sequences are two different aeons;
* `cone`: each has an approach to `*`, so the aeons are adjacent;
* `datum`: the boundary data of the two aeons are `X` and `X'`, which are arbitrary;
* `continuous_one`: for `X' = X` the degree-1 algebra is continuous, and the data agree.

So the inheritance identity CCC-2 does not follow from the shared boundary object
(`inheritance_fails`), and the continuity hypothesis of `QOU.AeonInheritance.inheritance` is
needed.
-/

set_option autoImplicit false

namespace QOU.AeonInheritance.Sharp

open CategoryTheory CategoryTheory.Limits

universe v u

/-- The configurations: two sequences and one common boundary object. -/
abbrev Chart := WithTerminal (ℕ ⊕ ℕ)

/-- The two sequences. -/
def side : Bool → ℕ ⥤ ℕ ⊕ ℕ
  | true => Sum.inl_ ℕ ℕ
  | false => Sum.inr_ ℕ ℕ

variable {D : Type u} [Category.{v} D] [Preadditive D] [HasZeroObject D] [HasBinaryBiproducts D]

open ZeroObject

/-- The object `U` along a sequence, with zero transition maps. -/
noncomputable def fade (U : D) : ℕ ⥤ D :=
  Functor.ofSequence (X := fun _ => U) fun _ => 0

/-- The degree-0 algebra: `U` with zero transition maps, and zero at the boundary. -/
noncomputable def A₀ (U : D) : Chart ⥤ D :=
  WithTerminal.lift (Z := (0 : D)) ((fade U).sum' (fade U)) (fun _ => 0)
    fun _ _ _ => (isZero_zero D).eq_of_tgt _ _

/-- The degree-1 quotient: `X` along the first sequence and at the boundary, `X'` along the
second. -/
noncomputable def Q (X X' : D) (f : X' ⟶ X) : Chart ⥤ D :=
  WithTerminal.lift (Z := X) (((Functor.const ℕ).obj X).sum' ((Functor.const ℕ).obj X'))
    (fun | .inl _ => 𝟙 X | .inr _ => f)
    (by
      rintro (a | a) (b | b) g
      · exact Category.id_comp _
      · cases g
      · cases g
      · exact Category.id_comp _)

/-- The degree-1 algebra `A₀ ⊕ Q`. -/
noncomputable def A₁ (U X X' : D) (f : X' ⟶ X) : Chart ⥤ D where
  obj c := (A₀ U).obj c ⊞ (Q X X' f).obj c
  map g := biprod.map ((A₀ U).map g) ((Q X X' f).map g)

/-- The inclusion of degree 0. -/
noncomputable def incl (U X X' : D) (f : X' ⟶ X) : A₀ U ⟶ A₁ U X X' f where
  app _ := biprod.inl
  naturality _ _ _ := (biprod.inl_map _ _).symm

/-- The quotient of the tower. -/
noncomputable def quot (U X X' : D) (f : X' ⟶ X) : JetQuotient (incl U X X' f) where
  Q := Q X X' f
  p := { app := fun _ => biprod.snd, naturality := fun _ _ _ => biprod.map_snd _ _ }
  zero _ := biprod.inl_snd
  isCokernel _ := biprod.isCokernelInlCokernelFork _ _

variable {U : D} (hU : ¬IsZero U)

omit [HasBinaryBiproducts D] in
include hU in
theorem obs (b : Bool) (n : ℕ) :
    observable (A₀ U) (WithTerminal.incl.obj ((side b).obj n)) := by
  cases b <;> exact fun h => hU h

/-- The sequences inside the observable subcategory. -/
noncomputable def diag (b : Bool) : ℕ ⥤ (observable (A₀ U)).FullSubcategory :=
  (observable (A₀ U)).lift (side b ⋙ WithTerminal.incl) (obs hU b)

/-- The two aeons. -/
noncomputable def aeon (b : Bool) : Aeon (A₀ U) := Quotient.mk _ ((diag hU b).obj 0)

/-- The boundary object. -/
abbrev bd : Chart := WithTerminal.star

/-- A configuration that receives a whole sequence is the boundary object. -/
theorem pt_eq (b : Bool) (s : Cocone (side b ⋙ WithTerminal.incl)) : s.pt = bd := by
  obtain ⟨pt, ι⟩ := s
  rcases pt with (m | m) | _
  · cases b
    · exact PEmpty.elim (ι.app 0)
    · have g : ULift (m + 1 ⟶ m) := ι.app (m + 1)
      exact absurd g.down.le (Nat.not_succ_le_self m)
  · cases b
    · have g : ULift (m + 1 ⟶ m) := ι.app (m + 1)
      exact absurd g.down.le (Nat.not_succ_le_self m)
    · exact PEmpty.elim (ι.app 0)
  · rfl

/-- The maps to the boundary object exhibit it as the limit configuration of each sequence. -/
def isColimit (b : Bool) : IsColimit (Cocone.mk (F := side b ⋙ WithTerminal.incl) bd
    { app := fun _ => WithTerminal.starTerminal.from _ }) :=
  have T : ∀ s : Cocone (side b ⋙ WithTerminal.incl), IsTerminal s.pt := fun s =>
    (pt_eq b s).symm ▸ WithTerminal.starTerminal
  { desc := fun s => (T s).from _
    fac := fun s _ => (T s).hom_ext _ _
    uniq := fun s _ _ => (T s).hom_ext _ _ }

/-- **Each sequence is an approach at the boundary object.** -/
noncomputable def cone (b : Bool) : Approach (A₀ U) (aeon hU b) bd where
  J := ℕ
  diag := diag hU b
  mem n := (Quotient.sound (Zigzag.of_hom ((diag hU b).map (homOfLE (Nat.zero_le n))))).symm
  ι := { app := fun _ => WithTerminal.starTerminal.from _ }
  isColimit := isColimit b
  horizon := (isZero_zero D : IsZero (0 : D))

omit [HasBinaryBiproducts D] in
/-- **The two sequences are different aeons.** -/
theorem aeon_ne : aeon hU true ≠ aeon hU false := by
  let s : (observable (A₀ U)).FullSubcategory → Bool := fun c =>
    match c.obj with
    | .of (.inl _) => true
    | _ => false
  have inv : ∀ c d, Zag c d → s c = s d := by
    have key : ∀ c d : (observable (A₀ U)).FullSubcategory, (c ⟶ d) → s c = s d := by
      rintro ⟨c, hc⟩ ⟨d, hd⟩ g
      rcases c with (c | c) | _
      · rcases d with (d | d) | _
        · rfl
        · exact PEmpty.elim g
        · exact (hd (isZero_zero D)).elim
      · rcases d with (d | d) | _
        · exact PEmpty.elim g
        · rfl
        · rfl
      · exact (hc (isZero_zero D)).elim
    rintro c d (⟨⟨g⟩⟩ | ⟨⟨g⟩⟩)
    · exact key c d g
    · exact (key d c g).symm
  intro h
  have z : Zigzag ((diag hU true).obj 0) ((diag hU false).obj 0) := Quotient.exact h
  have : ∀ c d, Zigzag c d → s c = s d := fun c d z => by
    induction z with
    | refl => rfl
    | tail _ h ih => exact ih.trans (inv _ _ h)
  exact Bool.noConfusion (this _ _ z)

/-- A step along an approach. -/
def up (b : Bool) {n m : ℕ} (h : n ≤ m) :
    Quiver.Hom (V := (cone hU b).J) n m := (homOfLE h : n ⟶ m)

omit [HasBinaryBiproducts D] in
/-- **The degree-0 algebra is continuous along both approaches.** -/
theorem continuous_zero (b : Bool) : (cone hU b).Preserves (A₀ U) := by
  have z : ∀ n : ℕ, ((cone hU b).F ⋙ A₀ U).map (up hU b (Nat.le_succ n)) = 0 := fun n => by
    have := Functor.ofSequence_map_homOfLE_succ (X := fun _ => U) (fun _ => 0) n
    cases b <;> exact this
  have dead : ∀ (s : Cocone ((cone hU b).F ⋙ A₀ U)) (n : ℕ), s.ι.app n = 0 := fun s n => by
    rw [← s.w (up hU b (Nat.le_succ n)), z, zero_comp]
  exact preservesColimit_of_preserves_colimit_cocone (cone hU b).isColimit
    { desc := fun _ => 0
      fac := fun s n => by rw [dead s n]; exact comp_zero
      uniq := fun s m _ => (isZero_zero D).eq_of_src _ _ }

/-- The boundary datum of each aeon. -/
noncomputable def datum (X X' : D) (f : X' ⟶ X) (b : Bool) :
    Cocone ((cone hU b).F ⋙ (quot U X X' f).Q) where
  pt := match b with | true => X | false => X'
  ι := match b with
    | true => { app := fun _ => 𝟙 X, naturality := fun _ _ _ => rfl }
    | false => { app := fun _ => 𝟙 X', naturality := fun _ _ _ => rfl }

/-- **The boundary data are `X` and `X'`.** -/
noncomputable def isColimit_datum (X X' : D) (f : X' ⟶ X) (b : Bool) :
    IsColimit (datum hU X X' f b) := by
  cases b
  · exact
    { desc := fun s => s.ι.app (0 : ℕ)
      fac := fun s n => by
        have := s.w (j := (0 : ℕ)) (j' := n) (up hU _ (Nat.zero_le n))
        exact (Category.id_comp _).trans (this.symm.trans (Category.id_comp _))
      uniq := fun s m hm => (Category.id_comp _).symm.trans (hm (0 : ℕ)) }
  · exact
    { desc := fun s => s.ι.app (0 : ℕ)
      fac := fun s n => by
        have := s.w (j := (0 : ℕ)) (j' := n) (up hU _ (Nat.zero_le n))
        exact (Category.id_comp _).trans (this.symm.trans (Category.id_comp _))
      uniq := fun s m hm => (Category.id_comp _).symm.trans (hm (0 : ℕ)) }

/-- **A pointwise direct sum of two continuous functors is continuous.** -/
theorem preserves_sum {C : Type*} [Category C] {J : Type*} [Category J] {F : J ⥤ C} {c : Cocone F}
    (hc : IsColimit c) {P Q S : C ⥤ D} (l : P ⟶ S) (r : Q ⟶ S)
    (h : ∀ x, IsColimit (BinaryCofan.mk (l.app x) (r.app x))) [PreservesColimit F P]
    [PreservesColimit F Q] : PreservesColimit F S := by
  have hP := isColimitOfPreserves P hc
  have hQ := isColimitOfPreserves Q hc
  let sP : Cocone (F ⋙ S) → Cocone (F ⋙ P) :=
    (Cocones.precompose (Functor.whiskerLeft F l)).obj
  let sQ : Cocone (F ⋙ S) → Cocone (F ⋙ Q) :=
    (Cocones.precompose (Functor.whiskerLeft F r)).obj
  have dl : ∀ s, l.app c.pt ≫
      (h c.pt).desc (BinaryCofan.mk (hP.desc (sP s)) (hQ.desc (sQ s))) =
      hP.desc (sP s) := fun s => (h c.pt).fac _ ⟨WalkingPair.left⟩
  have dr : ∀ s, r.app c.pt ≫
      (h c.pt).desc (BinaryCofan.mk (hP.desc (sP s)) (hQ.desc (sQ s))) =
      hQ.desc (sQ s) := fun s => (h c.pt).fac _ ⟨WalkingPair.right⟩
  refine preservesColimit_of_preserves_colimit_cocone hc
    { desc := fun s => (h c.pt).desc (BinaryCofan.mk (hP.desc (sP s)) (hQ.desc (sQ s)))
      fac := fun s j => ?_
      uniq := fun s m hm => ?_ }
  · have f1 : P.map (c.ι.app j) ≫ hP.desc (sP s) = l.app (F.obj j) ≫ s.ι.app j := hP.fac (sP s) j
    have f2 : Q.map (c.ι.app j) ≫ hQ.desc (sQ s) = r.app (F.obj j) ≫ s.ι.app j := hQ.fac (sQ s) j
    refine BinaryCofan.IsColimit.hom_ext (h (F.obj j)) ?_ ?_
    · refine Eq.trans ?_ f1
      exact (l.naturality_assoc (c.ι.app j) _).symm.trans
        (congrArg (P.map (c.ι.app j) ≫ ·) (dl s))
    · refine Eq.trans ?_ f2
      exact (r.naturality_assoc (c.ι.app j) _).symm.trans
        (congrArg (Q.map (c.ι.app j) ≫ ·) (dr s))
  · refine BinaryCofan.IsColimit.hom_ext (h c.pt) ((hP.uniq (sP s) _ fun j => ?_).trans (dl s).symm)
      ((hQ.uniq (sQ s) _ fun j => ?_).trans (dr s).symm)
    · exact (l.naturality_assoc (c.ι.app j) m).trans (congrArg (l.app (F.obj j) ≫ ·) (hm j))
    · exact (r.naturality_assoc (c.ι.app j) m).trans (congrArg (r.app (F.obj j) ≫ ·) (hm j))

/-- **With `X' = X` the degree-1 algebra is continuous along both approaches**, so the hypotheses
of `QOU.AeonInheritance.inheritance` are met by two different aeons, with any boundary datum. -/
theorem continuous_one (X : D) (b : Bool) : (cone hU b).Preserves (A₁ U X X (𝟙 X)) := by
  have := continuous_zero hU b
  have hQ : (cone hU b).Preserves (Q X X (𝟙 X)) :=
    preservesColimit_of_preserves_colimit_cocone (cone hU b).isColimit
      (by
        cases b
        · exact (isColimit_datum hU X X (𝟙 X) false).ofIsoColimit
            (Cocones.ext (Iso.refl X) fun _ => Category.comp_id _)
        · exact (isColimit_datum hU X X (𝟙 X) true).ofIsoColimit
            (Cocones.ext (Iso.refl X) fun _ => Category.comp_id _))
  exact preserves_sum (cone hU b).isColimit (incl U X X (𝟙 X))
    { app := fun _ => biprod.inr, naturality := fun _ _ _ => (biprod.inr_map _ _).symm }
    fun x => BinaryBiproduct.isColimit _ _

include hU in
/-- **A shared boundary object does not force inheritance.** For any two objects `X` and `X'` there
are a chart, a brane tower and two different aeons with approaches to one common boundary object,
such that the boundary datum of the first is `X` and that of the second is `X'`. The degree-0
algebra is continuous along both approaches, and the degree-1 algebra at the boundary is `X`. -/
theorem inheritance_fails (X X' : D) :
    ∃ (C : Type) (_ : SmallCategory C) (A₀ A : C ⥤ D) (i : A₀ ⟶ A) (q : JetQuotient i)
      (𝒜 ℬ : Aeon A₀) (Y : C) (L : Approach.{0, 0} A₀ 𝒜 Y) (L' : Approach.{0, 0} A₀ ℬ Y)
      (t : Cocone (L.F ⋙ q.Q)) (t' : Cocone (L'.F ⋙ q.Q)),
      𝒜 ≠ ℬ ∧ (∀ c, Mono (i.app c)) ∧ L.Preserves A₀ ∧ L'.Preserves A₀ ∧
        Nonempty (A.obj Y ≅ X) ∧ Nonempty (IsColimit t) ∧ Nonempty (IsColimit t') ∧
        t.pt = X ∧ t'.pt = X' :=
  ⟨Chart, inferInstance, A₀ U, A₁ U X X' 0, incl U X X' 0, quot U X X' 0, aeon hU true,
    aeon hU false, bd, cone hU true, cone hU false, datum hU X X' 0 true, datum hU X X' 0 false,
    aeon_ne hU, fun _ => inferInstanceAs (Mono biprod.inl), continuous_zero hU true,
    continuous_zero hU false,
    (have := quotient_iso (quot U X X' 0) (cone hU true).horizon
     ⟨asIso ((quot U X X' 0).p.app bd)⟩),
    ⟨isColimit_datum hU X X' 0 true⟩, ⟨isColimit_datum hU X X' 0 false⟩, rfl, rfl⟩

include hU in
/-- **The statement of `prop:aeon-boundary-inheritance`.** (1) For two approaches to one boundary
object, along which the degree-`k` algebra is continuous, there is exactly one isomorphism of the
boundary data over the value at the boundary object, and that value is the degree-`k` algebra
itself. (2) Two adjacent different aeons satisfy the hypotheses, with any object `X` as datum.
(3) Without continuity the two data can be any two objects. -/
theorem aeon_boundary_inheritance :
    (∀ {C : Type u} [Category.{v} C] {A₀ A : C ⥤ D} {i : A₀ ⟶ A} {𝒜 ℬ : Aeon A₀} {Y : C}
      (L : Approach.{v, v} A₀ 𝒜 Y) (L' : Approach.{v, v} A₀ ℬ Y) (q : JetQuotient i)
      [L.Preserves A] [L'.Preserves A] {t : Cocone (L.F ⋙ q.Q)} (ht : IsColimit t)
      {t' : Cocone (L'.F ⋙ q.Q)} (ht' : IsColimit t'),
      IsIso (q.p.app Y) ∧ ∃! e : t.pt ≅ t'.pt,
        e.hom ≫ ht'.desc (q.Q.mapCocone L'.cocone) = ht.desc (q.Q.mapCocone L.cocone)) ∧
    (∀ X : D, aeon hU true ≠ aeon hU false ∧ ∀ b, (cone hU b).Preserves (A₁ U X X (𝟙 X)) ∧
      Nonempty ((A₁ U X X (𝟙 X)).obj bd ≅ X)) ∧
    ∀ X X' : D, ∃ (C : Type) (_ : SmallCategory C) (A₀ A : C ⥤ D) (i : A₀ ⟶ A)
      (q : JetQuotient i) (𝒜 ℬ : Aeon A₀) (Y : C) (L : Approach.{0, 0} A₀ 𝒜 Y)
      (L' : Approach.{0, 0} A₀ ℬ Y) (t : Cocone (L.F ⋙ q.Q)) (t' : Cocone (L'.F ⋙ q.Q)),
      𝒜 ≠ ℬ ∧ (∀ c, Mono (i.app c)) ∧ L.Preserves A₀ ∧ L'.Preserves A₀ ∧
        Nonempty (A.obj Y ≅ X) ∧ Nonempty (IsColimit t) ∧ Nonempty (IsColimit t') ∧
        t.pt = X ∧ t'.pt = X' :=
  ⟨fun L L' q _ _ _ ht _ ht' => ⟨quotient_iso q L.horizon, inheritance L L' q ht ht'⟩,
    fun X => ⟨aeon_ne hU, fun b => ⟨continuous_one hU X b,
      have := quotient_iso (quot U X X (𝟙 X)) (cone hU true).horizon
      ⟨asIso ((quot U X X (𝟙 X)).p.app bd)⟩⟩⟩,
    inheritance_fails hU⟩

end QOU.AeonInheritance.Sharp
