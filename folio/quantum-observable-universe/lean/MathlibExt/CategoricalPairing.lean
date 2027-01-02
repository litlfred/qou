/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalTime
import MathlibExt.RibbonSelfBraiding
import MathlibExt.CategoryTheory.OddDirac
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false

/-!
# The pairing of two particles

Data: a ribbon category, two objects `X` and `Y`, a process `P` on `X` and a process `Q` on `Y`. The
braiding Dirac operator `D` of the pair is the odd operator on `(X ⊗ Y) ⊕ (Y ⊗ X)` whose two
off-diagonal blocks are the braidings. The pairing is

`⟨P | Q⟩ = cap_Y ∘ (P ⊗ Q) ∘ D² ∘ cup_Y : X ⟶ X`,

where `D²` stands for its part on `X ⊗ Y`, and the cup and the cap act on `Y` and its dual.

* `diracPairing`: the definition.
* `pairing_forms`: it is the interaction over one meeting; the two processes may run in either
  order; the probe acts on the particle strand; the twist form; the closed form.
* `one_exchange`: with `D` once in place of `D²`, on equal strands, the two processes run one after
  the other with one twist.
* `along_fourTerm`: the pairing with a four-term process is the weighted sum of four pairings.
* `repeated_meeting_defect`: two meetings before one cap differ from two pairings.
-/

namespace MathlibExt.CategoricalPairing

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory Limits
open RibbonTrace CategoricalTime MathlibExt.OddDirac

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

section Dirac

variable [Preadditive C]

/-- The braiding Dirac operator of the pair: the odd operator on `(X ⊗ Y) ⊕ (Y ⊗ X)` whose two
off-diagonal blocks are the two braidings. -/
def braidingDirac {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) : b.pt ⟶ b.pt :=
  oddDirac b (β_ X Y).hom (β_ Y X).hom

/-- The part of `D²` that starts and ends in the order `X ⊗ Y`. -/
def diracSquare {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) : X ⊗ Y ⟶ X ⊗ Y :=
  b.inl ≫ (braidingDirac b ≫ braidingDirac b) ≫ b.fst

/-- `D²` on `X ⊗ Y` is one meeting. It does not depend on the biproduct used to write `D`. -/
theorem diracSquare_eq {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) :
    diracSquare b = meeting X Y := by
  rw [diracSquare, braidingDirac, oddDirac_sq]
  simp [meeting]

/-- **`D` once does not return the pair to its order**: its part from `X ⊗ Y` to `X ⊗ Y` is zero,
and its part from `X ⊗ Y` to `Y ⊗ X` is the exchange. -/
theorem braidingDirac_blocks {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) :
    b.inl ≫ braidingDirac b ≫ b.fst = 0 ∧ b.inl ≫ braidingDirac b ≫ b.snd = (β_ X Y).hom := by
  constructor <;> simp [braidingDirac, oddDirac]

end Dirac

section Ribbon

variable [RightRigidCategory C] [RibbonCategory C]

/-- **The pairing along a motion** `b` of the two strands: cup on `Y`, the motion, `P` and `Q` side
by side, cap on `Y`. -/
noncomputable def along {X Y : C} (b : X ⊗ Y ⟶ X ⊗ Y) (P : X ⟶ X) (Q : Y ⟶ Y) : X ⟶ X :=
  ptrR (b ≫ (P ⊗ₘ Q))

/-- A process on the open strand leaves the partial trace on the right. -/
theorem ptrR_comp_whiskerRight {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) (g : X ⟶ X) :
    ptrR (f ≫ g ▷ Y) = ptrR f ≫ g := by
  have hθ : (f ≫ g ▷ Y) ≫ X ◁ twist Y = (f ≫ X ◁ twist Y) ≫ g ▷ Y := by
    simp only [Category.assoc, whisker_exchange]
  symm
  calc ptrR f ≫ g
      = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫ (X ◁ rcap Y ≫ g ▷ 𝟙_ C) ⊗≫ 𝟙 X := by
        rw [ptrR]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ ((f ≫ X ◁ twist Y) ≫ g ▷ Y) ▷ Yᘁ ⊗≫ X ◁ rcap Y ⊗≫ 𝟙 X := by
        rw [whisker_exchange]; monoidal
    _ = ptrR (f ≫ g ▷ Y) := by rw [← hθ, ptrR]

