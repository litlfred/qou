/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.WordBridge
import BraidKnotOctonion.Topology.PL.LinkDiagram.Regular

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# A regular diagram of the closure of a braid word, with one crossing for each letter

* `GenBraid.isRegularProj_genClosure`: if at each `x` at most two strands of a geometric braid have the same `y`, and
  none at the breakpoints, then the closure has a regular projection, and its double points come from the
  strands.
* `GeomBraid.skewBraid w θ`: the picture of the braid word `w` in which the middle vertex of each crossing lies at `θ` instead of
  `1/2`. For `θ ≠ 1/2` no vertex lies over a crossing, and the projection of the closure is regular with at most one double point for
  each letter (`skew_isRegularProj`, `skew_ncard_le`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink
open GeomBraid (closureRect closureRect_injective closureRect_not_strip lvl one_le_lvl lvl_injective)

namespace GenBraid

variable {n K : ℕ} (B : GenBraid n K)

lemma eq_of {B B' : GenBraid n K} (h1 : B.x = B'.x) (h2 : B.pos = B'.pos) (h3 : B.perm = B'.perm) : B = B' := by
  cases B; cases B'
  simp only at h1 h2 h3
  subst h1 h2 h3; rfl

lemma exists_pt (hB : B.Distinct) {x : Fin 3 → ℝ} (hx : x ∈ (B.genClosure hB).carrier) :
    ∃ p k u, k < K + 5 ∧ u ∈ Ico (0 : ℝ) 1 ∧ x = B.pt p k u := by
  obtain ⟨e, ⟨a, i, rfl⟩, hx⟩ := mem_carrier.1 hx
  obtain ⟨s, u, hs, hu, hsu, rfl⟩ := hx
  obtain rfl : s = 1 - u := by linarith
  change ∃ p k u', k < K + 5 ∧ u' ∈ Ico (0 : ℝ) 1 ∧ (B.comp B.perm (repOf B.perm a)).seg i u = B.pt p k u'
  rcases hu.eq_or_lt with rfl | hu0
  · exact ⟨_, _, 0, Nat.mod_lt _ (by omega), ⟨le_rfl, one_pos⟩, B.comp_seg _ _ _⟩
  rcases hs.eq_or_lt with h | h
  · obtain rfl : u = 1 := by linarith
    rw [Polygon.seg_one, ← Polygon.seg_zero]
    exact ⟨_, _, 0, Nat.mod_lt _ (by omega), ⟨le_rfl, one_pos⟩, B.comp_seg _ _ _⟩
  · exact ⟨_, _, u, Nat.mod_lt _ (by omega), ⟨hu, by linarith⟩, B.comp_seg _ _ _⟩

lemma exists_pt_vertex (hB : B.Distinct) (a : Fin (B.genClosure hB).k) (i : Fin (((B.genClosure hB).comp a).n + 1)) :
    ∃ p k, k < K + 5 ∧ ((B.genClosure hB).comp a).v i = B.pt p k 0 := by
  refine ⟨(B.perm ^ (i.val / (K + 5))) (repOf B.perm a), i.val % (K + 5), Nat.mod_lt _ (by omega), ?_⟩
  exact ((B.comp B.perm (repOf B.perm a)).seg_zero i).symm.trans (B.comp_seg _ _ _)

/-- Two points over one point of the plane: they are equal, or lie on two strands at the same `x`. -/
lemma eq_or_strands {p p' : Fin n} {k k' : ℕ} {u u' : ℝ} (hk : k < K + 5) (hk' : k' < K + 5) (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : pr (B.pt p k u) = pr (B.pt p' k' u')) :
    (p = p' ∧ k = k' ∧ u = u') ∨ ∃ h : k < K, k' = k ∧ u' = u ∧ (B.lerpYZ p ⟨k, h⟩ u).1 = (B.lerpYZ p' ⟨k, h⟩ u).1 := by
  have h0 : B.pt p k u 0 = B.pt p' k' u' 0 := congrArg Prod.fst h
  have h1 : B.pt p k u 1 = B.pt p' k' u' 1 := congrArg Prod.snd h
  have hm := B.x_nonneg (Fin.last K)
  have arc : ∀ {p p' : Fin n} {k k' : ℕ} {u u' : ℝ} (hA : k < K), ¬ k' < K → k' < K + 5 → u ∈ Ico (0 : ℝ) 1 →
      u' ∈ Ico (0 : ℝ) 1 → B.pt p k u 0 = B.pt p' k' u' 0 → B.pt p k u 1 = B.pt p' k' u' 1 → False := by
    intro p p' k k' u u' hA hB hk' hu hu' h0 h1
    rw [B.pt_strip p hA, B.pt_arc p' hB] at h0 h1
    change B.xlerp ⟨k, hA⟩ u = (closureRect _ _ _ _).1 at h0
    change (B.lerpYZ p ⟨k, hA⟩ u).1 = (closureRect _ _ _ _).2 at h1
    have hx := B.xlerp_mem ⟨k, hA⟩ hu
    refine closureRect_not_strip (m := B.x (Fin.last K)) (a := lvl (B.perm p')) (j := k' - K) hm
      (by linarith [one_le_lvl (B.perm p')]) (by omega) hu' ⟨?_, ?_, ?_⟩
    · rw [← h0]; linarith [B.x_nonneg (⟨k, hA⟩ : Fin K).castSucc]
    · rw [← h0]; linarith [B.x_le_last (⟨k, hA⟩ : Fin K).succ]
    · rw [← h1]; linarith [B.lerpYZ_fst_le p ⟨k, hA⟩ (Ico_subset_Icc_self hu)]
  by_cases hA : k < K <;> by_cases hB : k' < K
  · rw [B.pt_strip p hA, B.pt_strip p' hB] at h0 h1
    obtain ⟨hj, rfl⟩ := B.xlerp_injective hu hu' h0
    obtain rfl : k = k' := congrArg Fin.val hj
    exact Or.inr ⟨hA, rfl, rfl, h1⟩
  · exact (arc hA hB hk' hu hu' h0 h1).elim
  · exact (arc hB hA hk hu' hu h0.symm h1.symm).elim
  · rw [B.pt_arc p hA, B.pt_arc p' hB] at h0 h1
    obtain ⟨ha, hj, rfl⟩ := closureRect_injective hm (by linarith [one_le_lvl (B.perm p)])
      (by linarith [one_le_lvl (B.perm p')]) (by omega : k - K < 5) (by omega : k' - K < 5) hu hu' (Prod.ext h0 h1)
    exact Or.inl ⟨B.perm.injective (lvl_injective ha), by omega, rfl⟩

/-- **A regular projection of a closed braid.** -/
theorem isRegularProj_genClosure (hB : B.Distinct)
    (h2 : ∀ (j : Fin K) (u : ℝ), u ∈ Ico (0 : ℝ) 1 → ∀ p p' p'', (B.lerpYZ p j u).1 = (B.lerpYZ p' j u).1 →
      (B.lerpYZ p j u).1 = (B.lerpYZ p'' j u).1 → p = p' ∨ p = p'' ∨ p' = p'')
    (h0 : ∀ (j : Fin K) p p', (B.lerpYZ p j 0).1 = (B.lerpYZ p' j 0).1 → p = p') : (B.genClosure hB).IsRegularProj := by
  refine ⟨fun x hx y hy z hz hxy hxz => ?_, fun a i x hx h => ?_⟩
  · obtain ⟨p, k, u, hk, hu, rfl⟩ := B.exists_pt hB hx
    obtain ⟨p', k', u', hk', hu', rfl⟩ := B.exists_pt hB hy
    obtain ⟨p'', k'', u'', hk'', hu'', rfl⟩ := B.exists_pt hB hz
    rcases B.eq_or_strands hk hk' hu hu' hxy with ⟨rfl, rfl, rfl⟩ | ⟨hK, rfl, rfl, e⟩
    · exact Or.inl rfl
    rcases B.eq_or_strands hk hk'' hu hu'' hxz with ⟨rfl, rfl, rfl⟩ | ⟨_, rfl, rfl, e'⟩
    · exact Or.inr (Or.inl rfl)
    rcases h2 _ _ hu p p' p'' e e' with rfl | rfl | rfl
    exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)]
  · obtain ⟨p, k, u, hk, hu, rfl⟩ := B.exists_pt hB hx
    obtain ⟨p', k', hk', e⟩ := B.exists_pt_vertex hB a i
    rw [e] at h ⊢
    rcases B.eq_or_strands hk hk' hu ⟨le_rfl, one_pos⟩ h with ⟨rfl, rfl, rfl⟩ | ⟨hK, rfl, rfl, e⟩
    · rfl
    · rw [h0 _ _ _ e]

/-- The double points come from the strands. -/
lemma exists_of_doublePoint (hB : B.Distinct) {z : ℝ × ℝ} (hz : z ∈ (B.genClosure hB).doublePoints) :
    ∃ (j : Fin K) (u : ℝ) (p p' : Fin n), u ∈ Ico (0 : ℝ) 1 ∧ p ≠ p' ∧ (B.lerpYZ p j u).1 = (B.lerpYZ p' j u).1 ∧
      z = (B.xlerp j u, (B.lerpYZ p j u).1) := by
  obtain ⟨x, hx, y, hy, hxy, rfl, h⟩ := hz
  obtain ⟨p, k, u, hk, hu, rfl⟩ := B.exists_pt hB hx
  obtain ⟨p', k', u', hk', hu', rfl⟩ := B.exists_pt hB hy
  rcases B.eq_or_strands hk hk' hu hu' h.symm with ⟨rfl, rfl, rfl⟩ | ⟨hK, rfl, rfl, e⟩
  · exact absurd rfl hxy
  · exact ⟨⟨_, hK⟩, _, p, p', hu, fun e => hxy (by rw [e]), e, by rw [B.pt_strip p hK]; rfl⟩

end GenBraid

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

/-- The strands of a crossing meet in the plane at the middle only. -/
lemma swap_level {i : Fin (n - 1)} {q q' : Fin n} (hq : q ≠ q') {ξ : ℝ} (h0 : 0 ≤ ξ) (h1 : ξ ≤ 1)
    (h : (1 - ξ) * lvl q + ξ * lvl (Equiv.swap (loIdx i) (hiIdx i) q) =
      (1 - ξ) * lvl q' + ξ * lvl (Equiv.swap (loIdx i) (hiIdx i) q')) :
    ξ = 1 / 2 ∧ (q = loIdx i ∧ q' = hiIdx i ∨ q = hiIdx i ∧ q' = loIdx i) := by
  have hl : lvl (loIdx i) = (i.val : ℝ) + 1 := by simp [lvl, loIdx]
  have hh : lvl (hiIdx i) = (i.val : ℝ) + 2 := by simp [lvl, hiIdx]; ring
  have far : ∀ q : Fin n, q ≠ loIdx i → q ≠ hiIdx i → lvl q ≤ (i.val : ℝ) ∨ (i.val : ℝ) + 3 ≤ lvl q := by
    intro q h1 h2
    have e1 : q.val ≠ i.val := fun e => h1 (Fin.ext (by simp [loIdx, e]))
    have e2 : q.val ≠ i.val + 1 := fun e => h2 (Fin.ext (by simp [hiIdx, e]))
    unfold lvl
    rcases Nat.lt_or_gt_of_ne e1 with h | h
    · left; exact_mod_cast h
    · right
      have : (i.val : ℝ) + 2 ≤ q.val := by exact_mod_cast (by omega : i.val + 2 ≤ q.val)
      linarith
  by_cases a1 : q = loIdx i <;> by_cases a2 : q' = loIdx i
  · exact absurd (a1.trans a2.symm) hq
  · subst a1
    rw [Equiv.swap_apply_left] at h
    by_cases a3 : q' = hiIdx i
    · subst a3
      rw [Equiv.swap_apply_right, hl, hh] at h
      exact ⟨by linarith, Or.inl ⟨rfl, rfl⟩⟩
    · rw [Equiv.swap_apply_of_ne_of_ne a2 a3, hl, hh] at h
      rcases far q' a2 a3 with h' | h' <;> linarith
  · subst a2
    rw [Equiv.swap_apply_left] at h
    by_cases a3 : q = hiIdx i
    · subst a3
      rw [Equiv.swap_apply_right, hl, hh] at h
      exact ⟨by linarith, Or.inr ⟨rfl, rfl⟩⟩
    · rw [Equiv.swap_apply_of_ne_of_ne a1 a3, hl, hh] at h
      rcases far q a1 a3 with h' | h' <;> linarith
  · by_cases a3 : q = hiIdx i
    · subst a3
      by_cases a4 : q' = hiIdx i
      · exact absurd a4.symm hq
      rw [Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne a2 a4, hl, hh] at h
      rcases far q' a2 a4 with h' | h' <;> linarith
    · rw [Equiv.swap_apply_of_ne_of_ne a1 a3] at h
      by_cases a4 : q' = hiIdx i
      · subst a4
        rw [Equiv.swap_apply_right, hl, hh] at h
        rcases far q a1 a3 with h' | h' <;> linarith
      · rw [Equiv.swap_apply_of_ne_of_ne a2 a4] at h
        exact absurd (lvl_injective (by linarith)) hq

/-- The `y` of the strand from `p` at the time `ξ` of the crossing `s`. -/
noncomputable def skewY (p : Fin n) (s : ℕ) (ξ : ℝ) : ℝ :=
  -((1 - ξ) * lvl (prefixPerm w s p) + ξ * lvl (prefixPerm w (s + 1) p))

/-- **The picture of a braid word with the middle vertices at `θ`.** -/
noncomputable def skewBraid (θ : ℝ) (h0 : 0 < θ) (h1 : θ < 1) : GenBraid n (2 * w.length) where
  x j := (j.val / 2 : ℕ) + (j.val % 2 : ℕ) * θ
  x_strictMono a b h := by
    have h : a.val < b.val := h
    rcases (Nat.div_le_div_right (c := 2) h.le).lt_or_eq with h2 | h2
    · have h3 : ((a.val / 2 : ℕ) : ℝ) + 1 ≤ (b.val / 2 : ℕ) := by exact_mod_cast h2
      have h4 : ((a.val % 2 : ℕ) : ℝ) ≤ 1 := by exact_mod_cast Nat.le_of_lt_succ (Nat.mod_lt _ (by norm_num))
      have h5 : (0 : ℝ) ≤ (b.val % 2 : ℕ) := Nat.cast_nonneg _
      simp only; nlinarith
    · have e1 : a.val % 2 = 0 := by omega
      have e2 : b.val % 2 = 1 := by omega
      simp only [h2, e1, e2]; push_cast; linarith
  x_zero := by simp
  pos p j := (skewY w p (j.val / 2) ((j.val % 2 : ℕ) * θ),
    (j.val % 2 : ℕ) * zeta w (j.val / 2) (prefixPerm w (j.val / 2) p))
  perm := endPerm w
  pos_zero p := by simp [skewY, prefixPerm]
  pos_last p := by simp [skewY, endPerm]
  pos_fst_le p j := by
    have a1 := one_le_lvl (prefixPerm w (j.val / 2) p)
    have a2 := one_le_lvl (prefixPerm w (j.val / 2 + 1) p)
    have h4 : ((j.val % 2 : ℕ) : ℝ) ≤ 1 := by exact_mod_cast Nat.le_of_lt_succ (Nat.mod_lt _ (by norm_num))
    have h5 : (0 : ℝ) ≤ (j.val % 2 : ℕ) := Nat.cast_nonneg _
    have h6 : 0 ≤ ((j.val % 2 : ℕ) : ℝ) * θ := mul_nonneg h5 h0.le
    have h7 : ((j.val % 2 : ℕ) : ℝ) * θ ≤ 1 := by nlinarith
    simp only [skewY]; nlinarith

variable {w} {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 1)

/-- The pieces, by the time of the crossing. -/
lemma skew_piece (j : Fin (2 * w.length)) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) : ∃ s < w.length, ∃ ξ τ : ℝ, 0 ≤ ξ ∧ ξ < 1 ∧
    (u = 0 → ξ = 0 ∨ ξ = θ) ∧ (ξ ≠ 0 → τ ≠ 0) ∧ (skewBraid w θ h0 h1).xlerp j u = s + ξ ∧
    ∀ p, (skewBraid w θ h0 h1).lerpYZ p j u = (skewY w p s ξ, τ * zeta w s (prefixPerm w s p)) := by
  obtain ⟨u0, u1⟩ := hu
  have hs : j.val / 2 < w.length := by have := j.isLt; omega
  rcases Nat.mod_two_eq_zero_or_one j.val with hj | hj
  · have e1 : (j.val + 1) / 2 = j.val / 2 := by omega
    have e2 : (j.val + 1) % 2 = 1 := by omega
    refine ⟨j.val / 2, hs, u * θ, u, mul_nonneg u0 h0.le, by nlinarith, fun h => Or.inl (by rw [h, zero_mul]),
      fun h e => h (by rw [e, zero_mul]), ?_, fun p => ?_⟩
    · simp only [GenBraid.xlerp, skewBraid, Fin.coe_castSucc, Fin.val_succ, hj, e1, e2]; push_cast; ring
    · simp only [GenBraid.lerpYZ, skewBraid, skewY, Fin.coe_castSucc, Fin.val_succ, hj, e1, e2]
      refine Prod.ext ?_ ?_ <;> simp only <;> push_cast <;> ring
  · have e1 : (j.val + 1) / 2 = j.val / 2 + 1 := by omega
    have e2 : (j.val + 1) % 2 = 0 := by omega
    refine ⟨j.val / 2, hs, θ + u * (1 - θ), 1 - u, by nlinarith, by nlinarith, fun h => Or.inr (by rw [h]; ring),
      fun _ => by linarith, ?_, fun p => ?_⟩
    · simp only [GenBraid.xlerp, skewBraid, Fin.coe_castSucc, Fin.val_succ, hj, e1, e2]; push_cast; ring
    · simp only [GenBraid.lerpYZ, skewBraid, skewY, Fin.coe_castSucc, Fin.val_succ, hj, e1, e2]
      refine Prod.ext ?_ ?_ <;> simp only <;> push_cast <;> ring

lemma skewY_eq {s : ℕ} (hs : s < w.length) {ξ : ℝ} (x0 : 0 ≤ ξ) (x1 : ξ < 1) {p p' : Fin n} (hp : p ≠ p')
    (h : skewY w p s ξ = skewY w p' s ξ) : ξ = 1 / 2 ∧
      (prefixPerm w s p = loIdx (w.get ⟨s, hs⟩).gen ∧ prefixPerm w s p' = hiIdx (w.get ⟨s, hs⟩).gen ∨
        prefixPerm w s p = hiIdx (w.get ⟨s, hs⟩).gen ∧ prefixPerm w s p' = loIdx (w.get ⟨s, hs⟩).gen) := by
  unfold skewY at h
  rw [neg_inj, prefixPerm_succ w hs, prefixPerm_succ w hs] at h
  exact swap_level (fun e => hp ((prefixPerm w s).injective e)) x0 x1.le h

lemma skew_distinct : (skewBraid w θ h0 h1).Distinct := by
  refine GenBraid.distinct_of_Ico _ fun j u hu p p' h => ?_
  obtain ⟨s, hs, ξ, τ, x0, x1, -, ht, -, hl⟩ := skew_piece (w := w) h0 h1 j hu
  rw [hl, hl] at h
  by_contra hp
  obtain ⟨hx, hq⟩ := skewY_eq hs x0 x1 hp (congrArg Prod.fst h)
  have hτ := ht (by rw [hx]; norm_num)
  have hz := mul_left_cancel₀ hτ (congrArg Prod.snd h)
  have hne := loIdx_ne_hiIdx (w.get ⟨s, hs⟩).gen
  have z1 : zeta w s (loIdx (w.get ⟨s, hs⟩).gen) = sgn hs := by simp [zeta, hs, sgn]
  have z2 : zeta w s (hiIdx (w.get ⟨s, hs⟩).gen) = -sgn hs := by
    simp only [zeta, hs, dite_true, if_neg (Ne.symm hne), if_true, sgn]; split_ifs <;> norm_num
  have hsq := sgn_sq hs
  rcases hq with ⟨e, e'⟩ | ⟨e, e'⟩ <;> rw [e, e', z1, z2] at hz <;> nlinarith

/-- **The projection is regular.** -/
theorem skew_isRegularProj (hθ : θ ≠ 1 / 2) :
    ((skewBraid w θ h0 h1).genClosure (skew_distinct h0 h1)).IsRegularProj := by
  refine GenBraid.isRegularProj_genClosure _ _ (fun j u hu p p' p'' h h' => ?_) fun j p p' h => ?_
  · obtain ⟨s, hs, ξ, τ, x0, x1, -, -, -, hl⟩ := skew_piece (w := w) h0 h1 j hu
    rw [hl, hl] at h h'
    by_contra hc
    push_neg at hc
    obtain ⟨-, a1⟩ := skewY_eq hs x0 x1 hc.1 h
    obtain ⟨-, a2⟩ := skewY_eq hs x0 x1 hc.2.1 h'
    have hne := loIdx_ne_hiIdx (w.get ⟨s, hs⟩).gen
    apply hc.2.2
    apply (prefixPerm w s).injective
    rcases a1 with ⟨e1, e2⟩ | ⟨e1, e2⟩ <;> rcases a2 with ⟨e3, e4⟩ | ⟨e3, e4⟩
    · rw [e2, e4]
    · exact absurd (e1.symm.trans e3) hne
    · exact absurd (e3.symm.trans e1) hne
    · rw [e2, e4]
  · obtain ⟨s, hs, ξ, τ, x0, x1, hx, -, -, hl⟩ := skew_piece (w := w) h0 h1 j (u := 0) ⟨le_rfl, one_pos⟩
    rw [hl, hl] at h
    by_contra hp
    obtain ⟨e, -⟩ := skewY_eq hs x0 x1 hp h
    rcases hx rfl with h | h
    · rw [h] at e; norm_num at e
    · exact hθ (h.symm.trans e)

/-- **At most one double point for each letter.** -/
theorem skew_ncard_le : ((skewBraid w θ h0 h1).genClosure (skew_distinct h0 h1)).doublePoints.ncard ≤ w.length := by
  have hsub : ((skewBraid w θ h0 h1).genClosure (skew_distinct h0 h1)).doublePoints ⊆
      Set.range fun s : Fin w.length => ((s.val : ℝ) + 1 / 2, -((w.get s).gen.val + 3 / 2 : ℝ)) := by
    intro z hz
    obtain ⟨j, u, p, p', hu, hp, h, rfl⟩ := GenBraid.exists_of_doublePoint _ _ hz
    obtain ⟨s, hs, ξ, τ, x0, x1, -, -, hx, hl⟩ := skew_piece (w := w) h0 h1 j hu
    rw [hl, hl] at h
    obtain ⟨rfl, hq⟩ := skewY_eq hs x0 x1 hp h
    refine ⟨⟨s, hs⟩, ?_⟩
    rw [hx, hl]
    have k1 := lvl_lo hs
    have k2 := lvl_hi hs
    refine Prod.ext rfl ?_
    simp only [skewY]
    rw [prefixPerm_succ w hs]
    rcases hq with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e] <;> unfold crossingSwap
    · rw [Equiv.swap_apply_left, k1, k2]; ring
    · rw [Equiv.swap_apply_right, k1, k2]; ring
  calc _ ≤ (Set.range fun s : Fin w.length => ((s.val : ℝ) + 1 / 2, -((w.get s).gen.val + 3 / 2 : ℝ))).ncard :=
        Set.ncard_le_ncard hsub (Set.finite_range _)
    _ ≤ Nat.card (Fin w.length) := by
        rw [← Set.image_univ, ← Set.ncard_univ]; exact Set.ncard_image_le Set.finite_univ
    _ = w.length := by rw [Nat.card_eq_fintype_card, Fintype.card_fin]

/-- The picture with the middle vertices at `1/2` is the picture of the word. -/
lemma skewBraid_half (h0 : (0 : ℝ) < 1 / 2) (h1 : (1 / 2 : ℝ) < 1) : skewBraid w (1 / 2) h0 h1 = geomBraid w := by
  have hx : (skewBraid w (1 / 2) h0 h1).x = (geomBraid w).x := by
    funext j
    have h : (j.val : ℝ) = 2 * (j.val / 2 : ℕ) + (j.val % 2 : ℕ) := by exact_mod_cast (Nat.div_add_mod j.val 2).symm
    change ((j.val / 2 : ℕ) : ℝ) + (j.val % 2 : ℕ) * (1 / 2) = (j.val : ℝ) / 2
    rw [h]; ring
  have hp : (skewBraid w (1 / 2) h0 h1).pos = (geomBraid w).pos := by
    funext p j
    change (skewY w p (j.val / 2) ((j.val % 2 : ℕ) * (1 / 2)), _) = wordPos w p j.val
    unfold wordPos stripYZ skewY
    rcases Nat.mod_two_eq_zero_or_one j.val with hj | hj
    · simp [hj]
    · have hs : j.val / 2 < w.length := by have := j.isLt; omega
      rw [prefixPerm_succ w hs]
      simp only [hj, hs, dite_true, one_ne_zero, if_false]
      refine Prod.ext ?_ ?_ <;> simp only <;> push_cast <;> ring
  exact GenBraid.eq_of hx hp rfl

end GeomBraid

end QOU.MathlibExt.PL
