/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.ReadsClass
import BraidKnotOctonion.Topology.PL.Braiding.StabRead

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Stabilisation on the inner side

`Braid m` is the braid group on `m + 1` strands with generators `σ_0, …, σ_{m-1}`. The Markov move
adds a strand after the last one and multiplies by `σ_m^{±1}`. Near the axis of a closed braid the new
strand comes *before* the first one: all generators move up by one (`shift`), and the new letter is
`σ_0^{±1}`. Both give the same closed braid.

The reason is the braid `c = σ_m ⋯ σ_1 σ_0`, which carries the first strand across all others. It
satisfies `c σ_{i+1} = σ_i c`, so conjugation by `c` turns `shift b` into `stab b`. It turns `σ_0`
into `C⁻¹ σ_m C`, where `C = σ_{m-1} ⋯ σ_0`. So `shift b · σ_0^{±1}` is conjugate to
`stab (C b C⁻¹) · σ_m^{±1}`, a stabilisation of a conjugate of `b`.

## What is a DEFINITION here

* `shift m` — `σ_i ↦ σ_{i+1}`.
* `carry m` — the braid `σ_{m-1} ⋯ σ_1 σ_0`.

## What is a THEOREM here

* `carry_shift` — `c · shift b = stab b · c`.
* `close_shift_mul` — a stabilisation on the inner side does not change the closed braid.
* `close_wordBraid_inner` — the same for words, with the new letter at any place.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.LinkCarrier FreeGroup

/-- **All generators move up by one**: a strand is added before the first one. -/
def shift (m : ℕ) : Braid m →* Braid (m + 1) :=
  lift (fun i => σ i.succ)
    (fun i j h => σ_braid _ _ (by simp only [Fin.val_succ]; omega))
    (fun i j h => σ_comm _ _ (by simp only [Fin.val_succ]; omega))

@[simp] theorem shift_σ (m : ℕ) (i : Fin m) : shift m (σ i) = σ i.succ := lift_σ _ _ _ _

theorem stab_shift (m : ℕ) (b : Braid m) : stab (m + 1) (shift m b) = shift (m + 1) (stab m b) := by
  have : (stab (m + 1)).comp (shift m) = (shift (m + 1)).comp (stab m) :=
    hom_ext fun i => by simp
  exact DFunLike.congr_fun this b

/-- **The first strand carried across all others**: `σ_{m-1} ⋯ σ_1 σ_0`. -/
def carry : (m : ℕ) → Braid m
  | 0 => 1
  | m + 1 => σlast m * stab m (carry m)

theorem carry_succ (m : ℕ) : carry (m + 1) = shift m (carry m) * σ 0 := by
  induction m with
  | zero => simp only [carry, _root_.map_one, one_mul, mul_one]; rfl
  | succ m ih =>
    conv_lhs => rw [carry, ih]
    rw [_root_.map_mul, stab_shift, ← mul_assoc, carry, _root_.map_mul, stab_σ]
    congr 2

