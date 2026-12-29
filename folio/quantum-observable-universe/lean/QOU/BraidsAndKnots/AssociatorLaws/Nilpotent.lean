import QOU.BraidsAndKnots.AssociatorLaws.Hexagon
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.RingTheory.Nilpotent.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Nilpotent infinitesimal braidings

Bean `qou-tnz5`. The deformation of `Hexagon.lean` needs a family of admissible arguments
(`AdmFamily`). This file produces one in the classical situation, where the infinitesimal braiding
is nilpotent.

* `nonResonant_of_isNilpotent`: in a ring in which every positive integer is invertible, every
  nilpotent element is non-resonant. The operator `X ↦ kX + XA − AX` is an invertible scalar plus a
  nilpotent operator that commutes with it, hence it is invertible.
* `NilIdeal`: a two-sided ideal of morphisms, stable under tensoring with objects, whose
  endomorphisms are nilpotent. If `t` lies in such an ideal, the ideal is an admissible family.
* `NilIdeal.ofNilpotent`, `InfBraiding.scale`: for a nilpotent scalar `ħ`, the multiples of `ħ`
  form such an ideal, and `ħ t` is an infinitesimal braiding for every infinitesimal braiding `t`.
  This is Drinfeld's formal parameter, truncated at a finite order.

Base ring (§7c): an arbitrary commutative ring for `ofNilpotent` and `scale`, none elsewhere.
Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.KZ.FuchsianFormal

