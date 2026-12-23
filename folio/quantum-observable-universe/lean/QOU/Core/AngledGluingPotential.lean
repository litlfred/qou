import QOU.Core.AngledGluingWalk
import Mathlib.Algebra.Order.Group.OrderIso
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Tactic.Linarith

/-!
# Potentials of a finite system of moves

Two injective moves on a finite set carry weights in an ordered ring. If every closed walk has
weight `0`, then the weights are the differences of a function: at `d` take the greatest weight of a
walk that ends at `d`.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

variable {D : Type*} {R : Type*} [CommRing R] (a : Bool → D → D) (f : Bool → D → R)

/-- There is a walk from `d` to `e` of weight `W`. -/
inductive Reach (d : D) : D → R → Prop
  | refl : Reach d d 0
  | step {e : D} {W : R} (b : Bool) : Reach d e W → Reach d (a b e) (W + f b e)

variable {a f}

theorem Reach.trans {d e g : D} {V W : R} (h : Reach a f d e V) (k : Reach a f e g W) :
    Reach a f d g (V + W) := by
  induction k with
  | refl => simpa using h
  | step b _ ih => simpa [add_assoc] using ih.step b

theorem Reach.exists_walk {d e : D} {W : R} (h : Reach a f d e W) :
    ∃ (b : ℕ → Bool) (N : ℕ), walk a d b N = e ∧
      W = ∑ j ∈ Finset.range N, f (b j) (walk a d b j) := by
  induction h with
  | refl => exact ⟨fun _ => true, 0, rfl, by simp⟩
  | @step e W c _ ih =>
    obtain ⟨b, N, h1, h2⟩ := ih
    have w : ∀ j ≤ N, walk a d (Function.update b N c) j = walk a d b j := by
      intro j hj
      induction j with
      | zero => rfl
      | succ j ih => rw [walk, walk, ih (by omega), Function.update_of_ne (by omega)]
    refine ⟨Function.update b N c, N + 1, ?_, ?_⟩
    · rw [walk, w N le_rfl, h1, Function.update_self]
    · rw [Finset.sum_range_succ, w N le_rfl, h1, Function.update_self, h2]
      congr 1
      refine Finset.sum_congr rfl fun j hj => ?_
      have := Finset.mem_range.1 hj
      rw [w j (by omega), Function.update_of_ne (by omega)]

theorem Reach.iterate (b : Bool) (d : D) (m : ℕ) : ∃ W, Reach a f d ((a b)^[m] d) W := by
  induction m with
  | zero => exact ⟨0, .refl⟩
  | succ m ih =>
    obtain ⟨W, h⟩ := ih
    rw [Function.iterate_succ_apply']
    exact ⟨_, h.step b⟩

/-- A walk can be closed up. -/
theorem Reach.back [Finite D] (ha : ∀ b, Function.Injective (a b)) {d e : D} {W : R}
    (h : Reach a f d e W) : ∃ V, Reach a f e d V := by
  induction h with
  | refl => exact ⟨0, .refl⟩
  | @step e W b _ ih =>
    obtain ⟨V, hV⟩ := ih
    have hp := Function.minimalPeriod_pos_of_mem_periodicPts ((ha b).mem_periodicPts e)
    obtain ⟨U, hU⟩ := Reach.iterate (a := a) (f := f) b (a b e)
      (Function.minimalPeriod (a b) e - 1)
    rw [← Function.iterate_succ_apply, show (Function.minimalPeriod (a b) e - 1).succ =
      Function.minimalPeriod (a b) e by omega, Function.iterate_minimalPeriod] at hU
    exact ⟨_, hU.trans hV⟩

/-- **Weights whose closed walks have weight `0` are differences of a potential.** -/
theorem exists_potential [LinearOrder R] [IsStrictOrderedRing R] [Finite D]
    (ha : ∀ b, Function.Injective (a b))
    (h0 : ∀ (d : D) (b : ℕ → Bool) (N : ℕ), walk a d b N = d →
      ∑ j ∈ Finset.range N, f (b j) (walk a d b j) = 0) :
    ∃ u : D → R, ∀ b d, u (a b d) = u d + f b d := by
  have z : ∀ d W, Reach a f d d W → W = 0 := fun d W h => by
    obtain ⟨b, N, h1, h2⟩ := h.exists_walk
    rw [h2, h0 d b N h1]
  have hfin : ∀ d, {W | ∃ e, Reach a f e d W}.Finite := fun d => by
    have : {W | ∃ e, Reach a f e d W} = ⋃ e, {W | Reach a f e d W} := by
      ext
      simp
    rw [this]
    refine Set.finite_iUnion fun e => Set.Subsingleton.finite fun V hV W hW => ?_
    obtain ⟨U, hU⟩ := Reach.back ha hV
    linarith [z _ _ (Reach.trans hV hU), z _ _ (Reach.trans hW hU)]
  have hl : ∀ d, ∃ u, IsGreatest {W | ∃ e, Reach a f e d W} u := fun d => by
    obtain ⟨u, h1, h2⟩ := Set.exists_max_image _ id (hfin d) ⟨0, d, .refl⟩
    exact ⟨u, h1, h2⟩
  choose u hu using hl
  refine ⟨u, fun b d => le_antisymm ?_ ((hu _).2 ?_)⟩
  · obtain ⟨e, he⟩ := (hu (a b d)).1
    obtain ⟨V, hV⟩ := Reach.back ha (Reach.refl.step (a := a) (f := f) (d := d) b)
    have h1 := z _ _ ((Reach.refl.step b).trans hV)
    have h2 := (hu d).2 ⟨e, he.trans hV⟩
    linarith
  · obtain ⟨e, he⟩ := (hu d).1
    exact ⟨e, he.step b⟩

/-- Minimal periods do not change under an injective change of names. -/
theorem minimalPeriod_eq_of_injective {A B : Type*} {f : A → A} {g : B → B} {φ : A → B}
    (hφ : Function.Injective φ) (h : ∀ a, φ (f a) = g (φ a)) (a : A) :
    Function.minimalPeriod f a = Function.minimalPeriod g (φ a) :=
  Function.minimalPeriod_eq_minimalPeriod_iff.2 fun n => by
    have : φ (f^[n] a) = g^[n] (φ a) := (Function.Semiconj.iterate_right h n) a
    rw [Function.IsPeriodicPt, Function.IsFixedPt, Function.IsPeriodicPt, Function.IsFixedPt,
      ← this, hφ.eq_iff]

end QOU.Core.AngledGluing
