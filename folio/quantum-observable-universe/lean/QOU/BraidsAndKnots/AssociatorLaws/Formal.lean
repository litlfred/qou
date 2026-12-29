import QOU.BraidsAndKnots.AssociatorLaws.Nilpotent
import QOU.BraidsAndKnots.RationalAssociator.AssociatorInduction
import Mathlib.Algebra.Algebra.Hom.Rat

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Formal associators satisfy the associator laws

Bean `qou-tnz5`. A **formal associator** modulo words of length `N` is a noncommutative polynomial
`Φ(X, Y)` with rational coefficients, together with a polynomial `E(X)` in the role of the
exponential, satisfying the inversion law, the hexagon and the pentagon in the universal algebra
`U4 N` (`AssocU4 N E Φ`). This file shows that it is an associator in the sense of
`AssociatorLaws.lean`, on every class of `ℚ`-algebras with a family of additive groups whose
`N`-fold products vanish (`NilFamily`).

* `AssociatorOn.formal`: the associator. The domain of `E` and of `Φ` is the given family.
* `CatAssociator.formal`: the same on the endomorphism rings of a `ℚ`-linear monoidal category.
* `AdmFamily.formal`: a tensor ideal whose `N`-fold products vanish is an admissible family.
* `AssociatorOn.rev`: replacing the half-twist `e(A)` by `e(−A)` gives an associator again.

Four of the laws are not assumed of `Φ` and `E`, but follow from the pentagon and the hexagon.
The pentagon on the family with only `t₁₂, t₂₃, t₃₄` nonzero and commuting gives `Φ(A, B) = 1` for
commuting `A, B`; on the family with only `t₃₄` nonzero it gives `Φ(0, B) = 1`; on the family
`t₁₂ = A`, `t₂₃ = B`, `t₁₃ = −A − B`, `t₂₄ = z` it gives the central shift. The hexagon on a
commuting family gives `E(A + B) = E(A) E(B)`.

Base ring (§7c): `ℚ`-algebras; the coefficients of an associator are rational. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [furusho2010] Pentagon and hexagon equations, Ann. of Math. 171 (2010) 545–556
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open QOU.KZ.FuchsianFormal QOU.KZ.KZ4 QOU.BraidsAndKnots.RationalAssociator

section Evaluation

variable {R : Type u} [Ring R] [Algebra ℚ R] {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}

/-- The `N`-fold products of elements of `S` vanish. -/
def WordsVanish (N : ℕ) (S : AddSubgroup R) : Prop :=
  ∀ l : List R, l.length = N → (∀ a ∈ l, a ∈ S) → l.prod = 0

/-- Evaluation of `U4 N` at a four-strand family in `S`. -/
def evalFour {S : AddSubgroup R} (hS : WordsVanish N S) (s : Fin 6 → R) (hs : ∀ i, s i ∈ S)
    (h : DK4 (s 0) (s 1) (s 2) (s 3) (s 4) (s 5)) : U4 N →ₐ[ℚ] R :=
  lift N s h fun w hw => hS _ (by simpa using hw) (by simpa using fun i _ => hs i)

/-- The pentagon at a four-strand family in `S`. -/
theorem formal_pentagon (hΦ : AssocU4 N E Φ) {S : AddSubgroup R} (hS : WordsVanish N S)
    {a b c d f g : R} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S) (hf : f ∈ S)
    (hg : g ∈ S) (h : DK4 a b c d f g) : Pentagon Φ a b d f g := by
  let F := evalFour hS ![a, b, c, d, f, g] (by
    intro i; fin_cases i <;> assumption) h
  have hF : ∀ i, F (t N i) = ![a, b, c, d, f, g] i := lift_t N _ _ _
  have e := congrArg F hΦ.pent
  simp only [map_mul, map_eval, map_add, hF] at e
  exact e

omit [Algebra ℚ R] in
/-- A three-strand family is a four-strand family with `t₁₄ = t₂₄ = t₃₄ = 0`. -/
theorem dk4_of_dk3 {a b c : R} (h : DK3 a b c) : DK4 a b 0 c 0 0 := by
  obtain ⟨h1, h2, h3⟩ := h
  constructor <;> simp [h1, h2, h3]

