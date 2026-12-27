/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.ProtonStrandRigidity
import MathlibExt.LabelledCrossings
import Mathlib.Data.Fintype.Perm
import Mathlib.RingTheory.Idempotents

/-!
# QOU.MassTheory.ProtonThreeColours — three different colours read `6` on the proton word

Three strands carry three different colours. The state space is a sum over the orders of the colours
along the strands, with projections `P x`, and a crossing sends the part of one order to the part of
another. This is all that is used of the crossings, so the results hold for every `q`.

* `trace_eq_zero`: a trace vanishes on every word that fixes no order. A word whose strands are permuted
  has no diagonal part, because the colours are different.
* `proton_word_eq_one`: if each order occurs with multiplicity one, the proton word acts as the identity.
  It is the commutator of the two double crossings, and these are numbers on each order.
* `three_colours`: with three different colours the trace is `6` on the proton word, and `0` on the
  figure-eight word, on the electron, on the muon and on both tau words.
* `three_colours_model`: a model over any commutative ring, in which exchanging colours
  `i` and `j` has an arbitrary invertible weight `r i j`.

The number `6` counts orders. It is also the value on three unlinked strands (`trace_one`), so it does not
detect the linking. Nothing here says why the proton law should subtract it, or with what factor. No
measured value appears.
-/

namespace QOU.MassTheory.ProtonThreeColours

open Equiv MathlibExt.LabelledCrossings QOU.MassTheory.ProtonStrandRigidity

section General

variable {A X : Type*} [Ring A] {P : X → A}

/-- `u` sends the part of order `x` to the part of order `s x`. -/
def Carries (P : X → A) (u : A) (s : Perm X) : Prop := ∀ x, u * P x = P (s x) * u

theorem Carries.mul {u v : A} {s t : Perm X} (hu : Carries P u s) (hv : Carries P v t) :
    Carries P (u * v) (s * t) := fun x ↦ by
  rw [mul_assoc, hv x, ← mul_assoc, hu, mul_assoc, Perm.mul_apply]

theorem Carries.one : Carries P 1 1 := fun x ↦ by rw [one_mul, mul_one, Perm.one_apply]

theorem Carries.pow {u : A} {s : Perm X} (hu : Carries P u s) (n : ℕ) :
    Carries P (u ^ n) (s ^ n) := by
  induction n with
  | zero => simpa only [pow_zero] using Carries.one
  | succ n ih => simpa only [pow_succ] using ih.mul hu

theorem Carries.inv {u : Aˣ} {s : Perm X} (hu : Carries P (u : A) s) :
    Carries P (↑u⁻¹ : A) s⁻¹ := fun x ↦ by
  have h := hu (s⁻¹ x)
  rw [Perm.inv_def, Equiv.apply_symm_apply] at h
  rw [Units.inv_mul_eq_iff_eq_mul, ← mul_assoc, Perm.inv_def, h, Units.mul_inv_cancel_right]

variable [Fintype X]

/-- **Words that permute the strands are not seen.** -/
theorem trace_eq_zero {B : Type*} [AddCommMonoid B] (hP : CompleteOrthogonalIdempotents P)
    {ψ : A →+ B} (cyc : ∀ y z, ψ (y * z) = ψ (z * y)) {u : A} {s : Perm X} (hu : Carries P u s)
    (hs : ∀ x, s x ≠ x) : ψ u = 0 := by
  rw [← mul_one u, ← hP.complete, Finset.mul_sum, map_sum]
  refine Finset.sum_eq_zero fun x _ ↦ ?_
  rw [← (hP.idem x).eq, ← mul_assoc, hu x, mul_assoc, cyc, mul_assoc, hP.ortho (hs x).symm,
    mul_zero, map_zero]

