import QOU.BraidsAndKnots.FuchsianFormal
import QOU.BraidsAndKnots.KZResidues
import Mathlib.Algebra.Ring.Hom.Defs

/-!
# The laws of a Drinfeld associator over an arbitrary class of rings

An **evaluated Drinfeld associator** is a rule `Φ` that assigns to two admissible elements `A, B`
of a ring an element `Φ(A, B)` of the same ring, subject to algebraic laws. Bean `qou-tnz5`.

Which rings, and along which ring maps the rule is natural, is a parameter: a `RingClass` is any
family of rings with any set of distinguished ring maps between them. Examples are

* complete normed `ℂ`-algebras with continuous algebra maps: the scope of
  `QOU.KZ.DrinfeldAssociator.Associator`, recovered in
  `QOU/Transcendental/BraidsAndKnots/AssociatorLaws/`;
* algebras of finite rank over any commutative ring, with all algebra maps.

The laws are those of the normed version, with two changes:

* the exponential `e^{−iπX}` of the hexagon is replaced by a **half-twist** `e` (`HalfTwist`): a
  natural rule with `e(0) = 1` and `e(A + B) = e(A) e(B)` whenever `A` and `B` commute;
* naturality is along the distinguished maps of the class, instead of continuous algebra maps.

`Associator.comap` restricts an associator to a smaller class. No base ring, norm, topology,
module or matrix occurs.

Base ring (§7c): arbitrary rings. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [drinfeld1991] (the pentagon and hexagon equations)
-/

universe u w w'

namespace QOU.KZ.AssociatorLaws

open QOU.KZ.FuchsianFormal QOU.KZ.KZ4

/-- A **class of rings**: a family of rings, with a set of distinguished ring maps. -/
structure RingClass where
  /-- The index of the family. -/
  Obj : Type w
  /-- The underlying type of a ring of the family. -/
  carrier : Obj → Type u
  /-- The ring structure. -/
  [ring : ∀ X, Ring (carrier X)]
  /-- The distinguished ring maps. -/
  Hom : ∀ {X Y : Obj}, (carrier X →+* carrier Y) → Prop

attribute [instance] RingClass.ring