/-- **Operator form**, for every motion: the probe acts on the particle strand, then the process
runs. -/
theorem along_eq_comp {X Y : C} (b : X ⊗ Y ⟶ X ⊗ Y) (P : X ⟶ X) (Q : Y ⟶ Y) :
    along b P Q = along b (𝟙 X) Q ≫ P := by
  rw [along, along, ← ptrR_comp_whiskerRight, id_tensorHom, tensorHom_def']
  simp only [Category.assoc]

/-- If the process passes through the motion, it may also run first. -/
theorem along_eq_comp' {X Y : C} (b : X ⊗ Y ⟶ X ⊗ Y) (P : X ⟶ X) (Q : Y ⟶ Y)
    (h : P ▷ Y ≫ b = b ≫ P ▷ Y) : along b P Q = P ≫ along b (𝟙 X) Q := by
  rw [along, along, ← ptrR_whiskerRight_comp, id_tensorHom, reassoc_of% h, tensorHom_def]

/-- **Closed form**, for every motion: the reading is one closed diagram. -/
theorem trR_along {X Y : C} (b : X ⊗ Y ⟶ X ⊗ Y) (P : X ⟶ X) (Q : Y ⟶ Y) :
    trR (along b P Q) = trR (b ≫ (P ⊗ₘ Q)) := by
  rw [along, trR_ptrR]

/-- **Both strands closed: the two particles are on the same footing.** Exchanging them, together
with one meeting, does not change the number. -/
theorem trR_meeting_swap {X Y : C} (P : X ⟶ X) (Q : Y ⟶ Y) :
    trR (meeting Y X ≫ (Q ⊗ₘ P)) = trR (meeting X Y ≫ (P ⊗ₘ Q)) := by
  have h : meeting Y X ≫ (Q ⊗ₘ P)
      = (β_ X Y).inv ≫ (meeting X Y ≫ (P ⊗ₘ Q)) ≫ (β_ X Y).hom := by
    simp only [meeting, Category.assoc, braiding_naturality, Iso.inv_hom_id_assoc]
  rw [h, trR_comp_comm]
  simp

/-- One meeting, written with the twist: the pair turns once and each part turns back once. -/
theorem meeting_eq_turns (X Y : C) :
    meeting X Y = (turns 1 (X ⊗ Y)).asIso.hom ≫ ((turns (-1) X).asIso.hom ⊗ₘ (turns (-1) Y).asIso.hom) := by
  have h : meetingAut X Y ^ (1 : ℤ)
      = sideBySide X Y (turns (-1) X, turns (-1) Y) * turns 1 (X ⊗ Y) := by
    have hc := meetings_naturality 1 (turns (-1) X).asIso.hom (turns (-1) Y).asIso.hom
    have hc' : sideBySide X Y (turns (-1) X, turns (-1) Y) * meetingAut X Y ^ (1 : ℤ)
        = meetingAut X Y ^ (1 : ℤ) * sideBySide X Y (turns (-1) X, turns (-1) Y) := Aut.ext (Iso.ext hc)
    rw [turns_pair, ← mul_assoc, hc', mul_assoc, ← map_mul, Prod.mk_mul_mk]
    have hx : ∀ Z : C, turns (-1) Z * turns 1 Z = 1 := fun Z => by
      rw [turns_eq_zpow, turns_eq_zpow, ← zpow_add, neg_add_cancel, zpow_zero]
    rw [hx, hx, show ((1 : Aut X), (1 : Aut Y)) = 1 from rfl, map_one, mul_one]
  rw [zpow_one] at h
  exact congrArg (fun u => u.asIso.hom) h

/-- **Twist form.** -/
theorem along_meeting_eq_turns {X Y : C} (P : X ⟶ X) (Q : Y ⟶ Y) :
    along (meeting X Y) P Q
      = along (turns 1 (X ⊗ Y)).asIso.hom ((turns (-1) X).asIso.hom ≫ P) ((turns (-1) Y).asIso.hom ≫ Q) := by
  rw [along, along, meeting_eq_turns]
  simp

/-- **The pairing with one exchange.** After a single exchange the closed strand continues into the
open one, so the two processes run one after the other, with one twist. -/
theorem along_exchange {X : C} (P Q : X ⟶ X) :
    along (β_ X X).hom P Q = Q ≫ twist X ≫ P := by
  have h : (β_ X X).hom ≫ (P ⊗ₘ Q) = (Q ▷ X ≫ (β_ X X).hom) ≫ P ▷ X := by
    rw [tensorHom_def', braiding_naturality_left, Category.assoc]
  rw [along, h, ptrR_comp_whiskerRight, ptrR_whiskerRight_comp, ptrR_braiding, Category.assoc]

section Pairing

variable [Preadditive C]

/-- **The pairing of two particles**: cup on `Y`, the square of the braiding Dirac operator,
`P` and `Q` side by side, cap on `Y`. -/
noncomputable def diracPairing {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) (P : X ⟶ X)
    (Q : Y ⟶ Y) : X ⟶ X := along (diracSquare b) P Q

/-- **The forms of the pairing** (`prop:categorical-pairing-forms`): it is the interaction over one
meeting; either process may run first; the probe acts on the particle strand, before or after `P`;
the twist form; the closed form; and the closed form is symmetric in the two particles. -/
theorem pairing_forms {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) (P : X ⟶ X) (Q : Y ⟶ Y) :
    diracPairing b P Q = interaction 1 P Q ∧
    (diracPairing b P Q = ptrR (meeting X Y ≫ P ▷ Y ≫ X ◁ Q) ∧
      diracPairing b P Q = ptrR (meeting X Y ≫ X ◁ Q ≫ P ▷ Y)) ∧
    (diracPairing b P Q = diracPairing b (𝟙 X) Q ≫ P ∧
      diracPairing b P Q = P ≫ diracPairing b (𝟙 X) Q) ∧
    diracPairing b P Q
      = along (turns 1 (X ⊗ Y)).asIso.hom ((turns (-1) X).asIso.hom ≫ P) ((turns (-1) Y).asIso.hom ≫ Q) ∧
    trR (diracPairing b P Q) = trR (meeting X Y ≫ (P ⊗ₘ Q)) ∧
    ∀ b' : BinaryBicone (Y ⊗ X) (X ⊗ Y), trR (diracPairing b' Q P) = trR (diracPairing b P Q) := by
  have hP : P ▷ Y ≫ meeting X Y = meeting X Y ≫ P ▷ Y := by
    simpa using meeting_naturality P (𝟙 Y)
  refine ⟨?_, ⟨?_, ?_⟩, ⟨along_eq_comp _ P Q, along_eq_comp' _ P Q ?_⟩, ?_, ?_, fun b' => ?_⟩
  · rw [diracPairing, diracSquare_eq, along, interaction, zpow_one, meetingAut_hom]
  · rw [diracPairing, diracSquare_eq, along, tensorHom_def]
  · rw [diracPairing, diracSquare_eq, along, tensorHom_def']
  · rw [diracSquare_eq, hP]
  · rw [diracPairing, diracSquare_eq, along_meeting_eq_turns]
  · rw [diracPairing, diracSquare_eq, trR_along]
  · rw [diracPairing, diracPairing, diracSquare_eq, diracSquare_eq, trR_along, trR_along,
      trR_meeting_swap]

/-- **One exchange in place of two** (`prop:pairing-one-exchange`): `D` has no part that keeps the
order; its other part is the exchange; and for equal strands the pairing along it is one twist
between the two processes. -/
theorem one_exchange :
    (∀ {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)),
      b.inl ≫ braidingDirac b ≫ b.fst = 0 ∧ b.inl ≫ braidingDirac b ≫ b.snd = (β_ X Y).hom) ∧
    (∀ {X : C} (b : BinaryBicone (X ⊗ X) (X ⊗ X)) (P Q : X ⟶ X),
      along (b.inl ≫ braidingDirac b ≫ b.snd) P Q = Q ≫ twist X ≫ P) :=
  ⟨braidingDirac_blocks, fun b P Q => by rw [(braidingDirac_blocks b).2, along_exchange]⟩

end Pairing

end Ribbon

section Linear

variable {R : Type*} [CommRing R] [Preadditive C] [Linear R C]

/-- **The four-term process** `1 + φ₀ a + φ₁ b + φ₀₁ c`. The photon has `a = σ₀`, `b = σ₁` and
`c = σ₀ σ₁⁻¹`. -/
def fourTerm {Y : C} (a b c : Y ⟶ Y) (φ₀ φ₁ φ₀₁ : R) : Y ⟶ Y :=
  𝟙 Y + φ₀ • a + φ₁ • b + φ₀₁ • c

variable [MonoidalPreadditive C] [MonoidalLinear R C] [RightRigidCategory C] [RibbonCategory C]

/-- The pairing along `m` as a linear map in the second process. -/
noncomputable def alongLin {X Y : C} (m : X ⊗ Y ⟶ X ⊗ Y) (P : X ⟶ X) :
    (Y ⟶ Y) →ₗ[R] (X ⟶ X) where
  toFun := along m P
  map_add' Q Q' := by
    simp [along, ptrR, tensorHom_def, monoidalComp, MonoidalPreadditive.whiskerLeft_add,
      MonoidalPreadditive.add_whiskerRight]
  map_smul' r Q := by simp [along, tensorHom_def, ptrR_smul]

/-- The pairing of a particle with a four-term process is the weighted sum of its four pairings. -/
theorem along_fourTerm {X Y : C} (m : X ⊗ Y ⟶ X ⊗ Y) (P : X ⟶ X) (a b c : Y ⟶ Y)
    (φ₀ φ₁ φ₀₁ : R) :
    along m P (fourTerm a b c φ₀ φ₁ φ₀₁)
      = along m P (𝟙 Y) + φ₀ • along m P a + φ₁ • along m P b + φ₀₁ • along m P c := by
  have h : ∀ Q, along m P Q = alongLin (R := R) m P Q := fun _ => rfl
  simp only [h, fourTerm, map_add, map_smul]

/-- **Observation by a four-term process** (`prop:photon-observation-four-terms`): the pairing is
the weighted sum of four pairings; conjugating the probe does not change it; and if every process on
`X` is a scalar, the probe multiplies every `P` by one scalar. -/
theorem observation_fourTerm {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) :
    (∀ (P : X ⟶ X) (x y z : Y ⟶ Y) (φ₀ φ₁ φ₀₁ : R),
      diracPairing b P (fourTerm x y z φ₀ φ₁ φ₀₁)
        = diracPairing b P (𝟙 Y) + φ₀ • diracPairing b P x + φ₁ • diracPairing b P y
          + φ₀₁ • diracPairing b P z) ∧
    (∀ (P : X ⟶ X) (Q : Y ⟶ Y) (e : Y ≅ Y),
      diracPairing b P (e.hom ≫ Q ≫ e.inv) = diracPairing b P Q) ∧
    ((∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X) →
      ∀ Q : Y ⟶ Y, ∃ κ : R, ∀ P : X ⟶ X, diracPairing b P Q = κ • P) := by
  refine ⟨fun P x y z φ₀ φ₁ φ₀₁ => along_fourTerm _ P x y z φ₀ φ₁ φ₀₁, fun P Q e => ?_,
    fun h Q => ?_⟩
  · rw [(pairing_forms b P _).1, (pairing_forms b P Q).1, interaction_eq, interaction_eq 1 P Q]
    congr 1
    exact probe_conj 1 e Q X
  · obtain ⟨κ, hκ⟩ := h (diracPairing b (𝟙 X) Q)
    exact ⟨κ, fun P => by rw [diracPairing, along_eq_comp, ← diracPairing, hκ]; simp⟩

end Linear

/-- **Repeating the meeting is not repeating the pairing** (`ex:pairing-repeats`). Let `q r = 1` and
let `s` be a crossing with `s² = (q - r) s + 1`. One meeting is `s²` and two meetings are `s⁴`; the
first two items write them in `s` and `1`. Closing the second strand sends `s` to `q²` and `1` to
`q + r`. The last item is the difference between two meetings before one cap and two pairings. -/
theorem repeated_meeting_defect {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q r : R)
    (h : q * r = 1) (s : A) (hs : s * s = (q - r) • s + 1) :
    s ^ 2 = (q - r) • s + 1 ∧
    s ^ 4 = ((q - r) ^ 3 + 2 * (q - r)) • s + ((q - r) ^ 2 + 1) • (1 : A) ∧
    (q + r) * (((q - r) ^ 3 + 2 * (q - r)) * q ^ 2 + ((q - r) ^ 2 + 1) * (q + r))
        - ((q - r) * q ^ 2 + (q + r)) ^ 2
      = (q ^ 2 + 1 + r ^ 2) * (q - r) ^ 2 := by
  have h2 : s ^ 2 = (q - r) • s + 1 := by rw [pow_two, hs]
  refine ⟨h2, ?_, ?_⟩
  · rw [show s ^ 4 = s ^ 2 * s ^ 2 by rw [← pow_add], h2]
    simp only [Algebra.smul_def, map_add, map_mul, map_pow, map_one, map_ofNat, mul_one]
    simp only [Algebra.smul_def] at hs
    generalize hc : algebraMap R A (q - r) = c at *
    have hcs : s * c = c * s := by rw [← hc]; exact (Algebra.commutes _ _).symm
    have e : (c * s + 1) * (c * s + 1) = c * (s * c) * s + 2 * (c * s) + 1 := by noncomm_ring
    rw [e, hcs, show c * (c * s) * s = c * c * (s * s) by noncomm_ring, hs]
    noncomm_ring
  · linear_combination (-q ^ 3 * r + 2 * q ^ 2 * r ^ 2 + q ^ 2 - q * r ^ 3 - 2 * q * r + r ^ 2) * h

end MathlibExt.CategoricalPairing
