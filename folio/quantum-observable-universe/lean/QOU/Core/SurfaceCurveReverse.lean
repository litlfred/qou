/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.SurfacePeriods

/-!
# The reversed curve on a triangulated surface

`Curve.reverse` runs through the same segments in the opposite direction. Its periods and its
intersection numbers are the negatives (`eval_reverse`, `reverse_crossing`, `crossing_reverse`). So
a symplectic basis stays one when both curves of some of the pairs are reversed
(`IsSymplecticBasis.signs`). -/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

namespace Sides

open Finset

variable {D : Type*} {S : Sides D} {M : Type*} [AddCommGroup M] {R : Type*} [CommRing R]

theorem exit_not_exit (b : Bool) (d : D) : S.exit (!b) (S.exit b d) = d := by
  cases b <;> simp [exit, S.rot_rot_rot]

/-- The curve in the opposite direction. -/
def Curve.reverse (C : S.Curve) : S.Curve where
  start := S.cross C.start
  turns j := !C.turns (C.length - 1 - j)
  length := C.length
  closed := by
    have h : ∀ j ≤ C.length, walk S.move (S.cross C.start) (fun j =>
        !C.turns (C.length - 1 - j)) j =
        S.cross (walk S.move C.start C.turns (C.length - j)) := fun j => by
      induction j with
      | zero => intro _; rw [Nat.sub_zero, C.closed]; rfl
      | succ j ih =>
        intro hj
        obtain ⟨i, hi⟩ : ∃ i, C.length - j = i + 1 := ⟨C.length - j - 1, by omega⟩
        rw [walk, ih (by omega), hi, show C.length - 1 - j = i by omega,
          show C.length - (j + 1) = i by omega]
        exact congrArg S.cross ((congrArg (S.exit _) (S.cross_cross _)).trans (exit_not_exit _ _))
    rw [h _ le_rfl, Nat.sub_self]; rfl

theorem Curve.walk_reverse (C : S.Curve) : ∀ j ≤ C.length,
    walk S.move C.reverse.start C.reverse.turns j =
      S.cross (walk S.move C.start C.turns (C.length - j)) := fun j => by
  induction j with
  | zero => intro _; rw [Nat.sub_zero, C.closed]; rfl
  | succ j ih =>
    intro hj
    obtain ⟨i, hi⟩ : ∃ i, C.length - j = i + 1 := ⟨C.length - j - 1, by omega⟩
    rw [walk, ih (by omega), hi, show C.length - (j + 1) = i by omega,
      show C.reverse.turns j = !C.turns i from
        congrArg (fun k => !C.turns k) (show C.length - 1 - j = i by omega)]
    exact congrArg S.cross ((congrArg (S.exit _) (S.cross_cross _)).trans (exit_not_exit _ _))

theorem Curve.eval_reverse (C : S.Curve) (c : D → M) : C.reverse.eval c = -C.eval c := by
  have h1 : ∀ b d, S.arc c (!b) (S.exit b d) = -S.arc c b d := fun b d => by
    have h2 : S.exit b (S.exit b d) = S.exit (!b) d := by
      cases b <;> simp [exit, S.rot_rot_rot]
    rw [arc, arc, Bool.not_not, h2]
    cases b <;> simp [sgn]
  have h3 : C.eval c = ∑ j ∈ range C.length, S.arc c (C.turns j) (walk S.move C.start C.turns j) :=
      rfl
  have h4 : C.reverse.eval c = ∑ j ∈ range C.length,
      S.arc c (C.reverse.turns j) (walk S.move C.reverse.start C.reverse.turns j) := rfl
  rw [h4, h3, ← sum_range_reflect, ← sum_neg_distrib]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  obtain ⟨i, hi⟩ : ∃ i, C.length = i + 1 + j := ⟨C.length - 1 - j, by omega⟩
  rw [C.walk_reverse _ (by omega), show C.length - (C.length - 1 - j) = j + 1 by omega,
    show C.reverse.turns (C.length - 1 - j) = !C.turns j from
      congrArg (fun k => !C.turns k) (by omega)]
  exact (congrArg (S.arc c _) (S.cross_cross _)).trans (h1 _ _)

variable [Fintype D] [DecidableEq D]

omit [Fintype D] in
theorem Curve.crossing_reverse (C C' : S.Curve) : C.crossing C'.reverse = -C.crossing C' :=
  C'.eval_reverse _

theorem Curve.reverse_crossing (C C' : S.Curve) : C.reverse.crossing C' = -C.crossing C' := by
  rw [C.reverse.crossing_antisymm, C'.crossing_reverse, neg_neg, C.crossing_antisymm C', neg_neg]

/-- The curve or its reverse. -/
def Curve.withSign (b : Bool) (C : S.Curve) : S.Curve := if b then C.reverse else C

omit [Fintype D] [DecidableEq D] in
theorem Curve.eval_withSign (b : Bool) (C : S.Curve) (c : D → M) :
    (C.withSign b).eval c = if b then -C.eval c else C.eval c := by
  cases b
  · rfl
  · exact C.eval_reverse c

theorem Curve.crossing_withSign (b b' : Bool) (C C' : S.Curve) :
    (C.withSign b).crossing (C'.withSign b') =
      if b = b' then C.crossing C' else -C.crossing C' := by
  cases b <;> cases b' <;> simp [withSign, Curve.crossing_reverse, Curve.reverse_crossing]

/-- Both curves of some of the pairs may be reversed. -/
theorem IsSymplecticBasis.signs {ι : Type*} {l m : ι → S.Curve} (h : IsSymplecticBasis R l m)
    (b : ι → Bool) :
    IsSymplecticBasis R (fun j => (l j).withSign (b j)) fun j => (m j).withSign (b j) where
  span c hc hl hm := h.span c hc
    (fun j => by have := hl j; rw [Curve.eval_withSign] at this; split at this <;> simpa using this)
    fun j => by have := hm j; rw [Curve.eval_withSign] at this; split at this <;> simpa using this
  self j := by rw [Curve.crossing_withSign, if_pos rfl, h.self]
  other i j hij := by rw [Curve.crossing_withSign, h.other i j hij]; simp
  ll i j := by rw [Curve.crossing_withSign, h.ll]; simp
  mm i j := by rw [Curve.crossing_withSign, h.mm]; simp

end Sides

end QOU.Core.AngledGluing
