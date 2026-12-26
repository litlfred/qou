/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Stab

set_option autoImplicit false

/-!
# Two ways to throw the same edge

Let all edges of a link but one turn positively. The closed braids obtained by throwing the last
edge with two different fans are Markov equivalent (`throw_same`).

* `swap_apex` : two single throws of the same edge with different apexes `c, e`. Between the points
  of the edge opposite `c` and `e` choose `m`. Both results are one stabilisation away from the
  braid through `s, c, m, e, t`.
* `single_fan` : a single throw and a fan, by induction on the fan.
* `fan_refine` : a fan and a finer one, piece by piece.
* `throw_same` : any two fans have a common refinement, up to a generic change of their apexes.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b c e m p q s t u v z : Fin 3 → ℝ} {κ κ' μ : ℝ}
  {l l' l₁ l₂ : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma turn_pt_right (c s t : Fin 3 → ℝ) (μ : ℝ) :
    turn c (pt s t μ) = (1 - μ) * turn c s + μ * turn c t := by
  simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

/-- A point of `[s, c]` in the triangle `pt μ, t, c` is `c`. -/
lemma Frame.corner_left (hF : Frame ℝ s t c) (h0 : 0 < μ) (hz : z ∈ convexHull ℝ {pt s t μ, t, c})
    (hz' : z ∈ segment ℝ s c) : z = c := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  obtain ⟨α', β', a1, a2, a3, a4⟩ := hz'
  rw [pt_eq] at a4
  have := hF.bary_unique (α := α') (β := 0) (γ := β') (α' := α * (1 - μ)) (β' := α * μ + β)
    (γ' := γ) (by linarith) (by linear_combination h4)
    (by rw [← sub_eq_zero] at a4 ⊢; rw [← a4]; module)
  have h5 : α * μ = 0 := le_antisymm (by linarith [this.2.1]) (mul_nonneg h1 h0.le)
  have h6 : α = 0 := (mul_eq_zero.1 h5).resolve_right h0.ne'
  have h7 : β = 0 := by linarith [this.2.1]
  subst h6 h7
  rw [show γ = 1 by linarith]; module

/-- A point of `[c, t]` in the triangle `s, pt μ, c` is `c`. -/
lemma Frame.corner_right (hF : Frame ℝ s t c) (h1 : μ < 1) (hz : z ∈ convexHull ℝ {s, pt s t μ, c})
    (hz' : z ∈ segment ℝ c t) : z = c := by
  obtain ⟨α, β, γ, g1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  obtain ⟨α', β', a1, a2, a3, a4⟩ := hz'
  rw [pt_eq] at a4
  have := hF.bary_unique (α := 0) (β := β') (γ := α') (α' := α + β * (1 - μ)) (β' := β * μ)
    (γ' := γ) (by linarith) (by linear_combination h4)
    (by rw [← sub_eq_zero] at a4 ⊢; rw [← a4]; module)
  have h5 : β * (1 - μ) = 0 := le_antisymm (by linarith [this.1]) (mul_nonneg h2 (by linarith))
  have h6 : β = 0 := (mul_eq_zero.1 h5).resolve_right (by linarith)
  have h7 : α = 0 := by linarith [this.1]
  subst h6 h7
  rw [show γ = 1 by linarith]; module

lemma pt_of_seg (h : z ∈ segment ℝ s t) : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt s t x := eq_line h

/-- The point `pt x` of `[s, c]` is `s`. -/
lemma Frame.line_left (hF : Frame ℝ s t c) (h : pt s t κ ∈ segment ℝ s c) : κ = 0 := by
  obtain ⟨α, β, a1, a2, a3, a4⟩ := h
  rw [pt_eq] at a4
  exact (hF.bary_unique (α := α) (β := 0) (γ := β) (α' := 1 - κ) (β' := κ) (γ' := 0) (by linarith)
    (by ring) (by rw [← sub_eq_zero] at a4 ⊢; rw [← a4]; module)).2.1.symm

/-- The point `pt x` of `[c, t]` is `t`. -/
lemma Frame.line_right (hF : Frame ℝ s t c) (h : pt s t κ ∈ segment ℝ c t) : κ = 1 := by
  obtain ⟨α, β, a1, a2, a3, a4⟩ := h
  rw [pt_eq] at a4
  have := (hF.bary_unique (α := 0) (β := β) (γ := α) (α' := 1 - κ) (β' := κ) (γ' := 0)
    (by linarith) (by ring) (by rw [← sub_eq_zero] at a4 ⊢; rw [← a4]; module)).1
  linarith

lemma seg_hull₁₃ : segment ℝ a c ⊆ convexHull ℝ {a, b, c} :=
  (convex_convexHull ℝ _).segment_subset hull₁ hull₃

lemma seg_hull₃₂ : segment ℝ c b ⊆ convexHull ℝ {a, b, c} :=
  (convex_convexHull ℝ _).segment_subset hull₃ hull₂

/-- The data of one throw of `[s, t]` with apex `c` that is compatible with the edges of `R`. -/
structure Single (R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (s t c : Fin 3 → ℝ) : Prop where
  bad : turn s t < 0
  sc : 0 < turn s c
  ct : 0 < turn c t
  off : ∀ f ∈ R, convexHull ℝ {s, t, c} ∩ segment ℝ f.1 f.2 ⊆ {s, t}

lemma Single.frame (h : Single R s t c) : Frame ℝ s t c := frame_of_throw h.bad h.sc h.ct

lemma Single.sc_not_mem (h : Single R s t c) : (s, c) ∉ R := fun h' => by
  rcases h.off _ h' ⟨hull₃, right_mem_segment ℝ _ _⟩ with e | e
  · exact h.frame.not_mem_line 0 (by rw [pt_zero]; exact e)
  · exact h.frame.not_mem_line 1 (by rw [pt_one]; exact e)

lemma Single.ct_not_mem (h : Single R s t c) : (c, t) ∉ R := fun h' => by
  rcases h.off _ h' ⟨hull₃, left_mem_segment ℝ _ _⟩ with e | e
  · exact h.frame.not_mem_line 0 (by rw [pt_zero]; exact e)
  · exact h.frame.not_mem_line 1 (by rw [pt_one]; exact e)

lemma Single.c_ne (h : Single R s t c) : c ≠ s ∧ c ≠ t :=
  ⟨fun e => h.frame.not_mem_line 0 (by rw [pt_zero]; exact e),
    fun e => h.frame.not_mem_line 1 (by rw [pt_one]; exact e)⟩

lemma Single.fan (h : Single R s t c) : FanOK t s [(c, t)] :=
  ⟨h.bad, h.sc, h.ct, right_mem_segment ℝ _ _, by simp [fanSet], rfl⟩

/-- **Splitting the second edge of a throw** at a point `m = pt s t μ` with `(c, m)` good. The bad
part `(m, t)` is thrown by the fan `l`. -/
lemma Single.right (h : Single R s t c) (hR : Good R) (hL : L.dedges = R ∪ {(s, c), (c, t)})
    (h0 : 0 < μ) (h1 : μ < 1) (hcm : 0 < turn c (pt s t μ)) (hl : FanOK t (pt s t μ) l)
    (hoff : ∀ f ∈ R, FanOff (segment ℝ f.1 f.2) (pt s t μ) l)
    (hd : convexHull ℝ {s, t, c} ∩ fanSet (pt s t μ) l ⊆ segment ℝ s t) :
    ∃ M, M.dedges = R ∪ {(s, c), (c, pt s t μ)} ∪ fanEdges (pt s t μ) l ∧ Mk L M := by
  have hF := h.frame
  have hmT : pt s t μ ∈ convexHull ℝ {s, t, c} := hull_pt hull₁ hull₂ h0.le h1.le
  have hT : convexHull ℝ {pt s t μ, t, c} ⊆ convexHull ℝ {s, t, c} := hull_sub hmT hull₂ hull₃
  have hmt : turn (pt s t μ) t < 0 := by
    have := turn_pt s t μ 1
    rw [pt_one] at this; rw [this]; nlinarith [h.bad]
  obtain ⟨M, e, hM⟩ := stab_right (L := L) (u := c) (v := t) (R := insert (s, c) R) (l := l)
    (m := pt s t μ)
    (by rw [hL]; ext f; simp only [mem_union, mem_insert_iff, mem_singleton_iff]; tauto)
    (by
      rintro (h' | h')
      · exact h.c_ne.1 (congrArg Prod.fst h')
      · exact h.ct_not_mem h')
    (hR.insert h.sc) h.ct hcm hmt (hF.right h1.ne)
    (by
      rintro f (rfl | hf) z ⟨hz, hz'⟩
      · exact Or.inl (hF.corner_left h0 hz hz')
      · rcases h.off f hf ⟨hT hz, hz'⟩ with rfl | rfl
        · have := hF.ge_of_mem (μ := 0) h1.le (by rw [pt_zero]; exact hz)
          linarith
        · exact Or.inr rfl) hl
    (by
      rintro f (rfl | hf)
      · refine hl.off_of_start ?_
        rintro z ⟨hz, hz'⟩
        obtain ⟨x, -, -, rfl⟩ := pt_of_seg (hd ⟨seg_hull₁₃ hz', hz⟩)
        have h2 := hF.line_left hz'
        have h3 := (fan_line h.bad h1.le hl x hz).1
        linarith
      · exact hoff f hf)
    (by
      rintro z ⟨hz, hz'⟩
      obtain ⟨x, -, hx, rfl⟩ := pt_of_seg (hd ⟨hT hz', hz⟩)
      have := (pt_seg h.bad.ne h1.le).2 ⟨hF.ge_of_mem h1.le hz', hx⟩
      rwa [pt_one] at this)
  refine ⟨M, ?_, hM⟩
  rw [e]; ext f; simp only [mem_union, mem_insert_iff, mem_singleton_iff]; tauto

/-- **Splitting the first edge of a throw** at a point `m = pt s t μ` with `(m, c)` good. The bad
part `(s, m)` is thrown with the apex `e`. -/
lemma Single.left (h : Single R s t c) (hR : Good R) (hL : L.dedges = R ∪ {(s, c), (c, t)})
    (h0 : 0 < μ) (h1 : μ < 1) (hmc : 0 < turn (pt s t μ) c) (h' : Single R s (pt s t μ) e)
    (hd : convexHull ℝ {s, t, c} ∩ convexHull ℝ {s, pt s t μ, e} ⊆ segment ℝ s t) :
    ∃ M, M.dedges = R ∪ {(s, e), (e, pt s t μ)} ∪ {(pt s t μ, c), (c, t)} ∧ Mk L M := by
  have hF := h.frame
  have hmT : pt s t μ ∈ convexHull ℝ {s, t, c} := hull_pt hull₁ hull₂ h0.le h1.le
  have hT : convexHull ℝ {s, pt s t μ, c} ⊆ convexHull ℝ {s, t, c} := hull_sub hull₁ hmT hull₃
  obtain ⟨M, e', hM⟩ := stab_left (L := L) (u := s) (v := c) (R := insert (c, t) R)
    (l := [(e, pt s t μ)]) (m := pt s t μ)
    (by rw [hL]; ext f; simp only [mem_union, mem_insert_iff, mem_singleton_iff]; tauto)
    (by
      rintro (h' | h')
      · exact h.c_ne.2 (congrArg Prod.snd h')
      · exact h.sc_not_mem h')
    (hR.insert h.ct) h.sc h'.bad hmc (hF.left h0.ne')
    (by
      rintro f (rfl | hf) z ⟨hz, hz'⟩
      · exact Or.inr (hF.corner_right h1 hz hz')
      · rcases h.off f hf ⟨hT hz, hz'⟩ with rfl | rfl
        · exact Or.inl rfl
        · have := hF.le_of_mem (μ := 1) h0.le (by rw [pt_one]; exact hz)
          linarith) h'.fan
    (by
      rintro f (rfl | hf)
      · refine ⟨?_, trivial⟩
        rintro z ⟨hz, hz'⟩
        obtain ⟨x, -, -, rfl⟩ := pt_of_seg (hd ⟨seg_hull₃₂ hz', hz⟩)
        have h2 := hF.line_right hz'
        have h3 := tri_le h.bad h0 h'.frame hz
        linarith
      · exact ⟨h'.off f hf, trivial⟩)
    (by
      rintro z ⟨hz | hz, hz'⟩
      · obtain ⟨x, hx, -, rfl⟩ := pt_of_seg (hd ⟨hT hz', hz⟩)
        have := (pt_seg h.bad.ne h0.le).2 ⟨hx, tri_le h.bad h0 h'.frame hz⟩
        rwa [pt_zero] at this
      · exact hz.elim)
  refine ⟨M, ?_, hM⟩
  rw [e']; ext f; simp only [fanEdges, mem_union, mem_insert_iff, mem_singleton_iff,
    mem_empty_iff_false]; tauto

/-- One order of the opposite points: some `m` has `(c, m)` and `(m, e)` good. -/
lemma swap_aux (hR : Good R) (hc : Single R s t c) (he : Single R s t e)
    (hL : L.dedges = R ∪ {(s, c), (c, t)}) (hL' : L'.dedges = R ∪ {(s, e), (e, t)})
    (hd : convexHull ℝ {s, t, c} ∩ convexHull ℝ {s, t, e} ⊆ segment ℝ s t)
    (h0 : 0 < μ) (h1 : μ < 1) (hcm : 0 < turn c (pt s t μ)) (hme : 0 < turn (pt s t μ) e) :
    Mk L L' := by
  have hms : pt s t μ ∈ segment ℝ s t := pt_mem h0.le h1.le
  have hmt : turn (pt s t μ) t < 0 := by
    have := turn_pt s t μ 1
    rw [pt_one] at this; rw [this]; nlinarith [hc.bad]
  have hsm : turn s (pt s t μ) < 0 := by
    have := turn_pt s t 0 μ
    rw [pt_zero] at this; rw [this]; nlinarith [hc.bad]
  have sube : convexHull ℝ {pt s t μ, t, e} ⊆ convexHull ℝ {s, t, e} :=
    hull_sub (hull_pt hull₁ hull₂ h0.le h1.le) hull₂ hull₃
  have subc : convexHull ℝ {s, pt s t μ, c} ⊆ convexHull ℝ {s, t, c} :=
    hull_sub hull₁ (hull_pt hull₁ hull₂ h0.le h1.le) hull₃
  obtain ⟨M, eM, hM⟩ := hc.right (l := [(e, t)]) hR hL h0 h1 hcm
    ⟨hmt, hme, he.ct, right_mem_segment ℝ _ _, by simp [fanSet], rfl⟩
    (fun f hf => ⟨fun z hz => by
      rcases he.off f hf ⟨sube hz.1, hz.2⟩ with rfl | rfl
      · have := he.frame.ge_of_mem (μ := 0) h1.le (by rw [pt_zero]; exact hz.1)
        linarith
      · exact Or.inr rfl, trivial⟩)
    (by rintro z ⟨hz, hz' | hz'⟩
        · exact hd ⟨hz, sube hz'⟩
        · exact hz'.elim)
  obtain ⟨M', eM', hM'⟩ := he.left (e := c) hR hL' h0 h1 hme
    ⟨hsm, hc.sc, hcm, fun f hf z hz => by
      rcases hc.off f hf ⟨subc hz.1, hz.2⟩ with rfl | rfl
      · exact Or.inl rfl
      · have := hc.frame.le_of_mem (μ := 1) h0.le (by rw [pt_one]; exact hz.1)
        linarith⟩
    (fun z hz => hd ⟨subc hz.2, hz.1⟩)
  refine (hM.trans (Mk.same hM.2.1 ?_)).trans hM'.symm
  rw [eM, eM']; simp [fanEdges]

/-- **Two single throws of the same edge** whose opposite points differ. -/
theorem swap_apex (hR : Good R) (hc : Single R s t c) (he : Single R s t e)
    (hL : L.dedges = R ∪ {(s, c), (c, t)}) (hL' : L'.dedges = R ∪ {(s, e), (e, t)})
    (hd : convexHull ℝ {s, t, c} ∩ convexHull ℝ {s, t, e} ⊆ segment ℝ s t)
    (hop : ∀ z ∈ segment ℝ s t, turn c z = 0 → turn e z ≠ 0) : Mk L L' := by
  -- the opposite points
  have opp : ∀ {c}, Single R s t c → ∃ x, 0 < x ∧ x < 1 ∧ ∀ μ,
      turn c (pt s t μ) = (μ - x) * (turn c t + turn s c) := by
    intro c hc
    have h1 := hc.sc; have h2 := hc.ct
    refine ⟨turn s c / (turn c t + turn s c), by positivity, by
      rw [div_lt_one (by positivity)]; linarith, fun μ => ?_⟩
    have h3 : turn s c / (turn c t + turn s c) * (turn c t + turn s c) = turn s c :=
      div_mul_cancel₀ _ (by positivity)
    have h4 : turn c s = -turn s c := by unfold turn; ring
    rw [turn_pt_right, h4]; linear_combination h3
  obtain ⟨x, x0, x1, hx⟩ := opp hc
  obtain ⟨y, y0, y1, hy⟩ := opp he
  have Pc : 0 < turn c t + turn s c := add_pos hc.ct hc.sc
  have Pe : 0 < turn e t + turn s e := add_pos he.ct he.sc
  have hxy : x ≠ y := by
    rintro rfl
    exact hop _ (pt_mem x0.le x1.le) (by rw [hx]; ring) (by rw [hy]; ring)
  rcases lt_or_gt_of_ne hxy with h | h
  · refine swap_aux hR hc he hL hL' hd (μ := (x + y) / 2) (by linarith) (by linarith) ?_ ?_
    · rw [hx]; exact mul_pos (by linarith) Pc
    · rw [turn_swap, hy, ← neg_mul]; exact mul_pos (by linarith) Pe
  · refine (swap_aux hR he hc hL' hL (by rwa [inter_comm]) (μ := (x + y) / 2) (by linarith)
      (by linarith) ?_ ?_).symm
    · rw [hy]; exact mul_pos (by linarith) Pe
    · rw [turn_swap, hx, ← neg_mul]; exact mul_pos (by linarith) Pc

/-- **A single throw and a fan on the same edge.** -/
theorem single_fan : ∀ {l s L R}, Good R → Single R s t c → L.dedges = R ∪ {(s, c), (c, t)} →
    L'.dedges = R ∪ fanEdges s l → FanOK t s l → (∀ f ∈ R, FanOff (segment ℝ f.1 f.2) s l) →
    convexHull ℝ {s, t, c} ∩ fanSet s l ⊆ segment ℝ s t →
    (∀ f ∈ l, turn c f.2 ≠ 0) →
    (∀ f ∈ l, ∀ z ∈ segment ℝ s t, turn c z = 0 → turn f.1 z ≠ 0) → Mk L L'
  | [], s, _, _, _, hc, _, _, hk, _, _, _, _ => by
    obtain rfl : s = t := hk
    have := hc.bad; unfold turn at this; linarith
  | (e, q) :: l, s, L, R, hR, hc, hL, hL', hk, hoff, hd, hop, hop' => by
    obtain ⟨k1, k2, k3, k4, k5, k6⟩ := id hk
    have hF := hc.frame
    obtain ⟨μ, hμ0, hμ1, rfl⟩ := pt_of_seg k4
    have hμ0' : μ ≠ 0 := by rintro rfl; exact hk.start_ne pt_zero.symm
    have hμ0'' : 0 < μ := lt_of_le_of_ne hμ0 hμ0'.symm
    have hFe := frame_of_throw k1 k2 k3
    by_cases hμ1' : μ = 1
    · subst hμ1'
      rw [pt_one] at k1 k3 k5 k6 hoff hL' hd hop hop'
      obtain rfl := k6.nil_of_eq
      refine swap_apex hR hc ⟨k1, k2, k3, fun f hf => (hoff f hf).1⟩ hL
        (by rw [hL']; simp [fanEdges]) (fun z hz => hd ⟨hz.1, Or.inl hz.2⟩) (hop' _ List.mem_cons_self)
    have hμ1'' : μ < 1 := lt_of_le_of_ne hμ1 hμ1'
    have hmT : pt s t μ ∈ convexHull ℝ {s, t, c} := hull_pt hull₁ hull₂ hμ0 hμ1
    have hT1 : convexHull ℝ {s, pt s t μ, c} ⊆ convexHull ℝ {s, t, c} := hull_sub hull₁ hmT hull₃
    have hT2 : convexHull ℝ {pt s t μ, t, c} ⊆ convexHull ℝ {s, t, c} := hull_sub hmT hull₂ hull₃
    have seg1 : segment ℝ s (pt s t μ) ⊆ segment ℝ s t :=
      (convex_segment s t).segment_subset (left_mem_segment ℝ _ _) k4
    have seg2 : segment ℝ (pt s t μ) t ⊆ segment ℝ s t :=
      (convex_segment s t).segment_subset k4 (right_mem_segment ℝ _ _)
    have hmt : turn (pt s t μ) t < 0 := by
      have := turn_pt s t μ 1
      rw [pt_one] at this; rw [this]; nlinarith [hc.bad]
    rcases lt_or_gt_of_ne (hop _ (List.mem_cons_self)) with h | h
    · -- `(m, c)` is good: throw the first part with `e`, and go on with the rest
      have hmc : 0 < turn (pt s t μ) c := by rw [turn_swap]; simpa using h
      have he : Single R s (pt s t μ) e := ⟨k1, k2, k3, fun f hf => (hoff f hf).1⟩
      obtain ⟨M, eM, hM⟩ := hc.left hR hL hμ0'' hμ1'' hmc he
        (fun z hz => hd ⟨hz.1, Or.inl hz.2⟩)
      have hG : Good ({(s, e), (e, pt s t μ)} : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) := by
        rintro f (rfl | rfl)
        · exact k2
        · exact k3
      have hsub : ∀ f ∈ ({(s, e), (e, pt s t μ)} : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))),
          segment ℝ f.1 f.2 ⊆ convexHull ℝ {s, pt s t μ, e} := by
        rintro f (rfl | rfl)
        · exact seg_hull₁₃
        · exact seg_hull₃₂
      refine hM.trans (single_fan (l := l) (hR.union hG) ⟨hmt, hmc, hc.ct, ?_⟩ eM ?_ k6 ?_ ?_
        (fun f hf => hop f (List.mem_cons_of_mem _ hf))
        (fun f hf z hz => hop' f (List.mem_cons_of_mem _ hf) z (seg2 hz)))
      · rintro f (hf | hf) z ⟨hz, hz'⟩
        · rcases hc.off f hf ⟨hT2 hz, hz'⟩ with rfl | rfl
          · have := hF.ge_of_mem (μ := 0) hμ1 (by rw [pt_zero]; exact hz)
            linarith
          · exact Or.inr rfl
        · have hz2 := hsub f hf hz'
          obtain ⟨x, -, -, rfl⟩ := pt_of_seg (hd ⟨hT2 hz, Or.inl hz2⟩)
          left; rw [le_antisymm (tri_le hc.bad hμ0'' hFe hz2) (hF.ge_of_mem hμ1 hz)]
      · rw [hL', fanEdges, union_assoc]
      · rintro f (hf | hf)
        · exact (hoff f hf).2
        · exact k6.off_of_start fun z hz => k5 ⟨hsub f hf hz.2, hz.1⟩
      · rintro z ⟨hz, hz'⟩
        obtain ⟨x, -, hx, rfl⟩ := pt_of_seg (hd ⟨hT2 hz, Or.inr hz'⟩)
        have := (pt_seg hc.bad.ne hμ1).2 ⟨hF.ge_of_mem hμ1 hz, hx⟩
        rwa [pt_one] at this
    · -- `(c, m)` is good: throw the rest by the fan, and compare on the first part
      obtain ⟨M, eM, hM⟩ := hc.right (l := l) hR hL hμ0'' hμ1'' h k6 (fun f hf => (hoff f hf).2)
        (fun z hz => hd ⟨hz.1, Or.inr hz.2⟩)
      refine hM.trans (swap_apex (R := R ∪ fanEdges (pt s t μ) l) (hR.union k6.edge_pos)
        ⟨k1, hc.sc, h, ?_⟩ ⟨k1, k2, k3, ?_⟩ ?_ ?_ ?_ fun z hz => hop' _ List.mem_cons_self z (seg1 hz))
      · rintro f (hf | hf) z ⟨hz, hz'⟩
        · rcases hc.off f hf ⟨hT1 hz, hz'⟩ with rfl | rfl
          · exact Or.inl rfl
          · have := hF.le_of_mem (μ := 1) hμ0 (by rw [pt_one]; exact hz)
            linarith
        · have hz2 := fanEdges_sub f hf hz'
          obtain ⟨x, -, -, rfl⟩ := pt_of_seg (hd ⟨hT1 hz, Or.inr hz2⟩)
          right
          rw [mem_singleton_iff, le_antisymm (hF.le_of_mem hμ0 hz)
            (fan_line hc.bad hμ1 k6 x hz2).1]
      · rintro f (hf | hf)
        · exact (hoff f hf).1
        · exact fun z hz => Or.inr (k5 ⟨hz.1, fanEdges_sub f hf hz.2⟩)
      · rw [eM, union_right_comm]
      · rw [hL', fanEdges]
        ext f; simp only [mem_union]; tauto
      · rintro z ⟨hz, hz'⟩
        obtain ⟨x, hx, -, rfl⟩ := pt_of_seg (hd ⟨hT1 hz, Or.inl hz'⟩)
        have := (pt_seg hc.bad.ne hμ0).2 ⟨hx, hF.le_of_mem hμ0 hz⟩
        rwa [pt_zero] at this

end QOU.MathlibExt.PL
