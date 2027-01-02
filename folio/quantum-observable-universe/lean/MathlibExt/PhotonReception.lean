/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalPairing

set_option autoImplicit false

/-!
# Sending and receiving: the pairing with the other strand left open

A process `R` on `X` is a receptor and a process `Q` on `Y` is what arrives. Sending leaves the
strand `X` open, `⟨R | Q⟩ : X ⟶ X`. Receiving leaves the strand `Y` open, `⟨Q | R⟩ : Y ⟶ Y`.

* `reception_statement`: the closed numbers agree; the receptor acts on what arrives as one filter
  that commutes with every process on `Y`; two receptors can be passed in either order; turns made
  on the way pass through the receptor and can be undone after it.
* `tuned_statement`: what a receptor does when its filter is a projection.
-/

namespace MathlibExt.PhotonReception

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory Limits
open RibbonTrace CategoricalTime CategoricalPairing

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C]

/-- **The filter of a receptor**: what the closed strand `X`, carrying `R`, does to the open strand
`Y`. -/
noncomputable def filter {X Y : C} (b : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) : Y ⟶ Y :=
  diracPairing b (𝟙 Y) R

/-- The filter runs before or after what arrives. -/
theorem reception_eq {X Y : C} (b : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) (Q : Y ⟶ Y) :
    diracPairing b Q R = filter b R ≫ Q ∧ diracPairing b Q R = Q ≫ filter b R :=
  (pairing_forms b Q R).2.2.1

/-- The filter commutes with every process on the open strand. -/
theorem filter_comm {X Y : C} (b : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) (Q : Y ⟶ Y) :
    filter b R ≫ Q = Q ≫ filter b R :=
  (reception_eq b R Q).1.symm.trans (reception_eq b R Q).2

/-- **Sending and receiving** (`prop:photon-sending-receiving`). -/
theorem reception_statement {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X))
    (b' : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) (Q : Y ⟶ Y) :
    trR (diracPairing b' Q R) = trR (diracPairing b R Q) ∧
    (diracPairing b' Q R = filter b' R ≫ Q ∧ ∀ f : Y ⟶ Y, filter b' R ≫ f = f ≫ filter b' R) ∧
    (∀ {X' : C} (b'' : BinaryBicone (Y ⊗ X') (X' ⊗ Y)) (R' : X' ⟶ X'),
      diracPairing b'' (diracPairing b' Q R) R' = diracPairing b' (diracPairing b'' Q R') R) ∧
    ∀ n : ℤ, diracPairing b' ((turns n Y).asIso.hom ≫ Q) R = (turns n Y).asIso.hom ≫ diracPairing b' Q R ∧
      (turns (-n) Y).asIso.hom ≫ diracPairing b' ((turns n Y).asIso.hom ≫ Q) R = diracPairing b' Q R := by
  have ht : ∀ n : ℤ, diracPairing b' ((turns n Y).asIso.hom ≫ Q) R
      = (turns n Y).asIso.hom ≫ diracPairing b' Q R := fun n => by
    rw [(reception_eq b' R _).2, (reception_eq b' R Q).2, Category.assoc]
  refine ⟨(pairing_forms b R Q).2.2.2.2.2 b', ⟨(reception_eq b' R Q).1, filter_comm b' R⟩,
    fun b'' R' => ?_, fun n => ⟨ht n, ?_⟩⟩
  · rw [(reception_eq b'' R' _).2, (reception_eq b' R Q).2, (reception_eq b' R _).2,
      (reception_eq b'' R' Q).2, Category.assoc, Category.assoc, filter_comm b' R]
  · have h1 : (turns (-n) Y).asIso.hom ≫ (turns n Y).asIso.hom = 𝟙 Y := by
      have h : turns n Y * turns (-n) Y = 1 := by
        rw [turns_eq_zpow, turns_eq_zpow, ← zpow_add, add_neg_cancel, zpow_zero]
      exact congrArg (fun u => u.asIso.hom) h
    rw [ht, ← Category.assoc, h1, Category.id_comp]

/-- **A tuned receptor** (`def:tuned-receptor`): its filter is the channel `e`, a projection. -/
def IsTuned {X Y : C} (b : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) (e : Y ⟶ Y) : Prop :=
  e ≫ e = e ∧ filter b R = e

/-- **A tuned receptor passes one channel** (`prop:tuned-reception`). Let `R` be tuned to `e`. What
passes is the part of `Q` in the channel `e`; passing a second time changes nothing; what has no
part in the channel is not received; and two arrivals with the same part are received alike. -/
theorem tuned_statement {X Y : C} (b : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) (e : Y ⟶ Y)
    (ht : IsTuned b R e) (Q : Y ⟶ Y) :
    diracPairing b Q R = e ≫ Q ∧
    diracPairing b (diracPairing b Q R) R = diracPairing b Q R ∧
    ∀ Q' : Y ⟶ Y, diracPairing b Q R = diracPairing b Q' R ↔ e ≫ Q = e ≫ Q' := by
  obtain ⟨he, hR⟩ := ht
  have h : ∀ Q, diracPairing b Q R = e ≫ Q := fun Q => by rw [(reception_eq b R Q).1, hR]
  exact ⟨h Q, by rw [h, h, ← Category.assoc, he], fun Q' => by rw [h, h]⟩

end MathlibExt.PhotonReception
