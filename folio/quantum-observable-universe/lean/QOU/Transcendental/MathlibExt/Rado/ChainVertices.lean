/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainOrder

/-!
# Paths from vertex sequences, and the inside of a round circle

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (tools for the chart cells).

A list of distinct directed edges whose ends run through a sequence of distinct points is a path;
if the sequence closes up, it is a cycle. The inside of a round circle in the plane is its open
disc.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval Bornology

/-- **The inside of a round circle is the open disc.** -/
theorem inside_sphere (c : Plane) {ρ : ℝ} (hρ : 0 < ρ) : inside (sphere c ρ) = ball c ρ := by
  have hopen1 : IsOpen (ball c ρ) := isOpen_ball
  have hopen2 : IsOpen (closedBall c ρ)ᶜ := isClosed_closedBall.isOpen_compl
  have hdisj : Disjoint (ball c ρ) (closedBall c ρ)ᶜ :=
    disjoint_compl_right.mono_left ball_subset_closedBall
  have hcov : (sphere c ρ)ᶜ ⊆ ball c ρ ∪ (closedBall c ρ)ᶜ := by
    intro z hz
    simp only [mem_compl_iff, mem_sphere, mem_union, mem_ball, mem_closedBall, not_le] at hz ⊢
    rcases lt_or_gt_of_ne hz with h | h
    · exact Or.inl h
    · exact Or.inr h
  ext x
  constructor
  · rintro ⟨hx, hb⟩
    rcases hcov hx with h | h
    · exact h
    · exfalso
      -- the ray from `c` through `x` beyond `x` is connected, avoids the circle, and is unbounded
      have hxc : ρ < dist x c := by simpa using h
      have hpos : 0 < dist x c := hρ.trans hxc
      set R := (fun t : ℝ => c + t • (x - c)) '' Ici 1
      have hRc : IsPreconnected R :=
        (isPreconnected_Ici).image _ (by fun_prop : Continuous fun t : ℝ => c + t • (x - c)).continuousOn
      have hdist : ∀ t : ℝ, 0 ≤ t → dist (c + t • (x - c)) c = t * dist x c := by
        intro t ht
        rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht, ← dist_eq_norm]
      have hRsub : R ⊆ (sphere c ρ)ᶜ := by
        rintro _ ⟨t, ht, rfl⟩
        simp only [mem_compl_iff, mem_sphere, hdist t (zero_le_one.trans ht)]
        intro he
        have : dist x c ≤ t * dist x c := le_mul_of_one_le_left hpos.le ht
        linarith
      have hxR : x ∈ R := ⟨1, self_mem_Ici, by simp⟩
      have hRK := hRc.subset_connectedComponentIn hxR hRsub
      obtain ⟨C, hC⟩ := (isBounded_iff_subset_closedBall c).1 (hb.subset hRK)
      set t := max 1 ((|C| + 1) / dist x c)
      have ht1 : 1 ≤ t := le_max_left _ _
      have hmem := hC ⟨t, ht1, rfl⟩
      rw [mem_closedBall, hdist t (zero_le_one.trans ht1)] at hmem
      have : (|C| + 1) / dist x c * dist x c ≤ t * dist x c :=
        mul_le_mul_of_nonneg_right (le_max_right _ _) hpos.le
      rw [div_mul_cancel₀ _ hpos.ne'] at this
      linarith [le_abs_self C]
  · intro hx
    have hxs : x ∉ sphere c ρ := fun h => by
      simp only [mem_sphere, mem_ball] at h hx; linarith
    refine ⟨hxs, (isBounded_ball (x := c) (r := ρ)).subset ?_⟩
    exact (isPreconnected_connectedComponentIn).subset_left_of_subset_union hopen1 hopen2 hdisj
      ((connectedComponentIn_subset _ _).trans hcov)
      ⟨x, mem_connectedComponentIn hxs, hx⟩

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)
include hs

