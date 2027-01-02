/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberCrossings
import QOU.BringsSurface.CurveTriangulation.ChamberPotential

/-!
# The eight curves are a symplectic basis

A closed cochain on the chambers is the cochain of differences of a function on the sides, since the
values in each chamber add up to `0`. Around the corners it is the change of a function on the
corners. So `exists_potential_of_loops` applies, and a closed cochain without periods over the eight
curves has no periods. -/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open QOU.Core.AngledGluing Finset

variable {R : Type*} [CommRing R]

theorem around_sides (o : Bool) (i : Fin 240) (e : Fin 3) :
    (sides o).around (i, e) = (nb ((sides o).rot (i, e)).2 i, e) := by
  have h1 : ∀ e : Fin 3, e + 1 + 2 = e ∧ e + 2 + 1 = e := by decide
  have h2 : ∀ x, ((sides o).rot x) = (x.1, if sg x.1 = o then x.2 + 1 else x.2 + 2) := fun _ => rfl
  rw [Sides.around, h2, h2]
  change (nb (if sg i = o then e + 1 else e + 2) i,
    if sg (nb (if sg i = o then e + 1 else e + 2) i) = o then (if sg i = o then e + 1 else e + 2) +
        1
      else (if sg i = o then e + 1 else e + 2) + 2) = _
  rw [sg_nb]
  cases o <;> cases sg i <;> simp [h1]

theorem exists_values (o : Bool) {c : Fin 240 × Fin 3 → R} (hc : (sides o).IsClosed c) :
    ∃ V, c = (sides o).diff V := by
  have hr : ∀ x, ((sides o).rot x) = (x.1, if sg x.1 = o then x.2 + 1 else x.2 + 2) := fun _ => rfl
  refine ⟨fun x => if x.2 = 0 then 0 else if x.2 = (if sg x.1 = o then 1 else 2) then
    c ((sides o).rot x) else -c ((sides o).rot ((sides o).rot x)), funext fun ⟨i, e⟩ => ?_⟩
  have h := hc.tri (i, 0)
  simp only [Sides.diff, hr] at h ⊢
  by_cases hs : sg i = o
  · simp only [hs, ite_true] at h ⊢
    fin_cases e <;> simp at h ⊢ <;> linear_combination (exp := 1) h
  · simp only [hs, ite_false] at h ⊢
    fin_cases e <;> simp at h ⊢ <;> linear_combination (exp := 1) h

/-- The sums along the curves of the two orientations agree up to the sign. -/
theorem sum_loop_of {J : Fin 240 → Fin 3 → R} (o : Bool) (hn : ∀ i f, J (nb f i) f = -J i f)
    (t : Bool) (k : Fin 4)
    (h : ∑ j ∈ range (len t), J (leave o t k j).1 (leave o t k j).2 = 0) :
    ∑ j ∈ range (len t), J (leave false t k j).1 (leave false t k j).2 = 0 := by
  cases o
  · exact h
  cases t
  · have h1 : ∀ k, ∀ j < len false, leave false false k j = leave true false k j := by
      decide +kernel
    rw [← h]
    exact sum_congr rfl fun j hj => by rw [h1 k j (mem_range.1 hj)]
  · have h1 : ∀ k, ∀ j < len true, leave false true k (len true - 1 - j) =
        (nb (leave true true k j).2 (leave true true k j).1, (leave true true k j).2) := by
      decide +kernel
    have h2 : ∑ j ∈ range (len true),
        J (leave false true k (len true - 1 - j)).1 (leave false true k (len true - 1 - j)).2 =
        -∑ j ∈ range (len true), J (leave true true k j).1 (leave true true k j).2 := by
      rw [← sum_neg_distrib]
      exact sum_congr rfl fun j hj => by rw [h1 k j (mem_range.1 hj), hn]
    rw [h, neg_zero] at h2
    rw [← h2]
    exact (sum_range_reflect (fun j => J (leave false true k j).1 (leave false true k j).2)
      (len true)).symm

