import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnPark

/-!
# BoxIsotopy, step 15 of 16: `conn_squeeze_park`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 conn_squeeze_park
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- **Squeezing in the parking position**, one box after the other. -/
theorem conn_squeeze_park [Finite ι] [DecidableEq ι] {b b' : ι → Box}
    (hb : ∀ i, 0 < (b i).w ∧ 0 < (b i).h) (hb' : ∀ i, 0 < (b' i).w ∧ 0 < (b' i).h)
    (ha : ∀ i, (b i).w * (b i).h = (b' i).w * (b' i).h) {e : ι → ℕ} (he : Function.Injective e)
    {X Y W : ℝ} (hW : ∀ i, (b i).w < W) (hW' : ∀ i, (b' i).w < W) (hW0 : 0 ≤ W) :
    Conn (park e X Y W b) (park e X Y W b') := by
  haveI := Fintype.ofFinite ι
  suffices h : ∀ S : Finset ι, Conn (park e X Y W b)
      (fun j => if j ∈ S then park e X Y W b' j else park e X Y W b j) by simpa using h Finset.univ
  intro S
  induction S using Finset.induction_on with
  | empty => simpa using Conn.refl _
  | insert i S hi ih =>
    refine ih.trans ?_
    set c : ι → Box := fun j => if j ∈ S then park e X Y W b' j else park e X Y W b j with hc
    have hci : c i = ⟨X + e i * W, Y, (b i).w, (b i).h⟩ := by simp [hc, hi, park]
    have hcb : ∀ j, 0 < (c j).w ∧ 0 < (c j).h := fun j => by
      by_cases hj : j ∈ S <;> simp [hc, hj, park, hb, hb']
    have s := conn_squeeze hcb i (hb' i).1 (h := (b' i).h) (by rw [hci]; exact (ha i).symm)
      ⟨X + e i * W, Y, max (b i).w (b' i).w, max (b i).h (b' i).h⟩ (fun j hj => by
        apply Sep.disjoint
        have hcj : (c j).x = X + e j * W ∧ (c j).w < W := by
          by_cases hjS : j ∈ S <;> simp [hc, hjS, park, hW, hW']
        rcases column_sep he hj (X := X) (max_lt (hW i) (hW' i)) hcj.2 hW0 with h | h
        · exact Or.inl (by rw [hcj.1]; exact h)
        · exact Or.inr (Or.inl (by rw [hcj.1]; exact h)))
      (by rw [hci]) (by rw [hci]) (by rw [hci]; exact le_max_left _ _) (le_max_right _ _)
      (by rw [hci]; exact le_max_left _ _) (le_max_right _ _)
    refine Eq.subst ?_ s
    funext j
    by_cases hj : j = i
    · subst hj; rw [hci]; simp [park]
    · rw [Function.update_of_ne hj]; simp [hc, hj]

end MathlibExt.BoxIsotopy

end