/-- Nilpotent elements are non-resonant when the positive integers are invertible. -/
theorem nonResonant_of_isNilpotent {R : Type w} [Ring R] (hR : ∀ k : ℕ, 0 < k → IsUnit (k : R))
    {A : R} (hA : IsNilpotent A) : NonResonant A := by
  intro k hk
  let P : AddMonoid.End R := AddMonoidHom.mulRight A
  let L : AddMonoid.End R := AddMonoidHom.mulLeft A
  let K : AddMonoid.End R := AddMonoidHom.mulLeft (k : R)
  have mA : ∀ (f g : AddMonoid.End R) (x : R), (f * g) x = f (g x) := fun _ _ _ => rfl
  have hc : Commute P L := by
    refine AddMonoidHom.ext fun x => ?_; exact mul_assoc A x A
  obtain ⟨n, hn⟩ := hA
  have pL : ∀ (m : ℕ) (x : R), (L ^ m) x = A ^ m * x := by
    intro m
    induction m with
    | zero => intro x; simp
    | succ m ih =>
      intro x
      rw [pow_succ, mA, ih, pow_succ, mul_assoc]; rfl
  have pP : ∀ (m : ℕ) (x : R), (P ^ m) x = x * A ^ m := by
    intro m
    induction m with
    | zero => intro x; simp
    | succ m ih =>
      intro x
      rw [pow_succ, mA, ih, pow_succ', ← mul_assoc]; rfl
  have hl : IsNilpotent L := ⟨n, by refine AddMonoidHom.ext fun x => ?_; rw [pL, hn, zero_mul]; rfl⟩
  have hr : IsNilpotent P := ⟨n, by refine AddMonoidHom.ext fun x => ?_; rw [pP, hn, mul_zero]; rfl⟩
  have hu : IsUnit K := by
    obtain ⟨u, hu⟩ := hR k hk
    refine ⟨⟨K, AddMonoidHom.mulLeft (↑u⁻¹ : R), ?_, ?_⟩, rfl⟩
    · refine AddMonoidHom.ext fun x => ?_
      change (k : R) * (↑u⁻¹ * x) = x; rw [← hu, Units.mul_inv_cancel_left]
    · refine AddMonoidHom.ext fun x => ?_
      change (↑u⁻¹ : R) * ((k : R) * x) = x; rw [← hu, Units.inv_mul_cancel_left]
  have hK : Commute (P - L) K := by
    refine AddMonoidHom.ext fun x => ?_
    change (k : R) * x * A - A * ((k : R) * x) = (k : R) * (x * A - A * x)
    rw [mul_sub, mul_assoc, ← mul_assoc A, ← (Nat.cast_commute k A).eq, mul_assoc]
  obtain ⟨u, hu'⟩ := (hc.isNilpotent_sub hr hl).isUnit_add_left_of_commute hu hK
  have e : ∀ x, indicial A k x = (u : AddMonoid.End R) x := by
    intro x
    rw [hu']
    change (k : R) * x - (A * x - x * A) = (k : R) * x + (x * A - A * x)
    abel
  constructor
  · intro x y h
    rw [e, e] at h
    have := congrArg (↑u⁻¹ : AddMonoid.End R) h
    rwa [← mA, ← mA, u.inv_mul] at this
  · intro y
    refine ⟨(↑u⁻¹ : AddMonoid.End R) y, ?_⟩
    rw [e, ← mA, u.mul_inv]; rfl

section Ideal

variable (C : Type u) [Category.{v} C] [Preadditive C] [MonoidalCategory C]

/-- A **nilpotent tensor ideal**: an ideal of morphisms, stable under tensoring with objects, all
of whose endomorphisms are nilpotent. -/
structure NilIdeal where
  /-- The morphisms `X ⟶ Y` in the ideal. -/
  J : ∀ X Y : C, AddSubgroup (X ⟶ Y)
  /-- Stability under precomposition. -/
  comp_left : ∀ {X Y Z : C} (f : X ⟶ Y) {g : Y ⟶ Z}, g ∈ J Y Z → f ≫ g ∈ J X Z
  /-- Stability under postcomposition. -/
  comp_right : ∀ {X Y Z : C} {f : X ⟶ Y} (g : Y ⟶ Z), f ∈ J X Y → f ≫ g ∈ J X Z
  /-- Stability under tensoring on the right. -/
  whisker_right : ∀ {X Y : C} (Z : C) {f : X ⟶ Y}, f ∈ J X Y → f ▷ Z ∈ J (X ⊗ Z) (Y ⊗ Z)
  /-- Stability under tensoring on the left. -/
  whisker_left : ∀ (W : C) {X Y : C} {f : X ⟶ Y}, f ∈ J X Y → W ◁ f ∈ J (W ⊗ X) (W ⊗ Y)
  /-- The endomorphisms in the ideal are nilpotent. -/
  nil : ∀ {X : C} {f : X ⟶ X}, f ∈ J X X → IsNilpotent (End.of f)

variable {C}

/-- The zero ideal. -/
def NilIdeal.zero [MonoidalPreadditive C] : NilIdeal C where
  J _ _ := ⊥
  comp_left f g h := by rw [AddSubgroup.mem_bot] at *; rw [h, Limits.comp_zero]
  comp_right g h := by rw [AddSubgroup.mem_bot] at *; rw [h, Limits.zero_comp]
  whisker_right Z f h := by rw [AddSubgroup.mem_bot] at *; rw [h]; simp
  whisker_left W _ _ f h := by rw [AddSubgroup.mem_bot] at *; rw [h]; simp
  nil h := by rw [AddSubgroup.mem_bot] at h; subst h; exact IsNilpotent.zero

variable [MonoidalPreadditive C] [SymmetricCategory C]

/-- If the infinitesimal braiding lies in a nilpotent tensor ideal, and the associator admits
nilpotent arguments, the endomorphisms in the ideal are an admissible family. -/
def AdmFamily.ofNilIdeal (Ψ : CatAssociator C) (I : InfBraiding C) (N : NilIdeal C)
    (ht : ∀ X Y : C, (I.t X Y).asHom ∈ N.J (X ⊗ Y) (X ⊗ Y))
    (adm : ∀ {X : C} {A : End X}, IsNilpotent A → Ψ.Adm (X := X) A)
    (joint : ∀ {X Y : C} {A : End X} {B : End Y}, IsNilpotent A → IsNilpotent B →
      Ψ.Joint A B) : AdmFamily Ψ I where
  S X := (N.J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl)
  adm h := adm (N.nil h)
  joint h h' := joint (N.nil h) (N.nil h')
  t_mem := ht
  right_mem Z _ h := N.whisker_right Z h
  left_mem W _ _ h := N.whisker_left W h
  assoc_mem h := N.comp_left _ (N.comp_right _ h)

end Ideal

section Parameter

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

variable (C) in
/-- The multiples of a nilpotent scalar form a nilpotent tensor ideal. -/
def NilIdeal.ofNilpotent (h : R) (hh : IsNilpotent h) : NilIdeal C where
  J X Y :=
    { carrier := {f | ∃ g : X ⟶ Y, f = h • g}
      add_mem' := by rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩; exact ⟨a + b, (smul_add _ _ _).symm⟩
      zero_mem' := ⟨0, (smul_zero _).symm⟩
      neg_mem' := by rintro _ ⟨a, rfl⟩; exact ⟨-a, (smul_neg _ _).symm⟩ }
  comp_left f _ := by rintro ⟨a, rfl⟩; exact ⟨f ≫ a, Linear.comp_smul _ _ _ _ _ _⟩
  comp_right g := by rintro ⟨a, rfl⟩; exact ⟨a ≫ g, Linear.smul_comp _ _ _ _ _ _⟩
  whisker_right Z _ := by rintro ⟨a, rfl⟩; exact ⟨a ▷ Z, MonoidalLinear.smul_whiskerRight _ _ _⟩
  whisker_left W _ _ _ := by rintro ⟨a, rfl⟩; exact ⟨W ◁ a, MonoidalLinear.whiskerLeft_smul _ _ _⟩
  nil := by
    rintro X _ ⟨a, rfl⟩
    obtain ⟨n, hn⟩ := hh
    refine ⟨n, ?_⟩
    have p : ∀ m : ℕ, End.of (h • a) ^ m = h ^ m • End.of a ^ m := by
      intro m
      induction m with
      | zero => simp
      | succ m ih =>
        rw [pow_succ, ih, pow_succ, pow_succ]
        refine End.ext ?_
        change (h • a) ≫ (h ^ m • (End.of a ^ m).asHom) = (h ^ m * h) • (a ≫ (End.of a ^ m).asHom)
        rw [Linear.smul_comp, Linear.comp_smul, smul_smul, mul_comm]
    rw [p, hn, zero_smul]

/-- A scalar multiple of an infinitesimal braiding is an infinitesimal braiding. -/
def InfBraiding.scale [SymmetricCategory C] (h : R) (I : InfBraiding C) : InfBraiding C where
  t X Y := h • I.t X Y
  natural f g := by
    change _ ≫ (h • _) = (h • _) ≫ _
    rw [Linear.comp_smul, Linear.smul_comp]
    exact congrArg (h • ·) (I.natural f g)
  symm X Y := by
    refine End.ext ?_
    change _ ≫ (h • _) ≫ _ = h • _
    rw [Linear.smul_comp, Linear.comp_smul]
    exact congrArg (fun f => h • End.asHom f) (I.symm X Y)
  tensor_left X Y Z := by
    have e := I.tensor_left X Y Z
    refine End.ext ?_
    change h • (I.t (X ⊗ Y) Z).asHom =
      _ ≫ (Y ◁ (h • _)) ≫ _ + _ ≫ (X ◁ (h • _)) ≫ _
    simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, ← smul_add]
    exact congrArg (fun f => h • End.asHom f) e

theorem InfBraiding.scale_mem [SymmetricCategory C] (h : R) (hh : IsNilpotent h)
    (I : InfBraiding C) (X Y : C) :
    ((I.scale h).t X Y).asHom ∈ (NilIdeal.ofNilpotent C h hh).J (X ⊗ Y) (X ⊗ Y) := ⟨(I.t X Y).asHom, rfl⟩

end Parameter

end QOU.KZ.AssociatorLaws