/-- `σ_m` commutes with the braids on the first `m` strands. -/
theorem last_comm (m : ℕ) (b : Braid m) :
    σlast (m + 1) * stab (m + 1) (stab m b) = stab (m + 1) (stab m b) * σlast (m + 1) := by
  have : (MulAut.conj (σlast (m + 1))).toMonoidHom.comp ((stab (m + 1)).comp (stab m)) =
      (stab (m + 1)).comp (stab m) := hom_ext fun i => by
    simp only [MonoidHom.comp_apply, stab_σ, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [mul_inv_eq_iff_eq_mul]
    exact (σ_comm _ _ (by simp only [Fin.coe_castSucc, Fin.val_last]; omega)).symm
  have h := DFunLike.congr_fun this b
  simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at h
  exact mul_inv_eq_iff_eq_mul.1 h

theorem carry_σ (m : ℕ) (i : Fin m) : carry (m + 1) * σ i.succ = σ i.castSucc * carry (m + 1) := by
  induction m with
  | zero => exact i.elim0
  | succ m ih =>
    induction i using Fin.lastCases with
    | last =>
      have e : (σ (Fin.last m).succ : Braid (m + 2)) = σlast (m + 1) := rfl
      have e' : (σ (Fin.last m).castSucc : Braid (m + 2)) = stab (m + 1) (σlast m) := by
        rw [σlast, stab_σ]
      have hb : σlast (m + 1) * stab (m + 1) (σlast m) * σlast (m + 1) =
          stab (m + 1) (σlast m) * σlast (m + 1) * stab (m + 1) (σlast m) := by
        rw [← e']; exact (σ_braid _ _ (by simp)).symm
      rw [e, e', carry, carry, _root_.map_mul]
      calc _ = σlast (m + 1) * stab (m + 1) (σlast m) *
            (stab (m + 1) (stab m (carry m)) * σlast (m + 1)) := by group
        _ = σlast (m + 1) * stab (m + 1) (σlast m) * σlast (m + 1) *
            stab (m + 1) (stab m (carry m)) := by rw [← last_comm]; group
        _ = _ := by rw [hb]; group
    | cast i =>
      have h := congrArg (stab (m + 1)) (ih i)
      simp only [_root_.map_mul, stab_σ] at h
      rw [carry, mul_assoc]
      rw [show (σ i.castSucc.succ : Braid (m + 2)) = σ i.succ.castSucc from rfl, h, ← mul_assoc,
        ← mul_assoc]
      congr 1
      exact (σ_comm _ _ (by simp only [Fin.coe_castSucc, Fin.val_last]; omega)).symm

/-- **Conjugation by the carrying braid** moves the new strand from the first to the last place. -/
theorem carry_shift (m : ℕ) (b : Braid m) :
    carry (m + 1) * shift m b = stab m b * carry (m + 1) := by
  have : (MulAut.conj (carry (m + 1))).toMonoidHom.comp (shift m) = stab m := hom_ext fun i => by
    simp only [MonoidHom.comp_apply, shift_σ, stab_σ, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [mul_inv_eq_iff_eq_mul]
    exact carry_σ m i
  have h := DFunLike.congr_fun this b
  simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at h
  exact mul_inv_eq_iff_eq_mul.1 h

/-- The carrying braid turns `σ_0` into a conjugate of the last generator. -/
theorem carry_zero (m : ℕ) : carry (m + 1) * σ 0 * (carry (m + 1))⁻¹ =
    (stab m (carry m))⁻¹ * σlast m * stab m (carry m) := by
  have h := carry_shift m (carry m)
  have h1 := carry_succ m
  have h2 : carry (m + 1) = σlast m * stab m (carry m) := rfl
  have h3 : carry (m + 1) * carry (m + 1) = stab m (carry m) * carry (m + 1) * σ 0 := by
    rw [← h, mul_assoc, ← h1]
  have h4 : carry (m + 1) * σ 0 = (stab m (carry m))⁻¹ * (carry (m + 1) * carry (m + 1)) := by
    rw [h3]; group
  rw [h4]
  conv_lhs => rw [show (stab m (carry m))⁻¹ * (carry (m + 1) * carry (m + 1)) * (carry (m + 1))⁻¹ =
    (stab m (carry m))⁻¹ * carry (m + 1) by group]
  rw [h2, mul_assoc]

/-- **A stabilisation on the inner side does not change the closed braid.** -/
theorem close_shift_mul (m : ℕ) (b : Braid m) (e : Bool) :
    close ⟨m + 1, shift m b * (cond e (σ 0) (σ 0)⁻¹)⟩ = close ⟨m, b⟩ := by
  set c := carry (m + 1)
  set C := carry m
  -- conjugation by `stab C * c`
  have key : ∀ x y : Braid (m + 1), c * x * c⁻¹ = (stab m C)⁻¹ * y * stab m C →
      shift m b * x = (stab m C * c)⁻¹ * (stab m (C * b * C⁻¹) * y) * ((stab m C * c)⁻¹)⁻¹ := by
    intro x y h
    have h' : x = c⁻¹ * ((stab m C)⁻¹ * y * stab m C) * c := by rw [← h]; group
    have h2 : shift m b = c⁻¹ * stab m b * c := by
      rw [mul_assoc, ← carry_shift, inv_mul_cancel_left]
    rw [h', h2]
    simp only [_root_.map_mul, _root_.map_inv]
    group
  have h0 : close ⟨m, C * b * C⁻¹⟩ = close ⟨m, b⟩ := Quot.sound (MarkovStep.conj m C b)
  have hz : c * σ 0 * c⁻¹ = (stab m C)⁻¹ * σlast m * stab m C := carry_zero m
  rw [← h0]
  cases e with
  | true =>
    rw [cond_true, key _ _ hz]
    exact (Quot.sound (MarkovStep.conj (m + 1) _ _)).trans (Quot.sound (MarkovStep.stabPos m _))
  | false =>
    have hz' : c * (σ 0)⁻¹ * c⁻¹ = (stab m C)⁻¹ * (σlast m)⁻¹ * stab m C := by
      have := congrArg (·⁻¹) hz
      simp only [mul_inv_rev, inv_inv] at this
      rw [← mul_assoc, ← mul_assoc] at this
      exact this
    rw [cond_false, key _ _ hz']
    exact (Quot.sound (MarkovStep.conj (m + 1) _ _)).trans (Quot.sound (MarkovStep.stabNeg m _))

theorem mk_up {m : ℕ} (l : List (Fin m × Bool)) :
    (QuotientGroup.mk (FreeGroup.mk (l.map up)) : Braid (m + 1)) =
      shift m (QuotientGroup.mk (FreeGroup.mk l)) := by
  induction l with
  | nil => exact (_root_.map_one (shift m)).symm
  | cons x l ih =>
    have e : ∀ {n : ℕ} (y : Fin n × Bool) (l : List (Fin n × Bool)),
        (QuotientGroup.mk (FreeGroup.mk (y :: l)) : Braid n) =
          cond y.2 (σ y.1) (σ y.1)⁻¹ * QuotientGroup.mk (FreeGroup.mk l) := by
      rintro n ⟨i, s⟩ l
      rw [show (i, s) :: l = [(i, s)] ++ l from rfl, ← FreeGroup.mul_mk, QuotientGroup.mk_mul]
      congr 1
      cases s with
      | true => rfl
      | false =>
        rw [show FreeGroup.mk [(i, false)] = (FreeGroup.of i)⁻¹ from rfl, QuotientGroup.mk_inv]
        rfl
    rw [List.map_cons, e, e, ih, _root_.map_mul]
    congr 1
    obtain ⟨i, s⟩ := x
    cases s <;> simp [up]

/-- **A new innermost strand with one letter `σ_0^{±1}`** does not change the closed braid. -/
theorem close_wordBraid_inner {m : ℕ} (u v : List (Fin m × Bool)) (e : Bool) :
    close (wordBraid (u.map up ++ (0, e) :: v.map up)) = close (wordBraid (u ++ v)) := by
  rw [show u.map up ++ ((0 : Fin (m + 1)), e) :: v.map up =
    (u.map up ++ [(0, e)]) ++ v.map up by simp, close_wordBraid_rotate, ← List.append_assoc,
    ← List.map_append, close_wordBraid_rotate u v]
  unfold wordBraid
  rw [← close_shift_mul m _ e]
  rw [← FreeGroup.mul_mk, QuotientGroup.mk_mul, mk_up]
  cases e <;> rfl

end QOU.MathlibExt.PL
