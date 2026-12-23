/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.FineSample
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.Join

/-!
# One more sample time is a Δ-move

Under `FineBounds γ δ η M`, let `σ` be a fine sample and `τ` a time in the closing gap, after the
last time and before the first time plus one. The triangle on the closing edge of the inscribed
polygon with apex `γ τ` meets the polygon only in that edge
(`FineBounds.convexHull_inter_carrier`). So adding `τ` at the end of the sample is a Δ-move
(`FineBounds.move_snoc`). Here `knotOf P hP` is the one-component link of a simple polygon.

The proof is the one for simplicity: an edge far from the closing edge lies in a ball disjoint
from the triangle, and an edge close to it is on one side of a level of the functional that
increases along the curve, touching the triangle at most in a shared vertex.

Ring arithmetic and the order of `ℝ`, with the triangle inequality. No `sorry`, no axiom, no
empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A one-component link. -/
def knotOf (P : Polygon ℝ E) (hP : P.IsSimple) : PolygonalLink ℝ E :=
  ⟨1, fun _ => P, fun _ => hP, fun i j h => absurd (Subsingleton.elim i j) h⟩

lemma knotOf_carrier (P : Polygon ℝ E) (hP : P.IsSimple) : (knotOf P hP).carrier = P.carrier := by
  simp [knotOf, PolygonalLink.carrier, iUnion_const]

namespace IsFineSample

variable {n : ℕ} {σ : Fin (n + 1) → ℝ} {h : ℝ}

lemma snoc_apply (τ : ℝ) (i : Fin (n + 2)) :
    (Fin.snoc σ τ : Fin (n + 2) → ℝ) i = if hi : i.1 < n + 1 then σ ⟨i.1, hi⟩ else τ := rfl