/-- The class of the rings `𝒞.carrier (F X)`, with fewer distinguished maps. -/
@[reducible] def RingClass.comap (𝒞 : RingClass.{u, w}) {ι : Type w'} (F : ι → 𝒞.Obj)
    (H : ∀ {X Y : ι}, (𝒞.carrier (F X) →+* 𝒞.carrier (F Y)) → Prop) : RingClass.{u, w'} where
  Obj := ι
  carrier X := 𝒞.carrier (F X)
  Hom := H

/-- A **half-twist** over a class of rings: a rule `e` with the algebraic laws of the
exponential `X ↦ e^{−iπX}`. -/
structure HalfTwist (𝒞 : RingClass.{u, w}) where
  /-- The half-twist of an element. -/
  e : ∀ {X : 𝒞.Obj}, 𝒞.carrier X → 𝒞.carrier X
  /-- The domain of the half-twist: the laws below are required only here. -/
  Dom : ∀ X : 𝒞.Obj, AddSubgroup (𝒞.carrier X)
  /-- The maps of the class preserve the domain. -/
  dom_map : ∀ {X Y : 𝒞.Obj} (f : 𝒞.carrier X →+* 𝒞.carrier Y), 𝒞.Hom f →
    ∀ {A : 𝒞.carrier X}, A ∈ Dom X → f A ∈ Dom Y
  /-- `e(0) = 1`. -/
  zero : ∀ {X : 𝒞.Obj}, e (0 : 𝒞.carrier X) = 1
  /-- `e(A + B) = e(A) e(B)` for commuting `A, B`. -/
  add : ∀ {X : 𝒞.Obj} {A B : 𝒞.carrier X}, A ∈ Dom X → B ∈ Dom X →
    Commute A B → e (A + B) = e A * e B
  /-- Anything commuting with `A` commutes with `e(A)`. -/
  commute : ∀ {X : 𝒞.Obj} {c A : 𝒞.carrier X}, A ∈ Dom X →
    Commute c A → Commute c (e A)
  /-- Naturality along the maps of the class. -/
  map : ∀ {X Y : 𝒞.Obj} (f : 𝒞.carrier X →+* 𝒞.carrier Y), 𝒞.Hom f →
    ∀ (A : 𝒞.carrier X), A ∈ Dom X → f (e A) = e (f A)

namespace HalfTwist

variable {𝒞 : RingClass.{u, w}} (E : HalfTwist 𝒞)
  {X : 𝒞.Obj}

theorem mul_neg {A : 𝒞.carrier X} (h : A ∈ E.Dom X) : E.e A * E.e (-A) = 1 := by
  rw [← E.add h (neg_mem h) (Commute.refl A).neg_right, add_neg_cancel, E.zero]

theorem neg_mul {A : 𝒞.carrier X} (h : A ∈ E.Dom X) : E.e (-A) * E.e A = 1 := by
  rw [← E.add (neg_mem h) h (Commute.refl A).neg_left, neg_add_cancel, E.zero]

end HalfTwist

/-- An **evaluated Drinfeld associator** over a class of rings `𝒞`: a half-twist `e` and a
rule `Φ(A, B)` on admissible pairs, in every ring of `𝒞`, satisfying the associator laws. Which
arguments are admissible is part of the data, so a formal associator, evaluated on nilpotent
arguments only, is an example. -/
structure AssociatorOn (𝒞 : RingClass.{u, w}) extends HalfTwist 𝒞 where
  /-- Admissibility of an argument. -/
  Adm : ∀ {X : 𝒞.Obj}, 𝒞.carrier X → Prop
  /-- The half-twist is defined on admissible elements. -/
  dom_of_adm : ∀ {X : 𝒞.Obj} {A : 𝒞.carrier X}, Adm A → A ∈ Dom X
  /-- The associator. -/
  Φ : ∀ {X : 𝒞.Obj} (A B : 𝒞.carrier X), Adm A → Adm B → 𝒞.carrier X
  /-- Inversion: `Φ(B, A) Φ(A, B) = 1 = Φ(A, B) Φ(B, A)`. -/
  swap_mul : ∀ {X : 𝒞.Obj}
    (A B : 𝒞.carrier X) (hA : Adm A) (hB : Adm B), Φ B A hB hA * Φ A B hA hB = 1 ∧
      Φ A B hA hB * Φ B A hB hA = 1
  /-- Unit: `Φ(0, B) = 1`. -/
  zero_left : ∀ {X : 𝒞.Obj}
    (B : 𝒞.carrier X) (h0 : Adm (0 : 𝒞.carrier X)) (hB : Adm B), Φ 0 B h0 hB = 1
  /-- Central shift on the right argument. -/
  shift_right : ∀ {X : 𝒞.Obj}
    (A B z : 𝒞.carrier X) (hA : Adm A) (hB : Adm B) (hBz : Adm (B + z)),
      Commute z A → Commute z B → Φ A (B + z) hA hBz = Φ A B hA hB
  /-- Anything commuting with both arguments commutes with the associator. -/
  commute_Φ : ∀ {X : 𝒞.Obj}
    {c A B : 𝒞.carrier X} (hA : Adm A) (hB : Adm B),
      Commute c A → Commute c B → Commute c (Φ A B hA hB)
  /-- Naturality along the maps of the class. -/
  map_Φ : ∀ {X Y : 𝒞.Obj} (f : 𝒞.carrier X →+* 𝒞.carrier Y), 𝒞.Hom f → ∀
    (A B : 𝒞.carrier X) (hA : Adm A) (hB : Adm B) (hfA : Adm (f A)) (hfB : Adm (f B)),
      f (Φ A B hA hB) = Φ (f A) (f B) hfA hfB
  /-- The pentagon, in Drinfeld's coproduct form, on residues with the infinitesimal braid
  relations. -/
  pentagon : ∀ {X : 𝒞.Obj}
    (t : Res (𝒞.carrier X)), t.Rel → ∀ (h12 : Adm t.t12) (h23 : Adm t.t23) (h34 : Adm t.t34)
    (_h123 : Adm t.T123) (_h234 : Adm t.T234) (h1213 : Adm (t.t12 + t.t13))
    (h2434 : Adm (t.t24 + t.t34)) (h2324 : Adm (t.t23 + t.t24)) (h1323 : Adm (t.t13 + t.t23)),
    Φ t.t23 t.t34 h23 h34 * Φ (t.t12 + t.t13) (t.t24 + t.t34) h1213 h2434 *
        Φ t.t12 t.t23 h12 h23 =
      Φ t.t12 (t.t23 + t.t24) h12 h2324 * Φ (t.t13 + t.t23) t.t34 h1323 h34
  /-- The hexagon in central form. -/
  hexagon : ∀ {X : 𝒞.Obj}
    (A B C' : 𝒞.carrier X) (hA : Adm A) (hB : Adm B) (hC' : Adm C'), Adm (-A - B) →
    Commute (A + B + C') A → Commute (A + B + C') B → Commute (A + B + C') C' →
    e A * Φ C' A hC' hA * e C' * Φ B C' hB hC' * e B * Φ A B hA hB = e (A + B + C')

/-- An evaluated associator whose half-twist is defined everywhere and which admits every
**non-resonant** element. The Knizhnik–Zamolodchikov associator is of this kind. -/
structure Associator (𝒞 : RingClass.{u, w}) extends AssociatorOn 𝒞 where
  /-- The half-twist is defined everywhere. -/
  mem_dom : ∀ {X : 𝒞.Obj} (A : 𝒞.carrier X), A ∈ Dom X
  /-- Every non-resonant element is admissible. -/
  adm_of_nonResonant : ∀ {X : 𝒞.Obj}
    {A : 𝒞.carrier X}, NonResonant A → Adm A

namespace AssociatorOn

variable {𝒞 : RingClass.{u, w}} (Ψ : AssociatorOn 𝒞)
  {X : 𝒞.Obj}

/-- `Φ` depends only on its arguments, not on the admissibility proofs. -/
theorem Φ_congr {A A' B B' : 𝒞.carrier X} (eA : A = A') (eB : B = B') (hA : Ψ.Adm A)
    (hB : Ψ.Adm B) (hA' : Ψ.Adm A') (hB' : Ψ.Adm B') : Ψ.Φ A B hA hB = Ψ.Φ A' B' hA' hB' := by
  subst eA eB; rfl

/-- Central shift on the left argument, derived from `shift_right` and `swap_mul`. -/
theorem shift_left (A B z : 𝒞.carrier X) (hA : Ψ.Adm A) (hB : Ψ.Adm B) (hAz : Ψ.Adm (A + z))
    (hzA : Commute z A) (hzB : Commute z B) : Ψ.Φ (A + z) B hAz hB = Ψ.Φ A B hA hB := by
  have h := Ψ.shift_right B A z hB hA hAz hzB hzA
  have i1 := (Ψ.swap_mul (A + z) B hAz hB).2
  have i2 := (Ψ.swap_mul A B hA hB).1
  rw [h] at i1
  calc _ = Ψ.Φ (A + z) B hAz hB * (Ψ.Φ B A hB hA * Ψ.Φ A B hA hB) := by rw [i2, mul_one]
    _ = _ := by rw [← mul_assoc, i1, one_mul]

/-- `Φ(A, 0) = 1`, derived from `zero_left` and `swap_mul`. -/
theorem zero_right (A : 𝒞.carrier X) (hA : Ψ.Adm A) (h0 : Ψ.Adm (0 : 𝒞.carrier X)) :
    Ψ.Φ A 0 hA h0 = 1 := by
  have i := (Ψ.swap_mul A 0 hA h0).1
  rw [Ψ.zero_left] at i
  simpa using i

/-- `Φ(A, B)` is a unit. -/
theorem isUnit (A B : 𝒞.carrier X) (hA : Ψ.Adm A) (hB : Ψ.Adm B) : IsUnit (Ψ.Φ A B hA hB) :=
  ⟨⟨_, _, (Ψ.swap_mul A B hA hB).2, (Ψ.swap_mul A B hA hB).1⟩, rfl⟩

/-- If `A` and `B` commute, `Φ(A, B) = 1`: shift `B` away to `0` (with `z = −B`), then use
the unit law. -/
theorem eq_one_of_commute (A B : 𝒞.carrier X) (hA : Ψ.Adm A) (hB : Ψ.Adm B)
    (h0 : Ψ.Adm (0 : 𝒞.carrier X))
    (hAB : Commute A B) : Ψ.Φ A B hA hB = 1 := by
  have hB0 : Ψ.Adm (B + -B) := by simpa using h0
  have := Ψ.shift_right A B (-B) hA hB hB0 hAB.symm.neg_left (Commute.refl B).neg_left
  rw [← this, Ψ.Φ_congr rfl (add_neg_cancel B) hA hB0 hA h0]
  exact Ψ.zero_right A hA h0

/-- The hexagon rearranged, for any associator (for `Φ_KZ`,
`KZHexagonCentral.hexagon_rearranged`). -/
theorem hexagon_rearranged (A B C : 𝒞.carrier X) (hA : Ψ.Adm A) (hB : Ψ.Adm B)
    (hC : Ψ.Adm C) (hTA : Commute (A + B + C) A) (hTB : Commute (A + B + C) B)
    (hTC : Commute (A + B + C) C)
    (H : Ψ.e A * Ψ.Φ C A hC hA * Ψ.e C * Ψ.Φ B C hB hC * Ψ.e B * Ψ.Φ A B hA hB =
      Ψ.e (A + B + C)) :
    Ψ.Φ B C hB hC * Ψ.e (-(A + C)) * Ψ.Φ A B hA hB =
      Ψ.e (-C) * Ψ.Φ A C hA hC * Ψ.e (-A) := by
  have dA := Ψ.dom_of_adm hA
  have dB := Ψ.dom_of_adm hB
  have dC := Ψ.dom_of_adm hC
  have dT := add_mem (add_mem dA dB) dC
  have dAC := add_mem dA dC
  set T := A + B + C with hT
  have hBAC : Commute B (A + C) := by
    have : A + C = T - B := by rw [hT]; abel
    rw [this]; exact (hTB.symm).sub_right (Commute.refl B)
  have heB : Ψ.e B = Ψ.e T * Ψ.e (-(A + C)) := by
    have : T = B + (A + C) := by rw [hT]; abel
    rw [this, Ψ.add dB dAC hBAC, mul_assoc, Ψ.mul_neg dAC, mul_one]
  have hinv := (Ψ.swap_mul A C hA hC).2
  have H2 : Ψ.Φ B C hB hC * Ψ.e B * Ψ.Φ A B hA hB =
      Ψ.e (-C) * Ψ.Φ A C hA hC * Ψ.e (-A) * Ψ.e T := by
    rw [← H]
    simp only [mul_assoc]
    rw [← mul_assoc (Ψ.e (-A)) (Ψ.e A), Ψ.neg_mul dA, one_mul, ← mul_assoc (Ψ.Φ A C hA hC),
      hinv, one_mul, ← mul_assoc (Ψ.e (-C)) (Ψ.e C), Ψ.neg_mul dC, one_mul]
  have cT : ∀ {Z : 𝒞.carrier X}, Commute T Z → Commute (Ψ.e T) Z :=
    fun h => (Ψ.commute dT h.symm).symm
  have c1 : Commute (Ψ.e T) (Ψ.Φ B C hB hC) := cT (Ψ.commute_Φ hB hC hTB hTC)
  have c2 : Commute (Ψ.e T) (Ψ.e (-C)) := cT (Ψ.commute (neg_mem dC) hTC.neg_right)
  have c3 : Commute (Ψ.e T) (Ψ.Φ A C hA hC) := cT (Ψ.commute_Φ hA hC hTA hTC)
  have c4 : Commute (Ψ.e T) (Ψ.e (-A)) := cT (Ψ.commute (neg_mem dA) hTA.neg_right)
  rw [heB] at H2
  have H3 : Ψ.e T * (Ψ.Φ B C hB hC * Ψ.e (-(A + C)) * Ψ.Φ A B hA hB) =
      Ψ.e T * (Ψ.e (-C) * Ψ.Φ A C hA hC * Ψ.e (-A)) := by
    calc Ψ.e T * (Ψ.Φ B C hB hC * Ψ.e (-(A + C)) * Ψ.Φ A B hA hB)
        = Ψ.Φ B C hB hC * (Ψ.e T * Ψ.e (-(A + C))) * Ψ.Φ A B hA hB := by
          rw [← mul_assoc, ← mul_assoc, c1.eq, mul_assoc (Ψ.Φ B C hB hC)]
      _ = Ψ.e (-C) * Ψ.Φ A C hA hC * Ψ.e (-A) * Ψ.e T := by rw [← H2]
      _ = _ := by
          rw [mul_assoc (Ψ.e (-C) * Ψ.Φ A C hA hC), ← c4.eq, ← mul_assoc,
            mul_assoc (Ψ.e (-C)), ← c3.eq, ← mul_assoc, ← c2.eq]; simp only [mul_assoc]
  have hu : Ψ.e (-T) * Ψ.e T = 1 := Ψ.neg_mul dT
  calc _ = Ψ.e (-T) * (Ψ.e T * (Ψ.Φ B C hB hC * Ψ.e (-(A + C)) * Ψ.Φ A B hA hB)) := by
        rw [← mul_assoc, hu, one_mul]
    _ = _ := by rw [H3, ← mul_assoc, hu, one_mul]

end AssociatorOn

namespace Associator

variable {𝒞 : RingClass.{u, w}} (Ψ : Associator 𝒞)
  {X : 𝒞.Obj}

/-- `Φ(A, B)` for non-resonant `A, B`. -/
def ΦN (A B : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B) : 𝒞.carrier X :=
  Ψ.Φ A B (Ψ.adm_of_nonResonant hA) (Ψ.adm_of_nonResonant hB)

theorem ΦN_congr {A A' B B' : 𝒞.carrier X} (eA : A = A') (eB : B = B') (hA : NonResonant A)
    (hB : NonResonant B) (hA' : NonResonant A') (hB' : NonResonant B') :
    Ψ.ΦN A B hA hB = Ψ.ΦN A' B' hA' hB' := by
  subst eA eB; rfl

theorem ΦN_swap_mul (A B : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B) :
    Ψ.ΦN B A hB hA * Ψ.ΦN A B hA hB = 1 ∧ Ψ.ΦN A B hA hB * Ψ.ΦN B A hB hA = 1 :=
  Ψ.swap_mul A B _ _

theorem ΦN_zero_left (B : 𝒞.carrier X) (h0 : NonResonant (0 : 𝒞.carrier X)) (hB : NonResonant B) :
    Ψ.ΦN 0 B h0 hB = 1 :=
  Ψ.zero_left B _ _

theorem ΦN_shift_right (A B z : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B)
    (hBz : NonResonant (B + z)) (hzA : Commute z A) (hzB : Commute z B) :
    Ψ.ΦN A (B + z) hA hBz = Ψ.ΦN A B hA hB :=
  Ψ.shift_right A B z _ _ _ hzA hzB

theorem ΦN_shift_left (A B z : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B)
    (hAz : NonResonant (A + z)) (hzA : Commute z A) (hzB : Commute z B) :
    Ψ.ΦN (A + z) B hAz hB = Ψ.ΦN A B hA hB :=
  Ψ.shift_left A B z _ _ _ hzA hzB

theorem commute_ΦN {c A B : 𝒞.carrier X} (hA : NonResonant A) (hB : NonResonant B)
    (hcA : Commute c A)
    (hcB : Commute c B) : Commute c (Ψ.ΦN A B hA hB) :=
  Ψ.commute_Φ _ _ hcA hcB

theorem map_ΦN {Y : 𝒞.Obj}
    (f : 𝒞.carrier X →+* 𝒞.carrier Y) (hf : 𝒞.Hom f) (A B : 𝒞.carrier X)
    (hA : NonResonant A) (hB : NonResonant B)
    (hfA : NonResonant (f A)) (hfB : NonResonant (f B)) :
    f (Ψ.ΦN A B hA hB) = Ψ.ΦN (f A) (f B) hfA hfB :=
  Ψ.map_Φ f hf A B _ _ _ _

theorem pentagon_drinfeldN (t : Res (𝒞.carrier X)) (h : t.Rel) (h12 : NonResonant t.t12)
    (h23 : NonResonant t.t23) (h34 : NonResonant t.t34) (h123 : NonResonant t.T123)
    (h234 : NonResonant t.T234) (h1213 : NonResonant (t.t12 + t.t13))
    (h2434 : NonResonant (t.t24 + t.t34)) (h2324 : NonResonant (t.t23 + t.t24))
    (h1323 : NonResonant (t.t13 + t.t23)) :
    Ψ.ΦN t.t23 t.t34 h23 h34 * Ψ.ΦN (t.t12 + t.t13) (t.t24 + t.t34) h1213 h2434 *
        Ψ.ΦN t.t12 t.t23 h12 h23 =
      Ψ.ΦN t.t12 (t.t23 + t.t24) h12 h2324 * Ψ.ΦN (t.t13 + t.t23) t.t34 h1323 h34 :=
  Ψ.pentagon t h _ _ _ (Ψ.adm_of_nonResonant h123) (Ψ.adm_of_nonResonant h234) _ _ _ _

theorem hexagon_centralN (A B C' : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B)
    (hC' : NonResonant C') (hC : NonResonant (-A - B))
    (hTA : Commute (A + B + C') A) (hTB : Commute (A + B + C') B)
    (hTC : Commute (A + B + C') C') :
    Ψ.e A * Ψ.ΦN C' A hC' hA * Ψ.e C' * Ψ.ΦN B C' hB hC' * Ψ.e B * Ψ.ΦN A B hA hB =
      Ψ.e (A + B + C') :=
  Ψ.hexagon A B C' _ _ _ (Ψ.adm_of_nonResonant hC) hTA hTB hTC

/-- `hexagon_rearranged` on non-resonant arguments. -/
theorem hexagon_rearrangedN (A B C : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B)
    (hC : NonResonant C) (hTA : Commute (A + B + C) A) (hTB : Commute (A + B + C) B)
    (hTC : Commute (A + B + C) C)
    (H : Ψ.e A * Ψ.ΦN C A hC hA * Ψ.e C * Ψ.ΦN B C hB hC * Ψ.e B * Ψ.ΦN A B hA hB =
      Ψ.e (A + B + C)) :
    Ψ.ΦN B C hB hC * Ψ.e (-(A + C)) * Ψ.ΦN A B hA hB =
      Ψ.e (-C) * Ψ.ΦN A C hA hC * Ψ.e (-A) :=
  Ψ.hexagon_rearranged A B C _ _ _ hTA hTB hTC H

/-- On a ring `P` with two distinguished maps that together separate points (a product, or a
subring of one), `Φ` is determined by its two images. -/
theorem ΦN_eq_of_images {P Y : 𝒞.Obj} (p : 𝒞.carrier P →+* 𝒞.carrier X)
    (q : 𝒞.carrier P →+* 𝒞.carrier Y) (hp : 𝒞.Hom p) (hq : 𝒞.Hom q)
    (sep : ∀ x y : 𝒞.carrier P, p x = p y → q x = q y → x = y) (A B W : 𝒞.carrier P)
    (hA : NonResonant A) (hB : NonResonant B) (hpA : NonResonant (p A)) (hpB : NonResonant (p B))
    (hqA : NonResonant (q A)) (hqB : NonResonant (q B))
    (hpW : p W = Ψ.ΦN (p A) (p B) hpA hpB) (hqW : q W = Ψ.ΦN (q A) (q B) hqA hqB) :
    Ψ.ΦN A B hA hB = W :=
  sep _ _ ((Ψ.map_ΦN p hp A B hA hB hpA hpB).trans hpW.symm)
    ((Ψ.map_ΦN q hq A B hA hB hqA hqB).trans hqW.symm)

/-- An element commuting with the images of `A` and `B` commutes with the image of `Φ(A, B)`. With
`i` a block-diagonal embedding and `c` off-diagonal, this is the intertwining law. -/
theorem commute_map_ΦN {Y : 𝒞.Obj} (i : 𝒞.carrier X →+* 𝒞.carrier Y) (hi : 𝒞.Hom i)
    {c : 𝒞.carrier Y} (A B : 𝒞.carrier X) (hA : NonResonant A) (hB : NonResonant B)
    (hiA : NonResonant (i A)) (hiB : NonResonant (i B)) (cA : Commute c (i A))
    (cB : Commute c (i B)) : Commute c (i (Ψ.ΦN A B hA hB)) := by
  rw [Ψ.map_ΦN i hi A B hA hB hiA hiB]
  exact Ψ.commute_ΦN hiA hiB cA cB

/-- Restriction of an associator to a smaller class of rings. -/
def comap {𝒞 : RingClass.{u, w}} (Ψ : Associator 𝒞) {ι : Type w'} (F : ι → 𝒞.Obj)
    (H : ∀ {X Y : ι}, (𝒞.carrier (F X) →+* 𝒞.carrier (F Y)) → Prop)
    (hH : ∀ {X Y : ι} (f : 𝒞.carrier (F X) →+* 𝒞.carrier (F Y)), H f → 𝒞.Hom f) :
    Associator (𝒞.comap F H) where
  e {X} := Ψ.e (X := F X)
  Dom X := Ψ.Dom (F X)
  dom_map f hf := Ψ.dom_map f (hH f hf)
  zero := Ψ.zero
  add := Ψ.add
  commute := Ψ.commute
  map f hf := Ψ.map f (hH f hf)
  Adm {X} := Ψ.Adm (X := F X)
  dom_of_adm := Ψ.dom_of_adm
  mem_dom := Ψ.mem_dom
  adm_of_nonResonant := Ψ.adm_of_nonResonant
  Φ {X} := Ψ.Φ (X := F X)
  swap_mul := Ψ.swap_mul
  zero_left := Ψ.zero_left
  shift_right := Ψ.shift_right
  commute_Φ := Ψ.commute_Φ
  map_Φ f hf := Ψ.map_Φ f (hH f hf)
  pentagon := Ψ.pentagon
  hexagon := Ψ.hexagon

end Associator

end QOU.KZ.AssociatorLaws
