import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnSqueeze

/-!
# BoxIsotopy, step 14 of 16: `conn_park`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 conn_park
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- **All boxes can be parked.** The box with the largest left end leaves first. -/
theorem conn_park [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 ≤ (b i).w ∧ 0 ≤ (b i).h)
    (hd : Pairwise fun i j => Disjoint (b i).set (b j).set) {e : ι → ℕ} (he : Function.Injective e)
    {X Y W : ℝ} (hX : ∀ i, (b i).x + (b i).w < X) (hY : ∀ i j, Y + (b i).h < (b j).y)
    (hW : ∀ i, (b i).w < W) (hW0 : 0 ≤ W) : Conn b (park e X Y W b) := by
  haveI := Fintype.ofFinite ι
  suffices h : ∀ S : Finset ι, Conn (fun j => if j ∈ S then b j else park e X Y W b j)
      (park e X Y W b) by simpa using h Finset.univ
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · simpa using Conn.refl _
    obtain ⟨i, hi, hmax⟩ := S.exists_max_image (fun i => (b i).x) hS
    refine Conn.trans ?_ (ih _ (Finset.erase_ssubset hi))
    set c : ι → Box := fun j => if j ∈ S then b j else park e X Y W b j with hc
    have hci : c i = b i := by simp [hc, hi]
    have hcb : ∀ j, 0 ≤ (c j).w ∧ 0 ≤ (c j).h := fun j => by
      by_cases hj : j ∈ S <;> simp [hc, hj, park, hb]
    have hpos : 0 ≤ (e i : ℝ) * W := by positivity
    obtain ⟨w0, h0⟩ := hb i
    -- to the right, into its own column
    have s1 := conn_translate hcb i (X + e i * W - (b i).x) 0
      ⟨(b i).x, (b i).y, X + e i * W - (b i).x + (b i).w, (b i).h⟩ (fun j hj => by
        by_cases hjS : j ∈ S
        · simp only [hc, hjS, if_true]
          apply Sep.disjoint
          have h1 := hmax j hjS
          rcases sep_of_disjoint (hb i) (hb j) (hd hj.symm) with h | h | h | h
          · linarith
          · exact Or.inr (Or.inl h)
          · exact Or.inr (Or.inr (Or.inl h))
          · exact Or.inr (Or.inr (Or.inr h))
        · simp only [hc, hjS, if_false, park]
          exact Sep.disjoint (Or.inr (Or.inr (Or.inr (hY j i)))))
      (by rw [hci]) (by rw [hci]; simp only; linarith [hX i]) (by rw [hci]; simp only; linarith [hX i])
      (by rw [hci]; simp only; linarith) (by rw [hci]) (by rw [hci]; simp) (by rw [hci])
      (by rw [hci]; simp)
    set c' := Function.update c i ⟨(c i).x + (X + e i * W - (b i).x), (c i).y + 0, (c i).w, (c i).h⟩
      with hc'
    have hci' : c' i = ⟨X + e i * W, (b i).y, (b i).w, (b i).h⟩ := by
      simp [hc', hci]
    have hcb' : ∀ j, 0 ≤ (c' j).w ∧ 0 ≤ (c' j).h := fun j => by
      by_cases hj : j = i
      · subst hj; rw [hci']; exact hb j
      · rw [hc', Function.update_of_ne hj]; exact hcb j
    -- down, inside the column
    have s2 := conn_translate hcb' i 0 (Y - (b i).y)
      ⟨X + e i * W, Y, (b i).w, (b i).y + (b i).h - Y⟩ (fun j hj => by
        rw [hc', Function.update_of_ne hj]
        by_cases hjS : j ∈ S
        · simp only [hc, hjS, if_true]
          exact Sep.disjoint (Or.inr (Or.inl (by simp only; linarith [hX j])))
        · simp only [hc, hjS, if_false, park]
          apply Sep.disjoint
          rcases column_sep he hj (X := X) (hW i) (hW j) hW0 with h | h
          · exact Or.inl h
          · exact Or.inr (Or.inl h))
      (by rw [hci']) (by rw [hci']; simp) (by rw [hci']) (by rw [hci']; simp)
      (by rw [hci']; simp only; linarith [hY i i]) (by rw [hci']; simp)
      (by rw [hci']; simp only; linarith) (by rw [hci']; simp only; linarith [hY i i])
    refine (s1.trans s2).trans (Eq.subst ?_ (Conn.refl _))
    funext j
    by_cases hj : j = i
    · subst hj; rw [hci']; simp [park]
    · rw [Function.update_of_ne hj, hc', Function.update_of_ne hj]
      simp [hc, hj]

end MathlibExt.BoxIsotopy

end