/-- **Adding a time in the closing gap keeps the sample fine.** -/
theorem snoc (hS : IsFineSample σ h) {τ : ℝ} (h1 : σ (Fin.last n) < τ) (h2 : τ < σ 0 + 1) :
    IsFineSample (Fin.snoc σ τ : Fin (n + 2) → ℝ) h := by
  have hl : ∀ i : Fin (n + 1), σ i ≤ σ (Fin.last n) := fun i => hS.mono.monotone (Fin.le_last i)
  have h0 : (Fin.snoc σ τ : Fin (n + 2) → ℝ) 0 = σ 0 := by
    rw [snoc_apply, dif_pos (by simp)]; rfl
  have hL : (Fin.snoc σ τ : Fin (n + 2) → ℝ) (Fin.last (n + 1)) = τ := by
    rw [snoc_apply, dif_neg (by simp)]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i j hij
    rw [snoc_apply, snoc_apply]
    have hij' : i.1 < j.1 := hij
    split_ifs with hi hj hj
    · exact hS.mono (show (⟨i.1, hi⟩ : Fin (n + 1)) < ⟨j.1, hj⟩ from hij')
    · exact (hl _).trans_lt h1
    · omega
    · omega
  · intro i hi
    have hi' : i.1 < n + 1 := by
      have := i.2; have : i.1 ≠ n + 1 := fun e => hi (Fin.ext e); omega
    have hv : (i + 1 : Fin (n + 2)).1 = i.1 + 1 :=
      Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
    rw [snoc_apply, snoc_apply, dif_pos hi', hv]
    split_ifs with hj
    · have : (⟨i.1, hi'⟩ : Fin (n + 1)) ≠ Fin.last n := by
        intro e; have := congrArg Fin.val e; simp at this; omega
      have e2 := hS.gap _ this
      have hv' : ((⟨i.1, hi'⟩ : Fin (n + 1)) + 1).1 = i.1 + 1 :=
        Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last _) this)
      have : ((⟨i.1, hi'⟩ : Fin (n + 1)) + 1) = ⟨i.1 + 1, hj⟩ := Fin.ext hv'
      rwa [this] at e2
    · have : (⟨i.1, hi'⟩ : Fin (n + 1)) = Fin.last n := Fin.ext (by simp; omega)
      rw [this]; linarith [hS.wrap]
  · rw [h0, hL]; exact h2
  · rw [h0, hL]; linarith [hS.wrap]

end IsFineSample

namespace FineBounds

variable {γ : ℝ → E} {δ η M : ℝ} (hB : FineBounds γ δ η M)
variable {n : ℕ} (hn : 2 ≤ n) {σ : Fin (n + 1) → ℝ} {h : ℝ} (hS : IsFineSample σ h)
  (hh : h ≤ δ / 8) (hMh : 2 * (M * h) < η) {τ : ℝ} (h1 : σ (Fin.last n) < τ) (h2 : τ < σ 0 + 1)
include hB hS hh hMh h1 h2

/-- **The triangle of the new sample time meets the polygon only in the closing edge.** -/
theorem convexHull_inter_carrier :
    convexHull ℝ {γ (σ (Fin.last n)), γ (σ 0), γ τ} ∩ (inscribed γ hn σ).carrier =
      segment ℝ (γ (σ (Fin.last n))) (γ (σ 0)) := by
  have hδ := hB.delta_pos
  set p := γ (σ (Fin.last n))
  set q := γ (σ 0)
  have hq : q = γ (σ 0 + 1) := (hB.periodic _).symm
  have hedge_last : (inscribed γ hn σ).edge (Fin.last n) = segment ℝ p q := by
    rw [hB.edge_eq hn, hB.apply_endTime, Fin.last_add_one]
  apply Subset.antisymm
  · rintro y ⟨hy, hyc⟩
    obtain ⟨(j : Fin (n + 1)), hj⟩ := mem_iUnion.mp hyc
    by_cases hjl : j = Fin.last n
    · subst hjl; rwa [hedge_last] at hj
    have hjl' : j < Fin.last n := lt_of_le_of_ne (Fin.le_last j) hjl
    rw [convexHull_insert (by simp), convexHull_pair, mem_convexJoin] at hy
    obtain ⟨_, rfl, z, hz, hyz⟩ := hy
    rw [hB.edge_eq hn] at hj
    -- the times
    have hsl := hS.sub_lt_one j (Fin.last n)
    have hlt : σ j < σ (Fin.last n) := hS.mono hjl'
    have tj := hS.lt_endTime j; have tj' := hS.endTime_le j
    obtain ⟨hA, hA'⟩ := hS.endTime_le_of_lt hjl'
    have hw := hS.wrap
    by_cases hnear : σ (Fin.last n) - σ j < δ / 4
    · -- `j` ends at or before the apex, in a window from `σ j`
      obtain ⟨f, hf⟩ := hB.lt_of_window (σ j)
      have fq : f p < f q := by rw [hq]; exact hf _ _ hlt.le (by linarith [hS.wrap_lt]) (by linarith)
      have fc : f p < f (γ τ) := hf _ _ hlt.le h1 (by linarith)
      have fz : f p < f z := lt_of_lt_of_le (lt_min fq fc) (le_max_of_mem_segment f hz).1
      have fy1 := (le_max_of_mem_segment f hyz).1
      have fy2 := (le_max_of_mem_segment f hj).2
      have fj0 : f (γ (σ j)) < f p := hf _ _ le_rfl hlt (by linarith)
      by_cases hadj : Fin.last n = j + 1
      · have e : endTime σ j = σ (Fin.last n) := by
          unfold endTime; rw [if_neg hjl, add_zero, ← hadj]
        rw [e] at fy2
        have : f y ≤ f p := fy2.trans (max_le fj0.le le_rfl)
        rw [eq_left_of_mem_segment_of_le f fz hyz this]
        exact left_mem_segment ℝ _ _
      · have fj1 : f (γ (endTime σ j)) < f p := hf _ _ tj.le (hA' hadj) (by linarith)
        exact absurd (fy1.trans fy2) (not_le.mpr ((max_lt fj0 fj1).trans_le (le_min le_rfl fz.le)))
    by_cases hfar : σ (Fin.last n) - σ j ≤ 1 - δ / 4
    · exfalso
      have hpb : ‖y - p‖ ≤ M * h := by
        have hcb : ‖γ τ - p‖ ≤ M * h := hB.norm_sub_le h1.le (by linarith)
        have hqb : ‖q - p‖ ≤ M * h := by rw [hq]; exact hB.norm_sub_le hS.wrap_lt.le (by linarith)
        have hzb : z ∈ Metric.closedBall p (M * h) :=
          (convex_closedBall p (M * h)).segment_subset (by rwa [mem_closedBall_iff_norm])
            (by rwa [mem_closedBall_iff_norm]) hz
        have := (convex_closedBall p (M * h)).segment_subset
          (Metric.mem_closedBall_self (by nlinarith [hB.M_nonneg, hB.eta_pos])) hzb hyz
        rwa [mem_closedBall_iff_norm] at this
      have hjb := (norm_sub_le_of_mem_segment hj).trans (hB.norm_sub_le tj.le tj')
      have hfar' := hB.far _ _ (not_lt.mp hnear) hfar
      have : ‖p - γ (σ j)‖ ≤ ‖y - γ (σ j)‖ + ‖y - p‖ := by
        calc ‖p - γ (σ j)‖ = ‖(y - γ (σ j)) - (y - p)‖ := by congr 1; abel
          _ ≤ _ := _root_.norm_sub_le _ _
      linarith
    · -- `j`, one period on, starts at or after the first vertex, in a window from the apex
      obtain ⟨f, hf⟩ := hB.lt_of_window (σ (Fin.last n))
      obtain ⟨hC, hC'⟩ := hS.endTime_le_add_one_of_lt hjl'
      have h0j : σ 0 ≤ σ j := hS.mono.monotone (Fin.zero_le j)
      have fq : f p < f q := by
        rw [hq]; exact hf _ _ le_rfl (by linarith [hS.wrap_lt]) (by linarith)
      have fc : f (γ τ) < f q := by rw [hq]; exact hf _ _ h1.le h2 (by linarith)
      have fz : f z ≤ f q := (le_max_of_mem_segment f hz).2.trans (max_le le_rfl fc.le)
      have fy1 := (le_max_of_mem_segment f hyz).2
      have fy2 := (le_max_of_mem_segment f hj).1
      have fyq : f y ≤ f q := fy1.trans (max_le fq.le fz)
      have fj1 : f q < f (γ (endTime σ j)) := by
        rw [hq, ← hB.periodic (endTime σ j)]
        exact hf _ _ (by linarith) (by linarith) (by linarith)
      by_cases hj0 : j = 0
      · subst hj0
        -- `y` is where the functional is largest on the triangle: the first vertex
        have hy' : f q ≤ f y := by
          refine le_trans ?_ fy2; rw [le_min_iff]; exact ⟨le_rfl, fj1.le⟩
        have hzq : z = q := by
          have : f q ≤ f z := by
            by_contra hlt'
            exact absurd (hy'.trans fy1) (not_le.mpr (max_lt fq (not_le.mp hlt')))
          exact eq_left_of_mem_segment_of_le (-f) (by simpa using fc) hz (by simpa using this)
        subst hzq
        have : y = q := eq_left_of_mem_segment_of_le (-f) (by simpa using fq)
          (segment_symm ℝ p q ▸ hyz) (by simp; exact hy')
        rw [this]; exact right_mem_segment ℝ _ _
      · have h0j' : σ 0 < σ j := hS.mono (lt_of_le_of_ne (Fin.zero_le j) (Ne.symm hj0))
        have fj0 : f q < f (γ (σ j)) := by
          rw [hq, ← hB.periodic (σ j)]; exact hf _ _ (by linarith) (by linarith) (by linarith)
        exact absurd (fy2.trans fyq) (not_le.mpr (lt_min fj0 fj1))
  · exact subset_inter (segment_subset_convexHull (by simp) (by simp))
      (hedge_last ▸ (inscribed γ hn σ).edge_subset_carrier (Fin.last n))

/-- **Adding a time in the closing gap is a Δ-move.** -/
theorem move_snoc :
    Move (knotOf (inscribed γ hn σ) (hB.isSimple_inscribed hn hS hh hMh))
      (knotOf (inscribed γ (hn.trans (Nat.le_succ n)) (Fin.snoc σ τ : Fin (n + 2) → ℝ))
        (hB.isSimple_inscribed _ (hS.snoc h1 h2) hh hMh)) := by
  refine Move.delta _ _ (Equiv.refl _) (0 : Fin 1) (γ τ)
    (fun i hi => absurd (Subsingleton.elim (α := Fin 1) i 0) hi) ?_ ?_
  · show inscribed γ _ (Fin.snoc σ τ : Fin (n + 2) → ℝ) = (inscribed γ hn σ).subdivideLast (γ τ)
    simp only [inscribed, Polygon.subdivideLast]
    congr 1
    exact Fin.comp_snoc γ σ τ
  · rw [knotOf_carrier]
    exact hB.convexHull_inter_carrier hn hS hh hMh h1 h2

end FineBounds

end QOU.MathlibExt.PL
