import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.IntUnitsPower
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Linear equations for signs

Unknown signs `x f` and equations `∏ f, x f ^ a e f = s e`. They have a solution if every product of
equations in which each unknown appears an even number of times has right-hand side `1`. This is the
solvability criterion for linear equations over the field with two elements.
-/

set_option autoImplicit false

theorem Int.prod_neg_one_uzpow {ι : Type*} (A : Finset ι) (g : ι → ZMod 2) :
    ∏ i ∈ A, (-1 : ℤˣ) ^ g i = (-1 : ℤˣ) ^ ∑ i ∈ A, g i := by
  induction A using Finset.cons_induction with
  | empty => simp
  | cons i A hi ih => rw [Finset.prod_cons, ih, Finset.sum_cons, uzpow_add]

theorem Int.exists_units_prod_pow_eq {E F : Type*} [Fintype E] [DecidableEq E] [Fintype F]
    (a : E → F → ℕ) (s : E → ℤˣ)
    (h : ∀ A : Finset E, (∀ f, Even (∑ e ∈ A, a e f)) → ∏ e ∈ A, s e = 1) :
    ∃ x : F → ℤˣ, ∀ e, ∏ f, x f ^ a e f = s e := by
  let b : E → ZMod 2 := fun e => if s e = 1 then 0 else 1
  have hs : ∀ e, s e = (-1 : ℤˣ) ^ b e := fun e => by
    rcases Int.units_eq_one_or (s e) with u | u
    · simp only [b, u, if_true, uzpow_zero]
    · simp only [b, u, if_neg (by decide : ¬(-1 : ℤˣ) = 1), uzpow_one]
  let c : F → E → ZMod 2 := fun f e => a e f
  by_cases hb : b ∈ Submodule.span (ZMod 2) (Set.range c)
  · obtain ⟨x, hx⟩ := (Submodule.mem_span_range_iff_exists_fun _).1 hb
    refine ⟨fun f => (-1 : ℤˣ) ^ x f, fun e => ?_⟩
    rw [hs, ← hx, Finset.sum_apply, ← Int.prod_neg_one_uzpow]
    refine Finset.prod_congr rfl fun f _ => ?_
    simp only [Pi.smul_apply, smul_eq_mul, c]
    rw [uzpow_mul, uzpow_natCast]
  · obtain ⟨φ, h1, h2⟩ := Submodule.exists_le_ker_of_notMem hb
    refine absurd ?_ h1
    have e1 : ∀ v : E → ZMod 2, φ v = ∑ e with φ (Pi.single e 1) = 1, v e := fun v => by
      rw [LinearMap.pi_apply_eq_sum_univ φ v, Finset.sum_filter]
      refine Finset.sum_congr rfl fun e _ => ?_
      have : (Pi.single e 1 : E → ZMod 2) = fun j => if e = j then 1 else 0 := by
        ext j
        simp [Pi.single_apply, eq_comm]
      rw [this, smul_eq_mul]
      have z : ∀ u : ZMod 2, u = 0 ∨ u = 1 := by decide
      rcases z (φ fun j => if e = j then 1 else 0) with u | u <;> rw [u] <;> simp
    have e2 := h {e | φ (Pi.single e 1) = 1} fun f => by
      have := h2 (Submodule.subset_span ⟨f, rfl⟩)
      rw [LinearMap.mem_ker, e1] at this
      rw [← ZMod.natCast_eq_zero_iff_even]
      push_cast
      exact this
    rw [Finset.prod_congr rfl fun e _ => hs e, Int.prod_neg_one_uzpow, ← e1] at e2
    have z : ∀ u : ZMod 2, (-1 : ℤˣ) ^ u = 1 → u = 0 := by decide
    exact z _ e2
