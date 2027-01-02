/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse

set_option autoImplicit false

/-!
# Making given points of a link vertices

`PolygonalLink.exists_vertices`: finitely many points of a link become vertices, by a Δ-equivalence that does not change
the point set. Each new edge is a part of an old one, in the same direction (`IsPart`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.PolygonalLink

open Set

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- The point at the parameter `t` of the edge `f`. -/
def at' (f : E × E) (t : ℝ) : E := (1 - t) • f.1 + t • f.2

lemma at'_mem (f : E × E) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : at' f t ∈ segment ℝ f.1 f.2 :=
  ⟨1 - t, t, by linarith, h0, by ring, rfl⟩

lemma exists_at' {f : E × E} {x : E} (h : x ∈ segment ℝ f.1 f.2) : ∃ t, 0 ≤ t ∧ t ≤ 1 ∧ x = at' f t := by
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := h
  refine ⟨t, ht, by linarith, ?_⟩
  rw [at', ← hst]; congr 2; ring

lemma at'_injective {f : E × E} (hf : f.1 ≠ f.2) : Function.Injective (at' f) := fun s t h => by
  by_contra hst
  apply hf
  have : (s - t) • (f.1 - f.2) = 0 := by
    have h' : at' f t - at' f s = 0 := sub_eq_zero.2 h.symm
    rw [← h', at', at']; module
  exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_left (sub_ne_zero.2 hst))

lemma at'_zero (f : E × E) : at' f 0 = f.1 := by simp [at']

lemma at'_one (f : E × E) : at' f 1 = f.2 := by simp [at']

/-- A point of an edge splits it. -/
lemma segment_split {f : E × E} {s t u : ℝ} (hsu : s < u) (hut : u < t) {z : E}
    (h : z ∈ segment ℝ (at' f s) (at' f t)) : z ∈ segment ℝ (at' f s) (at' f u) ∨ z ∈ segment ℝ (at' f u) (at' f t) := by
  obtain ⟨p, q, hp, hq, hpq, rfl⟩ := h
  obtain rfl : p = 1 - q := by linarith
  rcases le_total (s + q * (t - s)) u with h | h
  · refine Or.inl ⟨1 - q * (t - s) / (u - s), q * (t - s) / (u - s), ?_, ?_, by ring, ?_⟩
    · rw [sub_nonneg, div_le_one (by linarith)]; linarith
    · exact div_nonneg (mul_nonneg hq (by linarith)) (by linarith)
    · have : q * (t - s) / (u - s) * (u - s) = q * (t - s) := div_mul_cancel₀ _ (by linarith)
      set r := q * (t - s) / (u - s)
      calc _ = at' f (s + r * (u - s)) := by unfold at'; module
        _ = at' f (s + q * (t - s)) := by rw [this]
        _ = _ := by unfold at'; module
  · refine Or.inr ⟨1 - (s + q * (t - s) - u) / (t - u), (s + q * (t - s) - u) / (t - u), ?_, ?_, by ring, ?_⟩
    · rw [sub_nonneg, div_le_one (by linarith)]; nlinarith
    · exact div_nonneg (by linarith) (by linarith)
    · have : (s + q * (t - s) - u) / (t - u) * (t - u) = s + q * (t - s) - u := div_mul_cancel₀ _ (by linarith)
      set r := (s + q * (t - s) - u) / (t - u)
      calc _ = at' f (u + r * (t - u)) := by unfold at'; module
        _ = at' f (s + q * (t - s)) := by rw [this]; congr 1; ring
        _ = _ := by unfold at'; module

lemma mem_segment_at' {f : E × E} {s t u : ℝ} (hsu : s ≤ u) (hut : u ≤ t) :
    at' f u ∈ segment ℝ (at' f s) (at' f t) := by
  rcases (hsu.trans hut).eq_or_lt with e | h
  · obtain rfl : u = s := le_antisymm (e ▸ hut) hsu
    exact left_mem_segment ℝ _ _
  · refine ⟨1 - (u - s) / (t - s), (u - s) / (t - s), ?_, div_nonneg (by linarith) (by linarith), by ring, ?_⟩
    · rw [sub_nonneg, div_le_one (by linarith)]; linarith
    · have : (u - s) / (t - s) * (t - s) = u - s := div_mul_cancel₀ _ (by linarith)
      set r := (u - s) / (t - s)
      calc _ = at' f (s + r * (t - s)) := by unfold at'; module
        _ = _ := by rw [this]; congr 1; ring

/-- `e` is a part of the edge `f`, in the same direction. -/
def IsPart (e f : E × E) : Prop := ∃ s t, 0 ≤ s ∧ s < t ∧ t ≤ 1 ∧ e = (at' f s, at' f t)

lemma IsPart.refl (e : E × E) : IsPart e e := ⟨0, 1, le_rfl, one_pos, le_rfl, by rw [at'_zero, at'_one]⟩

lemma IsPart.subset {e f : E × E} (h : IsPart e f) : segment ℝ e.1 e.2 ⊆ segment ℝ f.1 f.2 := by
  obtain ⟨s, t, h0, h1, h2, rfl⟩ := h
  exact (convex_segment _ _).segment_subset (at'_mem f h0 (h1.le.trans h2)) (at'_mem f (h0.trans h1.le) h2)

/-- A vertex starts an edge. -/
lemma exists_next {L : PolygonalLink ℝ E} {a b : E} (h : (a, b) ∈ L.dedges) : ∃ c, (b, c) ∈ L.dedges := by
  obtain ⟨i, j, e⟩ := h
  exact ⟨_, i, (L.comp i).next j, by rw [(Prod.mk.inj e).2]⟩

/-- **Points of a link become vertices.** -/
theorem exists_vertices (L : PolygonalLink ℝ E) {S : Set E} (hS : S.Finite) (hSL : S ⊆ L.carrier) :
    ∃ L' : PolygonalLink ℝ E, DeltaEquiv L L' ∧ L'.carrier = L.carrier ∧
      (∀ e ∈ L'.dedges, ∃ f ∈ L.dedges, IsPart e f) ∧ (∀ x ∈ S, ∃ y, (x, y) ∈ L'.dedges) ∧
      ∀ e ∈ L'.dedges, e.1 ∈ S ∨ ∃ y, (e.1, y) ∈ L.dedges := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨L, .refl _, rfl, fun e he => ⟨e, he, .refl e⟩, fun x hx => hx.elim, fun e he => Or.inr ⟨e.2, he⟩⟩
  | @insert x S _ _ ih =>
    obtain ⟨M, h1, h2, h3, h4, h5⟩ := ih ((subset_insert _ _).trans hSL)
    have key : (∃ y, (x, y) ∈ M.dedges) → ∃ L' : PolygonalLink ℝ E, DeltaEquiv L L' ∧ L'.carrier = L.carrier ∧
        (∀ e ∈ L'.dedges, ∃ f ∈ L.dedges, IsPart e f) ∧ (∀ x' ∈ insert x S, ∃ y, (x', y) ∈ L'.dedges) ∧
        ∀ e ∈ L'.dedges, e.1 ∈ insert x S ∨ ∃ y, (e.1, y) ∈ L.dedges := fun hx =>
      ⟨M, h1, h2, h3, by rintro x' (rfl | hx'); exacts [hx, h4 x' hx'], fun e he => (h5 e he).imp_left Or.inr⟩
    obtain ⟨⟨a, b⟩, he, hx⟩ := mem_carrier.1 (h2 ▸ hSL (mem_insert x S) : x ∈ M.carrier)
    simp only at hx
    by_cases hxa : x = a
    · exact key ⟨b, hxa ▸ he⟩
    by_cases hxb : x = b
    · exact key (by obtain ⟨c, hc⟩ := exists_next he; exact ⟨c, hxb ▸ hc⟩)
    obtain ⟨M', g1, g2⟩ := M.exists_insert he (mem_openSegment_of_ne_left_right (Ne.symm hxa) (Ne.symm hxb) hx)
    -- the parameters
    obtain ⟨f, hf, s, t, k1, k2, k3, e⟩ := h3 _ he
    obtain ⟨r, r0, r1, hr⟩ := exists_at' (f := (a, b)) hx
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    have hxf : x = at' f (s + r * (t - s)) := by rw [hr]; unfold at'; module
    have hr0 : 0 < r := lt_of_le_of_ne r0 fun e => hxa (by rw [hxf, ← e]; congr 1; ring)
    have hr1 : r < 1 := lt_of_le_of_ne r1 fun e => hxb (by rw [hxf, e]; congr 1; ring)
    set u := s + r * (t - s) with hu
    have su : s < u := by nlinarith
    have ut : u < t := by nlinarith
    rw [hxf] at g2
    refine ⟨M', .trans _ _ _ h1 g1, ?_, ?_, ?_, ?_⟩
    · rw [← h2]
      ext z
      rw [mem_carrier, mem_carrier]
      constructor
      · rintro ⟨e, he', hz⟩
        rw [g2] at he'
        rcases he' with he' | rfl | rfl
        · exact ⟨e, he'.1, hz⟩
        · exact ⟨_, he, (convex_segment _ _).segment_subset (left_mem_segment ℝ _ _) (mem_segment_at' su.le ut.le) hz⟩
        · exact ⟨_, he, (convex_segment _ _).segment_subset (mem_segment_at' su.le ut.le) (right_mem_segment ℝ _ _) hz⟩
      · rintro ⟨e, he', hz⟩
        by_cases hee : e = (at' f s, at' f t)
        · subst hee
          rcases segment_split su ut hz with hz | hz
          · exact ⟨_, by rw [g2]; exact Or.inr (Or.inl rfl), hz⟩
          · exact ⟨_, by rw [g2]; exact Or.inr (Or.inr rfl), hz⟩
        · exact ⟨e, by rw [g2]; exact Or.inl ⟨he', hee⟩, hz⟩
    · intro e he'
      rw [g2] at he'
      rcases he' with he' | rfl | rfl
      · exact h3 e he'.1
      · exact ⟨f, hf, s, u, k1, su, ut.le.trans k3, rfl⟩
      · exact ⟨f, hf, u, t, k1.trans su.le, ut, k3, rfl⟩
    · rintro x' (rfl | hx')
      · exact ⟨at' f t, by rw [g2, hxf]; exact Or.inr (Or.inr rfl)⟩
      · obtain ⟨y, hy⟩ := h4 x' hx'
        by_cases hee : (x', y) = (at' f s, at' f t)
        · exact ⟨at' f u, by rw [g2, (Prod.mk.inj hee).1]; exact Or.inr (Or.inl rfl)⟩
        · exact ⟨y, by rw [g2]; exact Or.inl ⟨hy, hee⟩⟩
    · intro e he'
      rw [g2] at he'
      rcases he' with he' | rfl | rfl
      · exact (h5 e he'.1).imp_left Or.inr
      · exact (h5 _ he).imp_left Or.inr
      · exact Or.inl (Or.inl hxf.symm)

end QOU.MathlibExt.PL.PolygonalLink