/-- **A path from a vertex sequence.** Distinct edges whose ends run through distinct points
form a path. -/
theorem isPath_of_vertices : ∀ (ds : List (E × Bool)) (v : ℕ → Plane), ds ≠ [] →
    (∀ i (h : i < ds.length), src p ds[i] = v i ∧ tgt p ds[i] = v (i + 1)) →
    (∀ i j, i ≤ ds.length → j ≤ ds.length → v i = v j → i = j) →
    (ds.map Prod.fst).Nodup → IsPath p ds (v 0) (v ds.length)
  | [], _, h, _, _, _ => absurd rfl h
  | [d], v, _, hv, _, _ => by
    obtain ⟨h1, h2⟩ := hv 0 (by simp)
    exact ⟨h1, h2⟩
  | d :: d' :: r, v, _, hv, hinj, hnd => by
    obtain ⟨h1, h2⟩ := hv 0 (by simp)
    rw [List.map_cons, List.nodup_cons] at hnd
    have hr : IsPath p (d' :: r) (v 1) (v (r.length + 2)) := by
      have := isPath_of_vertices (d' :: r) (fun i => v (i + 1)) (List.cons_ne_nil _ _)
        (fun i h => hv (i + 1) (by simp at h ⊢; omega))
        (fun i j hi hj he => by
          have := hinj (i + 1) (j + 1) (by simp at hi ⊢; omega) (by simp at hj ⊢; omega) he
          omega) hnd.2
      simpa using this
    refine ⟨h1, ?_, ?_, hnd.1⟩
    · have h2' : tgt p d = v 1 := h2
      rw [h2']; exact hr
    intro hz
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 hf
    have hne : (d' :: r)[i].1 ≠ d.1 := fun h => hnd.1 (h ▸ List.mem_map_of_mem hf)
    have hv0 : v 0 ∈ dset p d := h1 ▸ src_mem hs d
    obtain ⟨e1, e2⟩ := hv (i + 1) (by simp at hi ⊢; omega)
    simp only [List.getElem_cons_succ] at e1 e2
    rcases meet_d hs hne hzf hv0 with h | h
    · rw [e1] at h
      have := hinj 0 (i + 1) (by simp) (by simp at hi ⊢; omega) h
      omega
    · rw [e2] at h
      have := hinj 0 (i + 2) (by simp) (by simp at hi ⊢; omega) h
      omega

/-- **A cycle from a closed vertex sequence.** -/
theorem isCycle_of_vertices (ds : List (E × Bool)) (v : ℕ → Plane) (h2 : 2 ≤ ds.length)
    (hv : ∀ i (h : i < ds.length), src p ds[i] = v i ∧ tgt p ds[i] = v (i + 1))
    (hclose : v ds.length = v 0)
    (hinj : ∀ i j, i < ds.length → j < ds.length → v i = v j → i = j)
    (hnd : (ds.map Prod.fst).Nodup) : IsCycle p ds := by
  obtain ⟨d, r, rfl⟩ : ∃ d r, ds = d :: r := by
    cases ds with
    | nil => simp at h2
    | cons d r => exact ⟨d, r, rfl⟩
  rw [List.map_cons, List.nodup_cons] at hnd
  have hr0 : r ≠ [] := by rintro rfl; simp at h2
  obtain ⟨h0, h1⟩ := hv 0 (by simp)
  refine ⟨?_, hnd.1⟩
  have := isPath_of_vertices hs r (fun i => v (i + 1)) hr0
    (fun i h => hv (i + 1) (by simp; omega))
    (fun i j hi hj he => by
      simp only [List.length_cons] at hclose
      rcases Nat.lt_or_ge (i + 1) (r.length + 1) with hi' | hi'
      · rcases Nat.lt_or_ge (j + 1) (r.length + 1) with hj' | hj'
        · have := hinj (i + 1) (j + 1) (by simpa using hi') (by simpa using hj') he; omega
        · have hj2 : j + 1 = r.length + 1 := by omega
          rw [hj2, hclose] at he
          have := hinj (i + 1) 0 (by simpa using hi') (by simp) he; omega
      · have hi2 : i + 1 = r.length + 1 := by omega
        rcases Nat.lt_or_ge (j + 1) (r.length + 1) with hj' | hj'
        · rw [hi2, hclose] at he
          have := hinj 0 (j + 1) (by simp) (by simpa using hj') he; omega
        · omega) hnd.2
  simp only [List.length_cons] at hclose
  have h0' : src p d = v 0 := h0
  have h1' : tgt p d = v 1 := h1
  rw [h1', h0', ← hclose]
  exact this

end Chain

end MathlibExt.Rado