theorem isSymplecticBasis_loop (o : Bool) :
    Sides.IsSymplecticBasis R (loop o false) (loop o true) where
  self j := by rw [crossing_loop, crossT_AB, if_pos rfl]
  other i j h := by rw [crossing_loop, crossT_AB, if_neg h]
  ll i j := by rw [crossing_loop, crossT_AA]
  mm i j := by rw [crossing_loop, crossT_BB]
  span c hc hA hB C := by
    obtain ⟨V, rfl⟩ := exists_values o hc
    obtain ⟨u, hu⟩ := (sides o).exists_isPotential hc.vertex
    set J : Fin 240 → Fin 3 → R := fun i f => (sides o).change V (i, f) with hJ
    have hcr : ∀ i f, (sides o).cross (i, f) = (nb f i, f) := fun _ _ => rfl
    have hn : ∀ i f, J (nb f i) f = -J i f := fun i f => by
      simp only [hJ, Sides.change, hcr, nb_nb]; ring
    -- the function on the corners
    set T : Fin 240 → Fin 3 → R := fun i e =>
      u (i, e) + V ((sides o).rot ((sides o).rot (i, e))) with hTdef
    have hT1 : ∀ i e, T (nb ((sides o).rot (i, e)).2 i) e = T i e + J i ((sides o).rot (i, e)).2 :=
      fun i e => by
        have h1 := hu (i, e)
        have h2 : (sides o).rot ((sides o).rot ((sides o).around (i, e))) =
            (sides o).cross ((sides o).rot (i, e)) := by rw [Sides.around, Sides.rot_rot_rot]
        rw [around_sides] at h1 h2
        have h3 : ((sides o).rot (i, e)) = (i, ((sides o).rot (i, e)).2) := rfl
        simp only [hTdef, hJ, h1, h2, Sides.diff, Sides.change, ← h3]
        ring
    have hT : ∀ i f e, f ≠ e → T (nb f i) e = T i e + J i f := fun i f e hf => by
      by_cases h : f = ((sides o).rot (i, e)).2
      · rw [h]; exact hT1 i e
      · have h1 : f = ((sides o).rot (nb f i, e)).2 := by
          have h2 : ∀ e f : Fin 3, f ≠ e → f ≠ e + 1 → f = e + 2 := by decide
          have h3 : ∀ e f : Fin 3, f ≠ e → f ≠ e + 2 → f = e + 1 := by decide
          change ¬ f = if sg i = o then e + 1 else e + 2 at h
          change f = if sg (nb f i) = o then e + 1 else e + 2
          rw [sg_nb]
          by_cases hs : sg i = o
          · rw [if_pos hs] at h
            rw [if_neg (by rw [hs]; cases o <;> decide)]
            exact h2 e f hf h
          · rw [if_neg hs] at h
            rw [if_pos (by revert hs; cases sg i <;> cases o <;> decide)]
            exact h3 e f hf h
        have h2 := hT1 (nb f i) e
        rw [← h1, nb_nb, hn] at h2
        linear_combination -h2
    have hper : ∀ t k, ((loop o t k).eval ((sides o).diff V) = 0) →
        ∑ j ∈ range (len t), J (leave o t k j).1 (leave o t k j).2 = 0 := fun t k h => by
      rw [Sides.Curve.eval_diff, neg_eq_zero] at h
      rw [← h]
      refine sum_congr rfl fun j hj => ?_
      have hj' := mem_range.1 hj
      have h1 := walk_eq o t k hj'.le
      change _ = (sides o).change V ((sides o).exit (turn o t k j)
        (walk (sides o).move (enter o t k 0) (turn o t k) j))
      rw [h1, exit_eq o t k j hj']
    obtain ⟨k, hk⟩ := exists_potential_of_loops J hn (fun i f e he => orb_sum hT i f e he)
      fun t k => sum_loop_of o hn t k (by cases t; exacts [hper _ _ (hA k), hper _ _ (hB k)])
    have h1 : (sides o).change V = (sides o).change fun x => k x.1 := funext fun x => hk x.1 x.2
    have h2 : (sides o).diff (fun x => k x.1) = fun _ => (0 : R) := funext fun x => sub_self _
    rw [Sides.Curve.eval_diff, h1, ← Sides.Curve.eval_diff, h2]
    simp [Sides.Curve.eval, Sides.period, Sides.arc]

end QOU.Brings.ChamberTable
