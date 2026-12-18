import MathlibExt.VoltageGood
import Mathlib.Data.ZMod.QuotientGroup

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `VoltageGraph` — counting the cycles of a voltage lift

Thread "Close the Bring surface gaps", bean `qou-gu23`, stage 3b of the hypermap port.

The Riemann–Hurwitz formula for a regular cover of hypermaps is a cycle count. A base cycle of
length `ℓ` whose local monodromy has order `m` lifts to `|G| / m` cycles of length `ℓ m`. This
file proves that count in the form used later:

* `card_sameCycle`: the cycle through `x` has `minimalPeriod π x` elements.
* `sum_cycles`: summing a cycle-invariant weight `f` once per cycle equals `∑ₓ f x / ℓ(x)`.
* `numCycles_eq_sum`: `numCycles π = ∑ₓ 1 / ℓ(x)`.
* `minimalPeriod_liftPerm`: the lifted cycle through `(g, e)` has length `ℓ(e) · ord(mon e)`.
* `numCycles_liftPerm`: `numCycles (lift p ν) = |G| · ∑_{p-cycles c} 1 / ord(mon c)`.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace VoltageGraph

open Equiv VoltageLift Function
open Hypermap (numCycles)

section Cyc

variable {α : Type*} [Fintype α]

open Classical in
/-- The cycle through `x` has `minimalPeriod π x` elements. -/
theorem card_sameCycle (π : Perm α) (x : α) :
    (Finset.univ.filter (fun y => π.SameCycle x y)).card = minimalPeriod π x := by
  have h1 : minimalPeriod π x = Nat.card (MulAction.orbit (Subgroup.zpowers π) x) := by
    rw [Nat.card_congr (MulAction.orbitZPowersEquiv π x), Nat.card_zmod]; rfl
  rw [h1, ← Nat.card_eq_finsetCard]
  apply Nat.card_congr
  apply Equiv.subtypeEquivRight
  intro y
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, MulAction.mem_orbit_iff,
    Subtype.exists, Subgroup.mem_zpowers_iff]
  constructor
  · rintro ⟨i, hi⟩; exact ⟨π ^ i, ⟨i, rfl⟩, hi⟩
  · rintro ⟨g, ⟨i, rfl⟩, hi⟩; exact ⟨i, hi⟩

theorem minimalPeriod_eq_of_sameCycle {π : Perm α} {x y : α} (h : π.SameCycle x y) :
    minimalPeriod π x = minimalPeriod π y := by
  classical
  rw [← card_sameCycle, ← card_sameCycle]
  congr 1; ext z
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h' => h.symm.trans h', fun h' => h.trans h'⟩

