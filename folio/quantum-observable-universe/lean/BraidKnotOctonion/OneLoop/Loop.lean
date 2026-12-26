import BraidKnotOctonion.OneLoop.Lagrangian

/-!
# Closed normal curves in the links, and their moves

A normal curve that has entered a triangle through a side turns left or right, and leaves through
one of the two other sides. So a closed normal curve is a side and a list of turns (`Loop`). `turns`
counts the corners that the curve cuts off, with the sign `+1` on its left and `-1` on its right.

* `Loop.isTurning`: these counts are a turning function.
* `Loop.Move`: the fundamental move, which pushes the curve across a vertex of the link, and the
change of the starting point. A curve can go round a vertex on either side. `leftFan k` passes the
vertex on the one side through `k + 1` triangles, `rightFan (m - k)` on the other side, where `m` is
the number of triangles at the vertex.
* `Loop.Move.exists_eq`: a fundamental move changes the counts by the corners at the vertex, minus
the three corners of the two triangles where the curves separate and meet again.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §3.4 and its figure of the fundamental move.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n}

/-- The side through which the curve enters after the turns `w`. -/
def run (G : Gluing n) : Side n → List Bool → Side n
  | d, [] => d
  | d, b :: w => run G (step G b d) w

/-- The corners that the curve cuts off, with signs. -/
def turns (G : Gluing n) : Side n → List Bool → Side n → ℤ
  | _, [] => 0
  | d, b :: w => Pi.single (exitSide (!b) d) (sgn b) + turns G (step G b d) w

theorem run_append (d : Side n) (w w' : List Bool) : run G d (w ++ w') = run G (run G d w) w' := by
  induction w generalizing d with
  | nil => rfl
  | cons b w ih => exact ih _