/-- The hexagon at a three-strand family in `S`. -/
theorem formal_hexagon (hΦ : AssocU4 N E Φ) {S : AddSubgroup R} (hS : WordsVanish N S)
    {a b c : R} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (h : DK3 a b c) : Hexagon Φ E a b c := by
  let F := evalFour hS ![a, b, 0, c, 0, 0] (by
    intro i; fin_cases i <;> first | assumption | exact zero_mem S) (dk4_of_dk3 h)
  have hF : ∀ i, F (t N i) = ![a, b, 0, c, 0, 0] i := lift_t N _ _ _
  have e := congrArg F hΦ.hex
  simp only [map_mul, map_eval, map_add, map_zero, hF] at e
  exact e

/-- The inversion law on `S`. -/
theorem formal_inv (hΦ : AssocU4 N E Φ) {S : AddSubgroup R} (hS : WordsVanish N S)
    {a c : R} (ha : a ∈ S) (hc : c ∈ S) : eval a c Φ * eval c a Φ = 1 := by
  have h : DK3 a (-a - c) c := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show -a - c + c = -a by abel]; exact (Commute.refl a).neg_right
    · rw [show -a - c = -(a + c) by abel]; exact (Commute.refl _).neg_left
    · rw [show a + (-a - c) = -c by abel]; exact (Commute.refl c).neg_right
  let F := evalFour hS ![a, -a - c, 0, c, 0, 0] (by
    intro i
    fin_cases i <;> first
      | assumption
      | exact zero_mem S
      | exact sub_mem (neg_mem ha) hc) (dk4_of_dk3 h)
  have hF : ∀ i, F (t N i) = ![a, -a - c, 0, c, 0, 0] i := lift_t N _ _ _
  have e := congrArg F (hΦ.inv _ _ (t_mem_Fil_one 0) (t_mem_Fil_one 3))
  simp only [map_mul, map_eval, map_one, hF] at e
  exact e

