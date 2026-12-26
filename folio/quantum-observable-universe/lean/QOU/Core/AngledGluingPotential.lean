import QOU.Core.AngledGluingWalk
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Tactic.Abel

/-!
# Potentials of a finite system of moves

Two injective moves on a finite set carry weights in a commutative group. If every closed walk has
weight `0`, then the weights are the differences of a function: at `d` take the weight of a walk to
`d` from the first element, in some numbering, that has one.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

variable {D : Type*} {R : Type*} [AddCommGroup R] (a : Bool → D → D) (f : Bool → D → R)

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
theorem exists_potential [Finite D] (ha : ∀ b, Function.Injective (a b))
    (h0 : ∀ (d : D) (b : ℕ → Bool) (N : ℕ), walk a d b N = d →
      ∑ j ∈ Finset.range N, f (b j) (walk a d b j) = 0) :
    ∃ u : D → R, ∀ b d, u (a b d) = u d + f b d := by
  obtain ⟨n, ⟨q⟩⟩ := Finite.exists_equiv_fin D
  have z : ∀ d W, Reach a f d d W → W = 0 := fun d W h => by
    obtain ⟨b, N, h1, h2⟩ := h.exists_walk
    rw [h2, h0 d b N h1]
  have hl : ∀ d, ∃ e W, Reach a f e d W ∧ ∀ e' W', Reach a f e' d W' → q e ≤ q e' := fun d => by
    obtain ⟨e, ⟨W, h1⟩, h2⟩ := Set.exists_min_image {e | ∃ W, Reach a f e d W} q
      (Set.toFinite _) ⟨d, 0, .refl⟩
    exact ⟨e, W, h1, fun e' W' h' => h2 e' ⟨W', h'⟩⟩
  choose e u hu hmin using hl
  refine ⟨u, fun b d => ?_⟩
  have s := (Reach.refl (a := a) (f := f) (d := d)).step b
  obtain ⟨V, hV⟩ := Reach.back ha s
  have he : e (a b d) = e d := q.injective
    (le_antisymm (hmin _ _ _ ((hu d).trans s)) (hmin _ _ _ ((hu (a b d)).trans hV)))
  have h1 := z _ _ (s.trans hV)
  have h2 := hu (a b d)
  rw [he] at h2
  obtain ⟨U, hU⟩ := Reach.back ha h2
  have h3 := z _ _ (h2.trans hU)
  have h4 := z _ _ (((hu d).trans s).trans hU)
  rw [zero_add] at h4
  exact add_right_cancel (h3.trans h4.symm)

/-- Minimal periods do not change under an injective change of names. -/
theorem minimalPeriod_eq_of_injective {A B : Type*} {f : A → A} {g : B → B} {φ : A → B}
    (hφ : Function.Injective φ) (h : ∀ a, φ (f a) = g (φ a)) (a : A) :
    Function.minimalPeriod f a = Function.minimalPeriod g (φ a) :=
  Function.minimalPeriod_eq_minimalPeriod_iff.2 fun n => by
    have : φ (f^[n] a) = g^[n] (φ a) := (Function.Semiconj.iterate_right h n) a
    rw [Function.IsPeriodicPt, Function.IsFixedPt, Function.IsPeriodicPt, Function.IsFixedPt,
      ← this, hφ.eq_iff]

end QOU.Core.AngledGluing