theorem turns_append (d : Side n) (w w' : List Bool) :
    turns G d (w ++ w') = turns G d w + turns G (run G d w) w' := by
  induction w generalizing d with
  | nil => exact (zero_add _).symm
  | cons b w ih => rw [List.cons_append, turns, ih, turns, add_assoc]; rfl

theorem run_ne (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) (w : List Bool) :
    (run G d w).2.1 ≠ (run G d w).2.2 := by
  induction w generalizing d with
  | nil => exact hd
  | cons b w ih => exact ih (step_ne h b hd)

theorem rot_eq_iff {d e : Side n} : rot d = e ↔ d = rot (rot e) :=
  ⟨fun h => by rw [← h, rot_rot_rot], fun h => by rw [h, rot_rot_rot]⟩

theorem rot_ne_self {d : Side n} (hd : d.2.1 ≠ d.2.2) : rot d ≠ d := fun e => by
  have : ∀ v k : Fin 4, v ≠ k → rotFace v k ≠ k := by decide
  exact this _ _ hd (congrArg (fun d : Side n => d.2.2) e)

theorem cross_eq_iff (h : G.WellFormed) {d e : Side n} : cross G d = e ↔ d = cross G e :=
  ⟨fun k => by rw [← k, cross_cross h], fun k => by rw [k, cross_cross h]⟩

theorem diff_single (b : Bool) (d e : Side n) :
    diff (Pi.single (exitSide (!b) d) (sgn b) : Side n → ℤ) e =
      (if e = exitSide b d then 1 else 0) - if e = d then 1 else 0 := by
  have e1 : ∀ a c : Side n, rot (rot a) = c ↔ a = rot c := fun a c => by
    rw [rot_eq_iff, rot_eq_iff, rot_rot_rot]
  cases b
  · simp only [diff, exitSide, sgn, Pi.single_apply, Bool.not_false, if_true, Bool.false_eq_true,
      if_false, rot_eq_iff, e1, rot_rot_rot]
    split_ifs <;> simp
  · simp only [diff, exitSide, sgn, Pi.single_apply, Bool.not_true, if_true, Bool.false_eq_true,
      if_false, rot_eq_iff, rot_rot_rot]

theorem diff_turns (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) (w : List Bool) (e : Side n)
    :
    diff (turns G d w) e + diff (turns G d w) (cross G e) =
      ((if e = run G d w then 1 else 0) - if e = d then 1 else 0) +
        ((if cross G e = run G d w then 1 else 0) - if cross G e = d then 1 else 0) := by
  induction w generalizing d with
  | nil => simp [diff, turns, run]; try (by_cases h1 : e = d <;> by_cases h2 : cross G e = d <;> simp [h1, h2])
  | cons b w ih =>
    have h1 := ih (step_ne h b hd)
    have h2 : ∀ e, diff (turns G d (b :: w)) e =
        diff (Pi.single (exitSide (!b) d) (sgn b) : Side n → ℤ) e +
          diff (turns G (step G b d) w) e := fun e => by
      simp only [diff, turns, Pi.add_apply]
      ring
    have h3 : (cross G e = step G b d) = (e = exitSide b d) := by
      rw [step, cross_eq_iff h, cross_cross h]
    have h4 : (e = step G b d) = (cross G e = exitSide b d) := by
      rw [step, cross_eq_iff h]
    rw [h2, h2, diff_single, diff_single, run]
    simp only [h3, h4] at h1
    linarith

/-- **A closed normal curve in a link.** -/
structure Loop (G : Gluing n) where
  /-- The side through which the curve enters its first triangle. -/
  start : Side n
  /-- The turns: `true` if the corner cut off is on the left. -/
  word : List Bool
  start_ne : start.2.1 ≠ start.2.2
  closed : run G start word = start

namespace Loop

/-- The corners cut off by the curve, with signs. -/
def count (L : Loop G) : Side n → ℤ := turns G L.start L.word

theorem isTurning (h : G.WellFormed) (L : Loop G) : IsTurning G L.count := fun e _ => by
  have := diff_turns h L.start_ne L.word e
  rw [L.closed] at this
  simp only [sub_self, add_zero] at this
  rw [count]
  linarith

end Loop

theorem exitSide_exitSide (b : Bool) (d : Side n) :
    exitSide (!b) (exitSide b d) = d ∧ exitSide b (exitSide b d) = exitSide (!b) d := by
  cases b
  · exact ⟨rot_rot_rot d, congrArg rot (rot_rot_rot d)⟩
  · exact ⟨rot_rot_rot d, rfl⟩

theorem run_reverse (h : G.WellFormed) (d : Side n) (w : List Bool) :
    run G (cross G (run G d w)) (w.reverse.map not) = cross G d ∧
      turns G (cross G (run G d w)) (w.reverse.map not) = -turns G d w := by
  induction w generalizing d with
  | nil => exact ⟨rfl, neg_zero.symm⟩
  | cons b w ih =>
    obtain ⟨i1, i2⟩ := ih (step G b d)
    have h1 : cross G (step G b d) = exitSide b d := cross_cross h _
    obtain ⟨e1, e2⟩ := exitSide_exitSide b d
    have h2 : sgn (!b) = -sgn b := by cases b <;> rfl
    rw [List.reverse_cons, List.map_append, run_append, turns_append]
    simp only [run, turns, List.map_cons, List.map_nil, i1, i2, h1, Bool.not_not, e2, h2, add_zero]
    refine ⟨congrArg (cross G) e1, ?_⟩
    rw [Pi.single_neg, neg_add_rev]

/-- **The same curve in the opposite direction.** -/
def Loop.reverse (h : G.WellFormed) (L : Loop G) : Loop G where
  start := cross G L.start
  word := L.word.reverse.map not
  start_ne := cross_ne h L.start_ne
  closed := by
    have := (run_reverse h L.start L.word).1
    rwa [L.closed] at this

theorem Loop.count_reverse (h : G.WellFormed) (L : Loop G) : (L.reverse h).count = -L.count := by
  have := (run_reverse h L.start L.word).2
  rwa [L.closed] at this

/-! ### Fans -/

/-- The corner before `e` at the same vertex. -/
def back (G : Gluing n) (e : Side n) : Side n := rot (rot (cross G (rot (rot e))))

theorem back_around (h : G.WellFormed) (e : Side n) : back G (around G e) = e := by
  rw [back, around, rot_rot_rot, cross_cross h, rot_rot_rot]

/-- Pass a vertex with the corners at the vertex on the right, through `k + 1` triangles. -/
def leftFan (k : ℕ) : List Bool := true :: (List.replicate (k - 1) false ++ [true])

/-- Pass a vertex with the corners at the vertex on the left, through `k + 1` triangles. -/
def rightFan (k : ℕ) : List Bool := false :: (List.replicate (k - 1) true ++ [false])

theorem fan_left (r : ℕ) (e : Side n) :
    run G (rot (rot e)) (List.replicate r false ++ [true]) = cross G ((around G)^[r] e) ∧
      turns G (rot (rot e)) (List.replicate r false ++ [true]) =
        -∑ j ∈ range r, Pi.single ((around G)^[j] e) 1 + Pi.single (rot ((around G)^[r] e)) 1 := by
  induction r generalizing e with
  | zero =>
    have h1 : step G true (rot (rot e)) = cross G e := by
      rw [step, exitSide, if_pos rfl, rot_rot_rot]
    refine ⟨h1, ?_⟩
    change Pi.single (rot (rot (rot (rot e)))) 1 + 0 = _
    rw [rot_rot_rot]
    simp
  | succ r ih =>
    have h1 : step G false (rot (rot e)) = rot (rot (around G e)) := by
      rw [around, rot_rot_rot]
      change cross G (rot (rot (rot (rot e)))) = _
      rw [rot_rot_rot]
    obtain ⟨i1, i2⟩ := ih (around G e)
    rw [List.replicate_succ, List.cons_append, run, turns, h1, i1, i2, ←
        Function.iterate_succ_apply]
    refine ⟨rfl, ?_⟩
    have h2 : (Pi.single (exitSide (!false) (rot (rot e))) (sgn false) : Side n → ℤ) =
        -Pi.single e 1 := by
      change Pi.single (rot (rot (rot e))) (-1) = _
      rw [rot_rot_rot, Pi.single_neg]
    rw [h2, sum_range_succ']
    simp only [Function.iterate_succ_apply, Function.iterate_zero, id]
    abel

theorem fan_right (r : ℕ) (e : Side n) :
    run G (rot e) (List.replicate r true ++ [false]) = cross G ((back G)^[r] e) ∧
      turns G (rot e) (List.replicate r true ++ [false]) =
        ∑ j ∈ range r, Pi.single ((back G)^[j] e) 1 - Pi.single (rot (rot ((back G)^[r] e))) 1 := by
  induction r generalizing e with
  | zero =>
    have h1 : step G false (rot e) = cross G e := by
      change cross G (rot (rot (rot e))) = _
      rw [rot_rot_rot]
    refine ⟨h1, ?_⟩
    change Pi.single (rot (rot e)) (-1) + 0 = _
    rw [Pi.single_neg]
    simp
  | succ r ih =>
    have h1 : step G true (rot e) = rot (back G e) := by
      rw [back, rot_rot_rot]
      rfl
    obtain ⟨i1, i2⟩ := ih (back G e)
    rw [List.replicate_succ, List.cons_append, run, turns, h1, i1, i2, ←
        Function.iterate_succ_apply]
    refine ⟨rfl, ?_⟩
    have h2 : (Pi.single (exitSide (!true) (rot e)) (sgn true) : Side n → ℤ) = Pi.single e 1 := by
      change Pi.single (rot (rot (rot e))) 1 = _
      rw [rot_rot_rot]
    rw [h2, sum_range_succ']
    simp only [Function.iterate_succ_apply, Function.iterate_zero, id]
    abel

/-- The three corners of a triangle. -/
def corners (e : Side n) : Side n → ℤ :=
  Pi.single e 1 + Pi.single (rot e) 1 + Pi.single (rot (rot e)) 1

/-- The corners at the vertex of `e`. -/
noncomputable def atVertex (G : Gluing n) (e : Side n) : Side n → ℤ :=
  ∑ j ∈ range (Function.minimalPeriod (around G) e), Pi.single ((around G)^[j] e) 1

theorem back_iterate (h : G.WellFormed) (e : Side n) {m : ℕ} (hm : (around G)^[m] e = e) {j : ℕ}
    (hj : j ≤ m) : (back G)^[j] e = (around G)^[m - j] e := by
  induction j with
  | zero => exact hm.symm
  | succ j ih =>
    rw [Function.iterate_succ_apply', ih (by omega), show m - j = m - (j + 1) + 1 by omega,
      Function.iterate_succ_apply', back_around h]

/-- The two fans at a vertex end at the same side, and their corners are complementary. -/
theorem fans (h : G.WellFormed) (d : Side n) {k : ℕ} (hk : 0 < k)
    (hk' : k < Function.minimalPeriod (around G) d) :
    run G d (rightFan (Function.minimalPeriod (around G) d - k)) = run G d (leftFan k) ∧
      turns G d (rightFan (Function.minimalPeriod (around G) d - k)) = turns G d (leftFan k) +
        atVertex G d - corners d - corners ((around G)^[k] d) := by
  set m := Function.minimalPeriod (around G) d with hm
  have hp : (around G)^[m] d = d := Function.iterate_minimalPeriod
  have a1 : step G true d = rot (rot (around G d)) := by
    rw [around, rot_rot_rot]
    rfl
  have a2 : step G false d = rot (back G d) := by
    rw [back, rot_rot_rot]
    rfl
  obtain ⟨b1, b2⟩ := fan_left (G := G) (k - 1) (around G d)
  obtain ⟨c1, c2⟩ := fan_right (G := G) (m - k - 1) (back G d)
  rw [← Function.iterate_succ_apply, show (k - 1).succ = k by omega] at b1 b2
  rw [← Function.iterate_succ_apply, show (m - k - 1).succ = m - k by omega,
    back_iterate h d hp (by omega), show m - (m - k) = k by omega] at c1 c2
  refine ⟨?_, ?_⟩
  · rw [rightFan, leftFan, run, run, a1, a2, b1, c1]
  · rw [rightFan, leftFan, turns, turns, a1, a2, b2, c2]
    have e1 : ∑ j ∈ range (k - 1), (Pi.single ((around G)^[j] (around G d)) 1 : Side n → ℤ) =
        ∑ j ∈ range k, Pi.single ((around G)^[j] d) 1 - Pi.single d 1 := by
      obtain ⟨k, rfl⟩ : ∃ l, k = l + 1 := ⟨k - 1, by omega⟩
      rw [sum_range_succ', Nat.add_sub_cancel]
      simp only [Function.iterate_succ_apply, Function.iterate_zero, id, add_sub_cancel_right]
    have e2 : ∑ j ∈ range (m - k - 1), (Pi.single ((back G)^[j] (back G d)) 1 : Side n → ℤ) =
        ∑ j ∈ Ico k m, Pi.single ((around G)^[j] d) 1 - Pi.single ((around G)^[k] d) 1 := by
      rw [sum_eq_sum_Ico_succ_bot hk', add_sub_cancel_left, sum_Ico_eq_sum_range,
        show m - (k + 1) = m - k - 1 by omega, ← sum_range_reflect]
      refine sum_congr rfl fun j hj => ?_
      have hj := mem_range.1 hj
      rw [← Function.iterate_succ_apply, back_iterate h d hp (by omega)]
      congr 2
      omega
    have e3 : atVertex G d = ∑ j ∈ range k, Pi.single ((around G)^[j] d) 1 +
        ∑ j ∈ Ico k m, Pi.single ((around G)^[j] d) 1 := by
      rw [atVertex, ← hm, ← sum_range_add_sum_Ico _ hk'.le]
    rw [e1, e2, e3, corners, corners]
    change Pi.single (rot d) (-1) + _ = Pi.single (rot (rot d)) 1 + _ + _ - _ - _
    rw [Pi.single_neg]
    abel

namespace Loop

/-- **The moves of a closed normal curve:** push it across a vertex of the link, or start at the
next side. -/
inductive Move : Loop G → Loop G → Prop
  | push (L L' : Loop G) (p s : List Bool) (k : ℕ) (hk : 0 < k)
      (hk' : k < Function.minimalPeriod (around G) (run G L.start p))
      (hs : L'.start = L.start) (hw : L.word = p ++ (leftFan k ++ s))
      (hw' : L'.word =
        p ++ (rightFan (Function.minimalPeriod (around G) (run G L.start p) - k) ++ s)) : Move L L'
  | rotate (L L' : Loop G) (b : Bool) (w : List Bool) (hw : L.word = b :: w)
      (hs : L'.start = step G b L.start) (hw' : L'.word = w ++ [b]) : Move L L'

/-- Two curves are isotopic if moves lead from one to the other. -/
def Isotopic : Loop G → Loop G → Prop := Relation.EqvGen Move

theorem Move.exists_eq (h : G.WellFormed) {L L' : Loop G} (hm : Move L L') : L'.count = L.count ∨
    ∃ d e : Side n, d.2.1 ≠ d.2.2 ∧ e.2.1 ≠ e.2.2 ∧
      L'.count = L.count + atVertex G d - corners d - corners e := by
  cases hm with
  | push p s k hk hk' hs hw hw' =>
    right
    have hd := run_ne h L.start_ne p
    refine ⟨run G L.start p, _, hd, iterate_around_ne h hd k, ?_⟩
    obtain ⟨f1, f2⟩ := fans h (run G L.start p) hk hk'
    rw [count, count, hs, hw, hw', turns_append, turns_append, turns_append, turns_append, f1, f2]
    abel
  | rotate b w hw hs hw' =>
    left
    have hc := L.closed
    rw [hw, run] at hc
    rw [count, count, hs, hw, hw', turns_append, hc]
    change _ + (_ + 0) = _ + _
    rw [add_zero, add_comm]

end Loop

end OneLoop