/-- A `π`-invariant function is constant on cycles. -/
theorem eq_of_sameCycle_of_invariant {β : Type*} {π : Perm α} (f : α → β)
    (hf : ∀ x, f (π x) = f x) {x y : α} (h : π.SameCycle x y) : f x = f y := by
  obtain ⟨i, -, rfl⟩ := h.exists_pow_eq'
  clear h
  induction i with
  | zero => rfl
  | succ i ih => rw [pow_succ', Perm.mul_apply, hf, ih]

open Classical in
/-- **Summing over cycles.** -/
theorem sum_cycles (π : Perm α) (f : α → ℚ) (hf : ∀ x, f (π x) = f x) :
    ∑ q : Quotient (Perm.SameCycle.setoid π), f q.out =
      ∑ x, f x / minimalPeriod π x := by
  rw [← Finset.sum_fiberwise Finset.univ (fun x => (Quotient.mk (Perm.SameCycle.setoid π) x))]
  refine Finset.sum_congr rfl fun q _ => ?_
  induction q using Quotient.inductionOn with
  | h x₀ =>
  have hout : π.SameCycle (Quotient.mk (Perm.SameCycle.setoid π) x₀).out x₀ :=
    Quotient.mk_out (s := Perm.SameCycle.setoid π) x₀
  have hfib : Finset.univ.filter
      (fun x => Quotient.mk (Perm.SameCycle.setoid π) x = Quotient.mk _ x₀) =
      Finset.univ.filter (fun y => π.SameCycle x₀ y) := by
    ext y
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => (Quotient.exact h).symm, fun h => Quotient.sound h.symm⟩
  rw [hfib, eq_of_sameCycle_of_invariant f hf hout]
  rw [Finset.sum_congr rfl (g := fun _ => f x₀ / minimalPeriod π x₀) (fun y hy => by
    have hy' : π.SameCycle x₀ y := (Finset.mem_filter.1 hy).2
    rw [← eq_of_sameCycle_of_invariant f hf hy', ← minimalPeriod_eq_of_sameCycle hy'])]
  rw [Finset.sum_const, card_sameCycle, nsmul_eq_mul]
  have hP : (minimalPeriod π x₀ : ℚ) ≠ 0 := by exact_mod_cast (minimalPeriod_pos' π x₀).ne'
  rw [← mul_div_assoc, mul_div_cancel_left₀ _ hP]

/-- **Counting cycles.** `numCycles π = ∑ₓ 1 / ℓ(x)`. -/
theorem numCycles_eq_sum (π : Perm α) :
    (numCycles π : ℚ) = ∑ x, (1 : ℚ) / minimalPeriod π x := by
  classical
  rw [← sum_cycles π (fun _ => 1) (fun _ => rfl)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, numCycles,
    Nat.card_eq_fintype_card]

end Cyc

section Lift

variable {G E : Type*} [Group G]

instance [Fintype G] [Fintype E] : Fintype (Lift G E) := inferInstanceAs (Fintype (G × E))
instance [DecidableEq G] [DecidableEq E] : DecidableEq (Lift G E) :=
  inferInstanceAs (DecidableEq (G × E))

theorem orderOf_inv_mul_mul (g x : G) : orderOf (g⁻¹ * x * g) = orderOf x := by
  have := orderOf_injective (MulAut.conj g⁻¹).toMonoidHom (MulAut.conj g⁻¹).injective x
  simpa using this

variable [Fintype E]

/-- The order of the local monodromy is constant along a cycle. -/
theorem orderOf_mon_apply (p : Perm E) (ν : E → G) (e : E) :
    orderOf (mon p ν (p e)) = orderOf (mon p ν e) := by
  rw [mon_apply, orderOf_inv_mul_mul]

omit [Fintype E] in
theorem walk_mul_period [Finite E] (p : Perm E) (ν : E → G) (e : E) (j : ℕ) :
    walk p ν (minimalPeriod p e * j) e = (mon p ν e) ^ j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.mul_succ, walk_add, ih, pow_mul,
      Perm.pow_apply_eq_self_of_apply_eq_self (pow_period_apply p e), pow_succ]
    rfl

omit [Fintype E] in
theorem liftPerm_pow_eq_self_iff (p : Perm E) (ν : E → G) (k : ℕ) (x : Lift G E) :
    ((liftPerm p ν) ^ k) x = x ↔ (p ^ k) x.2 = x.2 ∧ walk p ν k x.2 = 1 := by
  rw [liftPerm_pow_apply]
  constructor
  · intro h
    have h1 : x.1 * walk p ν k x.2 = x.1 := congrArg (fun y : Lift G E => y.1) h
    exact ⟨congrArg (fun y : Lift G E => y.2) h, mul_eq_left.1 h1⟩
  · rintro ⟨h2, h1⟩
    exact Lift.ext' (by simp [h1]) h2

/-- **Lifted cycle length.** -/
theorem minimalPeriod_liftPerm [Finite G] (p : Perm E) (ν : E → G) (x : Lift G E) :
    minimalPeriod (liftPerm p ν) x = minimalPeriod p x.2 * orderOf (mon p ν x.2) := by
  set P := minimalPeriod p x.2 with hPdef
  set m := orderOf (mon p ν x.2) with hm
  have hP : 0 < P := minimalPeriod_pos' p x.2
  have hiff : ∀ k, IsPeriodicPt (liftPerm p ν) k x ↔ P * m ∣ k := by
    intro k
    rw [IsPeriodicPt, IsFixedPt, Perm.iterate_eq_pow, liftPerm_pow_eq_self_iff]
    have hp : ∀ k, (p ^ k) x.2 = x.2 ↔ P ∣ k := fun k => by
      rw [← isPeriodicPt_iff_minimalPeriod_dvd, IsPeriodicPt, IsFixedPt, Perm.iterate_eq_pow]
    constructor
    · rintro ⟨h2, h1⟩
      obtain ⟨j, rfl⟩ := (hp k).1 h2
      rw [walk_mul_period, ← orderOf_dvd_iff_pow_eq_one] at h1
      exact Nat.mul_dvd_mul_left P h1
    · intro h
      obtain ⟨j, rfl⟩ := (dvd_mul_right P m).trans h
      refine ⟨(hp _).2 (dvd_mul_right P j), ?_⟩
      rw [walk_mul_period, ← orderOf_dvd_iff_pow_eq_one]
      exact (Nat.mul_dvd_mul_iff_left hP).1 h
  exact Nat.dvd_antisymm (isPeriodicPt_iff_minimalPeriod_dvd.1 ((hiff _).2 dvd_rfl))
    ((hiff _).1 (isPeriodicPt_minimalPeriod _ _))

open Classical in
/-- **Cycles of a lift.** `numCycles (lift p ν) = |G| · ∑_{p-cycles c} 1 / ord(mon c)`. -/
theorem numCycles_liftPerm [Fintype G] (p : Perm E) (ν : E → G) :
    (numCycles (liftPerm p ν) : ℚ) =
      Fintype.card G * ∑ q : Quotient (Perm.SameCycle.setoid p),
        (1 : ℚ) / orderOf (mon p ν q.out) := by
  rw [numCycles_eq_sum, sum_cycles p (fun e => (1 : ℚ) / orderOf (mon p ν e))
    (fun e => by simp only [orderOf_mon_apply])]
  have hsum : ∑ x : Lift G E, (1 : ℚ) / minimalPeriod (liftPerm p ν) x =
      ∑ x : G × E, (1 : ℚ) / minimalPeriod (liftPerm p ν) x := rfl
  rw [hsum, Fintype.sum_prod_type]
  simp only [minimalPeriod_liftPerm]
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  congr 1
  refine Finset.sum_congr rfl fun e _ => ?_
  push_cast
  rw [div_div, mul_comm]

end Lift

end VoltageGraph