/-- On orders of multiplicity one, two elements that fix every order commute. -/
theorem commute_of_fixes {R : Type*} [CommRing R] [Algebra R A]
    (hP : CompleteOrthogonalIdempotents P) (one : ∀ x z, ∃ c : R, P x * z * P x = c • P x)
    {y z : A} (hy : Carries P y 1) (hz : Carries P z 1) : y * z = z * y := by
  have key : ∀ {w : A}, Carries P w 1 → ∀ x, ∃ c : R, w * P x = c • P x := fun {w} hw x ↦ by
    obtain ⟨c, hc⟩ := one x w
    refine ⟨c, ?_⟩
    rw [← hc, ← (show w * P x = P x * w from hw x), mul_assoc, (hP.idem x).eq]
  rw [← mul_one (y * z), ← mul_one (z * y), ← hP.complete, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ ↦ ?_
  obtain ⟨c, hc⟩ := key hy x
  obtain ⟨d, hd⟩ := key hz x
  rw [mul_assoc, mul_assoc, hc, hd, mul_smul_comm, mul_smul_comm, hc, hd, smul_comm]

/-- **The proton word is the identity on orders of multiplicity one**, when a crossing exchanges two
colours and so its square fixes every order. -/
theorem proton_word_eq_one {R : Type*} [CommRing R] [Algebra R A]
    (hP : CompleteOrthogonalIdempotents P) (one : ∀ x z, ∃ c : R, P x * z * P x = c • P x)
    {a b : Aˣ} (H : a * b * a = b * a * b) {s t : Perm X} (ha : Carries P (a : A) s)
    (hb : Carries P (b : A) t) (hs : s ^ 2 = 1) (ht : t ^ 2 = 1) : (a * b⁻¹) ^ 3 = 1 := by
  have e : a ^ 2 * b ^ 2 = b ^ 2 * a ^ 2 := Units.ext <| by
    simpa only [Units.val_mul, Units.val_pow_eq_pow_val] using
      commute_of_fixes hP one (hs ▸ ha.pow 2) (ht ▸ hb.pow 2)
  rw [borromean_eq_commutator H, e, mul_inv_cancel_right, mul_inv_cancel]

/-- The value on unlinked strands is the number of orders. -/
theorem trace_one {B : Type*} [Ring B] (hP : CompleteOrthogonalIdempotents P) {ψ : A →+ B}
    (unit : ∀ x, ψ (P x) = 1) : ψ 1 = Fintype.card X := by
  rw [← hP.complete, map_sum, Finset.sum_congr rfl fun x _ ↦ unit x, Finset.sum_const,
    nsmul_one, Finset.card_univ]

end General

/-- Exchange the colours on the strands `i` and `j`. -/
def exchange (i j : Fin 3) : Perm Order := Equiv.mulRight (swap i j)

/-- **Three different colours.** Let `a`, `b` be the two crossings, each exchanging the colours of two
neighbouring strands, let every order have multiplicity one, and let `ψ` be a trace that is `1` on each
order. Then `ψ` is `6` on the proton word `(a b⁻¹)³`, and `0` on the figure-eight word `(a b⁻¹)²`, on the
electron `a b a`, on the muon `a⁴ b⁻¹` and on the tau words `a² b⁻¹ a b⁻¹` and `a⁶ b⁻¹`. -/
theorem three_colours {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {P : Order → A}
    (hP : CompleteOrthogonalIdempotents P) (one : ∀ x z, ∃ c : R, P x * z * P x = c • P x)
    {a b : Aˣ} (H : a * b * a = b * a * b) (ha : Carries P (a : A) (exchange 0 1))
    (hb : Carries P (b : A) (exchange 1 2)) {ψ : A →+ R} (cyc : ∀ y z, ψ (y * z) = ψ (z * y))
    (unit : ∀ x, ψ (P x) = 1) :
    ψ ((a * b⁻¹) ^ 3 : Aˣ) = 6 ∧ ψ ((a * b⁻¹) ^ 2 : Aˣ) = 0 ∧ ψ (a * b * a : Aˣ) = 0 ∧
      ψ (a ^ 4 * b⁻¹ : Aˣ) = 0 ∧ ψ (a ^ 2 * b⁻¹ * a * b⁻¹ : Aˣ) = 0 ∧
      ψ (a ^ 6 * b⁻¹ : Aˣ) = 0 := by
  have hc := hb.inv
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [proton_word_eq_one hP one H ha hb (by decide) (by decide), Units.val_one,
      trace_one hP unit, Fintype.card_perm, Fintype.card_fin]
    norm_num [Nat.factorial]
  · push_cast
    exact trace_eq_zero hP cyc ((ha.mul hc).pow 2) (by decide)
  · push_cast
    exact trace_eq_zero hP cyc ((ha.mul hb).mul ha) (by decide)
  · push_cast
    exact trace_eq_zero hP cyc ((ha.pow 4).mul hc) (by decide)
  · push_cast
    exact trace_eq_zero hP cyc ((((ha.pow 2).mul hc).mul ha).mul hc) (by decide)
  · push_cast
    exact trace_eq_zero hP cyc ((ha.pow 6).mul hc) (by decide)

/-- **A model.** For every commutative ring and all invertible weights `r i j` of the exchange of colours
`i` and `j`, the hypotheses of `three_colours` hold on the functions on the six orders. -/
theorem three_colours_model {R : Type*} [CommRing R] (r : Fin 3 → Fin 3 → Rˣ) :
    let a := crossing r 0 1
    let b := crossing r 1 2
    readout ((a * b⁻¹) ^ 3 : (Op R)ˣ).val = 6 ∧ readout ((a * b⁻¹) ^ 2 : (Op R)ˣ).val = 0 ∧
      readout (a * b * a : (Op R)ˣ).val = 0 ∧ readout (a ^ 4 * b⁻¹ : (Op R)ˣ).val = 0 ∧
      readout (a ^ 2 * b⁻¹ * a * b⁻¹ : (Op R)ˣ).val = 0 ∧
      readout (a ^ 6 * b⁻¹ : (Op R)ˣ).val = 0 :=
  three_colours proj_complete proj_multiplicity_one (crossing_braid r) (crossing_mul_proj r 0 1)
    (crossing_mul_proj r 1 2) readout_mul_comm readout_proj

end QOU.MassTheory.ProtonThreeColours