/-- `Φ(a, b) = 1` for commuting `a, b`. -/
theorem formal_commute (hΦ : AssocU4 N E Φ) {S : AddSubgroup R} (hS : WordsVanish N S)
    {a b : R} (ha : a ∈ S) (hb : b ∈ S) (h : Commute a b) : eval a b Φ = 1 := by
  have z := zero_mem S
  have p := formal_pentagon hΦ hS ha z z z z hb (by constructor <;> simp [h])
  unfold Pentagon at p
  simp only [add_zero, zero_add] at p
  have u1 := formal_inv hΦ hS ha z
  have u2 := formal_inv hΦ hS z ha
  have v1 := formal_inv hΦ hS z hb
  have v2 := formal_inv hΦ hS hb z
  have hc : Commute (eval a 0 Φ) (eval 0 b Φ) := by
    refine commute_eval ?_ ?_ Φ
    · exact (commute_eval (Commute.zero_left a) h.symm Φ).symm
    · exact Commute.zero_left _
  rw [hc.eq] at p
  have p' := congrArg (fun x => eval b 0 Φ * x * eval 0 a Φ) p
  calc eval a b Φ = eval b 0 Φ * (eval 0 b Φ * eval a b Φ * eval a 0 Φ) * eval 0 a Φ := by
        rw [show eval b 0 Φ * (eval 0 b Φ * eval a b Φ * eval a 0 Φ) * eval 0 a Φ =
          (eval b 0 Φ * eval 0 b Φ) * eval a b Φ * (eval a 0 Φ * eval 0 a Φ) by noncomm_ring,
          v2, u1, one_mul, mul_one]
    _ = (eval b 0 Φ * eval 0 b Φ) * (eval a 0 Φ * eval 0 a Φ) := by rw [← p']; noncomm_ring
    _ = 1 := by rw [v2, u1, one_mul]

/-- The central shift on the right argument. -/
theorem formal_shift (hΦ : AssocU4 N E Φ) {S : AddSubgroup R} (hS : WordsVanish N S)
    {a b z : R} (ha : a ∈ S) (hb : b ∈ S) (hz : z ∈ S) (hza : Commute z a) (hzb : Commute z b) :
    eval a (b + z) Φ = eval a b Φ := by
  have o := zero_mem S
  have hc : Commute z (-a - b) := (hza.neg_right).sub_right hzb
  have e1 : -a - b + b = -a := by abel
  have e2 : a + (-a - b) = -b := by abel
  have e3 : Commute (-a - b) (a + b) := by
    rw [show -a - b = -(a + b) by abel]; exact (Commute.refl _).neg_left
  have ra : Commute a (-a) := (Commute.refl a).neg_right
  have rb : Commute b (-b) := (Commute.refl b).neg_right
  have p := formal_pentagon hΦ hS ha (sub_mem (neg_mem ha) hb) o hb hz o (by
    constructor <;>
      simp only [zero_add, add_zero, e1, e2, e3, ra, rb, hc.symm, hza, hzb, hza.symm, hzb.symm,
        Commute.zero_left, Commute.zero_right])
  unfold Pentagon at p
  rw [formal_commute hΦ hS (add_mem (sub_mem (neg_mem ha) hb) hb) o (Commute.zero_right _),
    formal_commute hΦ hS hb o (Commute.zero_right _), add_zero,
    e2,
    formal_commute hΦ hS (neg_mem hb) hz hzb.symm.neg_left] at p
  simpa using p

/-- `E` is multiplicative on commuting elements of `S`. -/
theorem formal_add (hΦ : AssocU4 N E Φ) {S : AddSubgroup R} (hS : WordsVanish N S)
    {a b : R} (ha : a ∈ S) (hb : b ∈ S) (h : Commute a b) :
    eval (a + b) 0 E = eval a 0 E * eval b 0 E := by
  have o := zero_mem S
  have p := formal_hexagon hΦ hS o ha hb ⟨by simp, by simpa using h, by simpa using h.symm⟩
  unfold Hexagon at p
  rw [formal_commute hΦ hS ha o (Commute.zero_right _), formal_commute hΦ hS hb ha h.symm,
    formal_commute hΦ hS o hb (Commute.zero_left _)] at p
  simpa using p

theorem eval_zero_zero (p : FreeAlgebra ℚ (Fin 2)) :
    eval (0 : R) 0 p = algebraMap ℚ R (FreeAlgebra.algebraMapInv p) := by
  have h : eval (0 : R) 0 = (Algebra.ofId ℚ R).comp FreeAlgebra.algebraMapInv := by
    apply FreeAlgebra.hom_ext
    funext i
    fin_cases i <;> simp [eval, FreeAlgebra.algebraMapInv]
  exact congrArg (fun f : FreeAlgebra ℚ (Fin 2) →ₐ[ℚ] R => f p) h

end Evaluation

/-- A family of additive groups, one in every ring of the class, whose `N`-fold products vanish. -/
structure NilFamily (𝒞 : RingClass.{u, w}) (N : ℕ) where
  /-- The additive group in the ring `X`. -/
  S : ∀ X : 𝒞.Obj, AddSubgroup (𝒞.carrier X)
  /-- The maps of the class preserve the family. -/
  map_mem : ∀ {X Y : 𝒞.Obj} (f : 𝒞.carrier X →+* 𝒞.carrier Y), 𝒞.Hom f →
    ∀ {A : 𝒞.carrier X}, A ∈ S X → f A ∈ S Y
  /-- The `N`-fold products vanish. -/
  words : ∀ X : 𝒞.Obj, WordsVanish N (S X)

namespace AssociatorOn

variable {𝒞 : RingClass.{u, w}}

/-- **A formal associator is an associator** on every nilpotent family. -/
def formal [∀ X : 𝒞.Obj, Algebra ℚ (𝒞.carrier X)] {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (S : NilFamily 𝒞 N) :
    AssociatorOn 𝒞 where
  e A := eval A 0 E
  Dom := S.S
  dom_map := S.map_mem
  zero := by intro X; rw [eval_zero_zero, hE, map_one]
  add {X} _ _ hA hB h := formal_add hΦ (S.words X) hA hB h
  commute _ h := (commute_eval h.symm (Commute.zero_left _) E).symm
  map f _ A _ := by
    have := map_eval f.toRatAlgHom A 0 E
    rwa [map_zero] at this
  Adm {X} A := A ∈ S.S X
  dom_of_adm h := h
  Φ A B _ _ := eval A B Φ
  swap_mul {X} _ _ hA hB := ⟨formal_inv hΦ (S.words X) hB hA, formal_inv hΦ (S.words X) hA hB⟩
  zero_left {X} _ h0 hB := formal_commute hΦ (S.words X) h0 hB (Commute.zero_left _)
  shift_right {X} A B z hA hB hBz hzA hzB :=
    formal_shift hΦ (S.words X) hA hB (by simpa using sub_mem hBz hB) hzA hzB
  commute_Φ _ _ hA hB := (commute_eval hA.symm hB.symm Φ).symm
  map_Φ f _ A B _ _ _ _ := map_eval f.toRatAlgHom A B Φ
  pentagon {X} r hr h12 h23 h34 h123 h234 h1213 h2434 h2324 h1323 := by
    have h13 : r.t13 ∈ S.S X := by simpa using sub_mem h1213 h12
    have h24 : r.t24 ∈ S.S X := by simpa using sub_mem h2324 h23
    have c3 : Commute r.T123 r.t13 := by
      have := (hr.c1.symm.add_right hr.c2)
      have e : r.t13 = r.T123 - (r.t12 + r.t23) := by unfold Res.T123; abel
      rw [e]; exact (Commute.refl _).sub_right this
    have c24 : Commute r.t24 r.T234 := by
      have := (hr.c3.symm.add_right hr.c4)
      have e : r.t24 = r.T234 - (r.t23 + r.t34) := by unfold Res.T234; abel
      rw [e]; exact (Commute.refl _).symm.sub_left this.symm
    have e4 : r.t12 + r.t13 + (-(r.t12 + r.t13 + r.t23) - (r.t24 + r.t34)) = -r.T234 := by
      unfold Res.T234; abel
    refine (formal_pentagon hΦ (S.words X) (c := -(r.t12 + r.t13 + r.t23) - (r.t24 + r.t34))
      h12 h13 (sub_mem (neg_mem h123) h2434) h23 h24 h34 ?_).symm
    refine dk4_of_locals hr.r3 ?_ ?_ hr.r4 ?_ hr.r5 ?_ ?_ ?_ hr.r1 hr.r2
    · rw [show -(r.t12 + r.t13 + r.t23) - (r.t24 + r.t34) + r.t24 + r.t34 = -r.T123 by
        unfold Res.T123; abel]
      exact hr.c1.neg_right
    · rw [show -(r.t12 + r.t13 + r.t23) - (r.t24 + r.t34) + r.t24 + r.t34 = -r.T123 by
        unfold Res.T123; abel]
      exact (c3.symm.add_left hr.c2.symm).neg_right
    · rw [show -(r.t12 + r.t13 + r.t23) - (r.t24 + r.t34) + r.t24 + r.t34 = -r.T123 by
        unfold Res.T123; abel]
      exact hr.c2.symm.neg_right
    · rw [e4]; exact (c24.add_left hr.c4.symm).neg_right
    · rw [show r.t23 + r.t24 = r.T234 - r.t34 by unfold Res.T234; abel]
      exact hr.c4.symm.sub_right (Commute.refl _)
    · rw [e4]; exact hr.c4.symm.neg_right
  hexagon {X} A B C' hA hB hC' _ cA cB cC := by
    have d : DK3 A C' B := by
      refine ⟨?_, ?_, ?_⟩
      · rw [show C' + B = A + B + C' - A by abel]; exact cA.symm.sub_right (Commute.refl _)
      · rw [show A + B = A + B + C' - C' by abel]; exact cC.symm.sub_right (Commute.refl _)
      · rw [show A + C' = A + B + C' - B by abel]; exact cB.symm.sub_right (Commute.refl _)
    have h := formal_hexagon hΦ (S.words X) hA hC' hB d
    unfold Hexagon at h
    rw [show A + B + C' = A + (C' + B) by abel,
      formal_add hΦ (S.words X) hA (add_mem hC' hB) d.n12_3, h]
    simp only [mul_assoc]

/-- Replacing the half-twist `e(A)` by `e(−A)` gives an associator again. -/
def rev (Ψ : AssociatorOn 𝒞) : AssociatorOn 𝒞 where
  toHalfTwist :=
    { e := fun A => Ψ.e (-A)
      Dom := Ψ.Dom
      dom_map := Ψ.dom_map
      zero := by intro X; rw [neg_zero, Ψ.zero]
      add := fun hA hB h => by
        rw [neg_add]; exact Ψ.add (neg_mem hA) (neg_mem hB) h.neg_left.neg_right
      commute := fun hA h => Ψ.commute (neg_mem hA) h.neg_right
      map := fun f hf A hA => by rw [Ψ.map f hf _ (neg_mem hA), map_neg] }
  Adm := Ψ.Adm
  dom_of_adm := Ψ.dom_of_adm
  Φ := Ψ.Φ
  swap_mul := Ψ.swap_mul
  zero_left := Ψ.zero_left
  shift_right := Ψ.shift_right
  commute_Φ := Ψ.commute_Φ
  map_Φ := Ψ.map_Φ
  pentagon := Ψ.pentagon
  hexagon {X} A B C' hA hB hC' hAB cA cB cC := by
    have dA := Ψ.dom_of_adm hA
    have dB := Ψ.dom_of_adm hB
    have dC := Ψ.dom_of_adm hC'
    have dS := add_mem (add_mem dA dB) dC
    have es : B + A + C' = A + B + C' := by abel
    have h := Ψ.hexagon B A C' hB hA hC' (by rwa [show -B - A = -A - B by abel])
      (by rwa [es]) (by rwa [es]) (by rwa [es])
    rw [es] at h
    have cΦ := Ψ.commute (neg_mem dS) (Ψ.commute_Φ hB hA cB cA).symm.neg_right
    let a : (𝒞.carrier X)ˣ := ⟨_, _, Ψ.mul_neg dA, Ψ.neg_mul dA⟩
    let b : (𝒞.carrier X)ˣ := ⟨_, _, Ψ.mul_neg dB, Ψ.neg_mul dB⟩
    let c : (𝒞.carrier X)ˣ := ⟨_, _, Ψ.mul_neg dC, Ψ.neg_mul dC⟩
    let s : (𝒞.carrier X)ˣ := ⟨_, _, Ψ.mul_neg dS, Ψ.neg_mul dS⟩
    let p : (𝒞.carrier X)ˣ := ⟨_, _, (Ψ.swap_mul A B hA hB).1, (Ψ.swap_mul A B hA hB).2⟩
    let q : (𝒞.carrier X)ˣ := ⟨_, _, (Ψ.swap_mul B C' hB hC').1, (Ψ.swap_mul B C' hB hC').2⟩
    let r : (𝒞.carrier X)ˣ := ⟨_, _, (Ψ.swap_mul C' A hC' hA).1, (Ψ.swap_mul C' A hC' hA).2⟩
    have h' : b * q * c * r * a * p = s := Units.ext h
    have k : p * s⁻¹ = s⁻¹ * p := Units.ext cΦ.eq
    have g : a⁻¹ * r⁻¹ * c⁻¹ * q⁻¹ * b⁻¹ * p⁻¹ = s⁻¹ := by
      calc _ = p * s⁻¹ * p⁻¹ := by rw [← h']; group
        _ = s⁻¹ := by rw [k, mul_inv_cancel_right]
    exact congrArg Units.val g

end AssociatorOn

section Category

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℚ C]

/-- Evaluation intertwines morphisms. -/
theorem eval_comp {X Y : C} (f : X ⟶ Y) {A B : End X} {A' B' : End Y}
    (hA : A.asHom ≫ f = f ≫ A'.asHom)
    (hB : B.asHom ≫ f = f ≫ B'.asHom) (p : FreeAlgebra ℚ (Fin 2)) :
    (eval A B p).asHom ≫ f = f ≫ (eval A' B' p).asHom := by
  induction p using FreeAlgebra.induction with
  | grade0 r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one]
    change (r • 𝟙 X) ≫ f = f ≫ (r • 𝟙 Y)
    rw [Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id]
  | grade1 i => fin_cases i <;> simpa [eval]
  | mul p q hp hq =>
    rw [map_mul, map_mul]
    change (_ ≫ _) ≫ f = f ≫ _ ≫ _
    rw [Category.assoc, hp, ← Category.assoc, hq, Category.assoc]
  | add p q hp hq =>
    rw [map_add, map_add]
    change (_ + _) ≫ f = f ≫ (_ + _)
    rw [Preadditive.add_comp, Preadditive.comp_add]
    exact congrArg₂ (· + ·) hp hq

variable [MonoidalCategory C] [MonoidalPreadditive C]

/-- The endomorphisms in a tensor ideal, when their `N`-fold products vanish. -/
def NilFamily.ofIdeal {N : ℕ} (J : AssociatorLaws.NilIdeal C)
    (hJ : ∀ X : C, WordsVanish (R := End X) N ((J.J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl))) : NilFamily (endClass C) N where
  S X := (J.J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl)
  map_mem _ hf _ hA := by
    cases hf with
    | right X Z => exact J.whisker_right Z hA
    | left W X => exact J.whisker_left W hA
  words := hJ

/-- **A formal associator on the endomorphism rings** of a `ℚ`-linear monoidal category. -/
def CatAssociator.formal {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (S : NilFamily (endClass C) N) :
    CatAssociator C where
  toAssociatorOn :=
    letI : ∀ X : (endClass C).Obj, Algebra ℚ ((endClass C).carrier X) :=
      fun X => inferInstanceAs (Algebra ℚ (End (C := C) X))
    AssociatorOn.formal hE hΦ S
  Joint _ _ := True
  e_comp f _ _ _ _ h := eval_comp f h (by
    change (0 : _ ⟶ _) ≫ f = f ≫ (0 : _ ⟶ _); simp) E
  Φ_comp f _ _ _ _ _ _ _ _ _ _ hA hB := eval_comp f hA hB Φ

omit [Linear ℚ C] in
/-- Replacing the half-twist `e(A)` by `e(−A)`, on the endomorphism rings. -/
def CatAssociator.rev (Ψ : CatAssociator C) : CatAssociator C where
  toAssociatorOn := Ψ.toAssociatorOn.rev
  Joint := Ψ.Joint
  e_comp f A A' hA hA' h :=
    Ψ.e_comp f (-A) (-A') (neg_mem hA) (neg_mem hA') (by
      change (-A.asHom) ≫ f = f ≫ (-A'.asHom)
      rw [Preadditive.neg_comp, Preadditive.comp_neg, h])
  Φ_comp := Ψ.Φ_comp

variable [SymmetricCategory C]

/-- An admissible family for `Ψ` is one for `Ψ.rev`. -/
def AdmFamily.rev {Ψ : CatAssociator C} {I : InfBraiding C} (F : AdmFamily Ψ I) :
    AdmFamily Ψ.rev I :=
  { F with }

/-- **A tensor ideal whose `N`-fold products vanish** is an admissible family for a formal
associator modulo words of length `N`, for every infinitesimal braiding in the ideal. -/
def AdmFamily.formal {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (I : InfBraiding C)
    (J : AssociatorLaws.NilIdeal C) (hJ : ∀ X : C, WordsVanish (R := End X) N ((J.J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl)))
    (ht : ∀ X Y : C, (I.t X Y).asHom ∈ J.J (X ⊗ Y) (X ⊗ Y)) :
    AdmFamily (CatAssociator.formal hE hΦ (.ofIdeal J hJ)) I where
  S X := (J.J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl)
  adm h := h
  joint _ _ := trivial
  t_mem := ht
  right_mem Z _ h := J.whisker_right Z h
  left_mem W _ _ h := J.whisker_left W h
  assoc_mem h := J.comp_left _ (J.comp_right _ h)

end Category

section Parameter

open CategoryTheory MonoidalCategory

variable {K : Type w} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]

/-- If `ħ ^ N = 0`, the `N`-fold products of multiples of `ħ` vanish. -/
theorem NilIdeal.ofNilpotent_words {N : ℕ} {h : K} (hN : h ^ N = 0) (X : C) :
    WordsVanish (R := End X) N (((NilIdeal.ofNilpotent C h ⟨N, hN⟩).J X X).comap (AddMonoidHom.mk' End.asHom fun _ _ => rfl)) := by
  intro l hl hm
  have p : ∀ l : List (End X), (∀ a ∈ l, ∃ g : X ⟶ X, a.asHom = h • g) →
      ∃ g : X ⟶ X, l.prod.asHom = h ^ l.length • g := by
    intro l
    induction l with
    | nil => intro _; exact ⟨𝟙 X, by rw [List.length_nil, pow_zero, one_smul]; rfl⟩
    | cons a l ih =>
      intro H
      obtain ⟨g, hg⟩ := H a (by simp)
      obtain ⟨g', e⟩ := ih fun b hb => H b (by simp [hb])
      refine ⟨g' ≫ g, ?_⟩
      rw [List.prod_cons]
      change l.prod.asHom ≫ a.asHom = _
      rw [e, hg, Linear.smul_comp, Linear.comp_smul, smul_smul, List.length_cons, pow_succ]
  obtain ⟨g, e⟩ := p l hm
  refine End.ext ?_
  rw [e, hl, hN, zero_smul]; rfl

variable [Linear ℚ C] [SymmetricCategory C]

/-- **Drinfeld's deformation in a formal parameter**: for a scalar `ħ` with `ħ ^ N = 0` and any
infinitesimal braiding `t`, the multiples of `ħ` are an admissible family for `ħ t` and a formal
associator modulo words of length `N`. -/
def AdmFamily.formalScale {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (I : InfBraiding C) (h : K)
    (hN : h ^ N = 0) : AdmFamily (CatAssociator.formal hE hΦ (.ofIdeal
      (NilIdeal.ofNilpotent C h ⟨N, hN⟩) (NilIdeal.ofNilpotent_words hN))) (I.scale h) :=
  .formal hE hΦ _ _ _ (I.scale_mem h ⟨N, hN⟩)

end Parameter

end QOU.KZ.AssociatorLaws
