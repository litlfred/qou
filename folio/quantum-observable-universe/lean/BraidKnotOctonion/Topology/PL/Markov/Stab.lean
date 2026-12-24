/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Throw
import BraidKnotOctonion.Topology.PL.Markov.Moves

set_option autoImplicit false

/-!
# Splitting off a badly turning part of a triangle

Let `(u, v)` be an edge of a closed braid. Replace it across a triangle by `(u, m), (m, v)`, where
one of the new edges turns negatively, and throw that edge by a fan. The result is a closed braid
that is Markov equivalent to the first one: every piece of the fan is one stabilisation
(`stab_right`, `stab_left`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b c m p q u v z : Fin 3 → ℝ} {κ μ : ℝ}
  {l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' L'' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- `L` and `L'` are Markov equivalent closed braids. -/
def Mk (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ (h : L.IsBraided) (h' : L'.IsBraided), ClosedBraidEquiv ⟨L, h⟩ ⟨L', h'⟩

lemma Mk.symm : Mk L L' → Mk L' L := fun ⟨h, h', e⟩ => ⟨h', h, Relation.EqvGen.symm _ _ e⟩

lemma Mk.trans : Mk L L' → Mk L' L'' → Mk L L'' := fun ⟨h, _, e⟩ ⟨_, h'', e'⟩ =>
  ⟨h, h'', Relation.EqvGen.trans _ _ _ e e'⟩

lemma Mk.refl (h : L.IsBraided) : Mk L L := ⟨h, h, Relation.EqvGen.refl _⟩

lemma Mk.good (h : L.IsBraided) (h' : L'.IsBraided) (e : GoodStep L L') : Mk L L' :=
  ⟨h, h', Relation.EqvGen.rel _ _ (Or.inl e)⟩

lemma Mk.stab (h : L.IsBraided) (h' : L'.IsBraided) (e : StabStep L L') : Mk L L' :=
  ⟨h, h', Relation.EqvGen.rel _ _ (Or.inr e)⟩

lemma Mk.same (h : L.IsBraided) (e : L.dedges = L'.dedges) : Mk L L' :=
  Mk.good h (by rw [isBraided_iff, ← e, ← isBraided_iff]; exact h) (GoodStep.same e)

/-- All edges of the set turn positively. -/
def Good (R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Prop := ∀ e ∈ R, 0 < turn e.1 e.2

lemma Good.union {R'} (h : Good R) (h' : Good R') : Good (R ∪ R') :=
  fun e he => he.elim (h e) (h' e)

lemma Good.insert (h : Good R) (h' : 0 < turn a b) : Good (insert (a, b) R) := by
  rintro e (rfl | he)
  · exact h'
  · exact h e he

lemma Good.braided (h : Good R) (e : L.dedges = R) : L.IsBraided := by
  rw [isBraided_iff, e]; exact h

/-- **A Δ-move, on the level of sets of edges.** -/
theorem exists_step (hL : L.dedges = insert (a, b) R) (hR : (a, b) ∉ R) (hF : Frame ℝ a b c)
    (hT : ∀ e ∈ R, convexHull ℝ {a, b, c} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ a b) :
    ∃ L', IsDelta L L' a b c ∧ L'.dedges = R ∪ {(a, c), (c, b)} := by
  obtain ⟨L', h⟩ := exists_isDelta_of_frame (L := L) (by rw [hL]; exact mem_insert _ _) hF
    (fun e he => by
      rw [hL] at he
      rcases he with rfl | he
      · exact inter_subset_right
      · exact hT e he)
  refine ⟨L', h, ?_⟩
  rw [h.eq, hL]
  congr 1
  ext e
  simp only [mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · tauto
  · intro he; exact ⟨Or.inr he, fun h => hR (h ▸ he)⟩

/-! ## Barycentric facts -/

lemma pt_eq (a b : Fin 3 → ℝ) (κ : ℝ) : pt a b κ = (1 - κ) • a + κ • b := by unfold pt; module

lemma hull_sub {s : Set (Fin 3 → ℝ)} (ha : a ∈ convexHull ℝ s) (hb : b ∈ convexHull ℝ s)
    (hc : c ∈ convexHull ℝ s) : convexHull ℝ {a, b, c} ⊆ convexHull ℝ s := by
  refine convexHull_min ?_ (convex_convexHull ℝ s)
  rintro z (rfl | rfl | rfl) <;> assumption

lemma hull₁ : a ∈ convexHull ℝ {a, b, c} := subset_convexHull ℝ _ (by simp)
lemma hull₂ : b ∈ convexHull ℝ {a, b, c} := subset_convexHull ℝ _ (by simp)
lemma hull₃ : c ∈ convexHull ℝ {a, b, c} := subset_convexHull ℝ _ (by simp)

lemma hull_pt (ha : a ∈ convexHull ℝ {u, v, m}) (hb : b ∈ convexHull ℝ {u, v, m}) (h0 : 0 ≤ κ)
    (h1 : κ ≤ 1) : pt a b κ ∈ convexHull ℝ {u, v, m} :=
  (convex_convexHull ℝ _).segment_subset ha hb (pt_mem h0 h1)

namespace Frame

/-- The points of `[a, b]` in the triangle `a, pt κ, c`. -/
lemma le_of_mem (h : Frame ℝ a b c) (h0 : 0 ≤ κ) (hz : pt a b μ ∈ convexHull ℝ {a, pt a b κ, c}) :
    μ ≤ κ := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, h5⟩ := mem_tri.1 hz
  rw [pt_eq, pt_eq] at h5
  have := h.bary_unique (α := α + β * (1 - κ)) (β := β * κ) (γ := γ) (α' := 1 - μ) (β' := μ)
    (γ' := 0) (by linear_combination h4) (by ring) (by rw [← sub_eq_zero] at h5 ⊢; rw [← h5]; module)
  nlinarith [this.2.1]

/-- The points of `[a, b]` in the triangle `pt κ, b, c`. -/
lemma ge_of_mem (h : Frame ℝ a b c) (h0 : κ ≤ 1) (hz : pt a b μ ∈ convexHull ℝ {pt a b κ, b, c}) :
    κ ≤ μ := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, h5⟩ := mem_tri.1 hz
  rw [pt_eq, pt_eq] at h5
  have := h.bary_unique (α := α * (1 - κ)) (β := α * κ + β) (γ := γ) (α' := 1 - μ) (β' := μ)
    (γ' := 0) (by linear_combination h4) (by ring) (by rw [← sub_eq_zero] at h5 ⊢; rw [← h5]; module)
  nlinarith [this.1]

lemma not_mem_line (h : Frame ℝ a b c) (κ : ℝ) : c ≠ pt a b κ := by
  intro e
  rw [pt_eq] at e
  have := h.bary_unique (α := 0) (β := 0) (γ := 1) (α' := 1 - κ) (β' := κ) (γ' := 0) (by ring)
    (by ring) (by rw [← sub_eq_zero] at e ⊢; rw [← e]; module)
  exact one_ne_zero this.2.2

lemma left (h : Frame ℝ a b c) (hκ : κ ≠ 0) : Frame ℝ a (pt a b κ) c := by
  intro x y e
  have := h (x * κ) y (by rw [← e]; unfold pt; module)
  exact ⟨(mul_eq_zero.1 this.1).resolve_right hκ, this.2⟩

lemma right (h : Frame ℝ a b c) (hκ : κ ≠ 1) : Frame ℝ (pt a b κ) b c := by
  intro x y e
  have := h (x * (1 - κ) - y * κ) y (by rw [← e]; unfold pt; module)
  have hy := this.2
  refine ⟨?_, hy⟩
  have h1 : x * (1 - κ) = 0 := by have := this.1; rw [hy] at this; linarith
  exact (mul_eq_zero.1 h1).resolve_right (fun h => hκ (by linarith))

end Frame

/-- A fan meets the line of its edge only in the edge. -/
lemma fan_line (hab : turn a b < 0) : ∀ {l κ}, κ ≤ 1 → FanOK b (pt a b κ) l →
    ∀ x, pt a b x ∈ fanSet (pt a b κ) l → κ ≤ x ∧ x ≤ 1
  | [], _, _, _, _, h => h.elim
  | (c, q) :: l, κ, h1, h, x, hx => by
    obtain ⟨κ', h2, h3, rfl⟩ := exists_pt h.2.2.2.1 h1
    have hlt : κ < κ' := lt_of_le_of_ne h2 fun e => h.start_ne (by rw [e])
    rcases hx with hx | hx
    · have hF := frame_of_throw h.1 h.2.1 h.2.2.1
      have e : pt a b x = pt a b κ + ((x - κ) / (κ' - κ)) • (pt a b κ' - pt a b κ) := by
        have : (x - κ) / (κ' - κ) * (κ' - κ) = x - κ := div_mul_cancel₀ _ (by linarith)
        generalize (x - κ) / (κ' - κ) = y at this
        unfold pt; ext i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
        linear_combination -(b i - a i) * this
      rw [e] at hx
      have h4 := hF.line hx
      rw [div_le_one (by linarith)] at h4
      have h5 : 0 ≤ (x - κ) / (κ' - κ) * (κ' - κ) := mul_nonneg h4.1 (by linarith)
      rw [div_mul_cancel₀ _ (by linarith)] at h5
      constructor <;> linarith [h4.2]
    · have := fan_line hab h3 h.2.2.2.2.2 x hx
      exact ⟨by linarith [this.1], this.2⟩

/-- The first triangle of a fan meets the line of the edge at most up to its base. -/
lemma tri_le {x : ℝ} (_ : turn a b < 0) (hμ : 0 < μ) (hF : Frame ℝ a (pt a b μ) c)
    (hx : pt a b x ∈ convexHull ℝ {a, pt a b μ, c}) : x ≤ μ := by
  have e : pt a b x = a + (x / μ) • (pt a b μ - a) := by
    have : x / μ * μ = x := div_mul_cancel₀ _ hμ.ne'
    generalize x / μ = y at this
    unfold pt; ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    linear_combination -(b i - a i) * this
  rw [e] at hx
  exact (div_le_one hμ).1 (hF.line hx).2

/-- **The second new edge turns negatively and is thrown by a fan.** -/
theorem stab_right : ∀ {l m}, L.dedges = insert (u, v) R → (u, v) ∉ R → Good R →
    0 < turn u v → 0 < turn u m → turn m v < 0 → Frame ℝ m v u →
    (∀ e ∈ R, convexHull ℝ {m, v, u} ∩ segment ℝ e.1 e.2 ⊆ {u, v}) → FanOK v m l →
    (∀ e ∈ R, FanOff (segment ℝ e.1 e.2) m l) →
    fanSet m l ∩ convexHull ℝ {m, v, u} ⊆ segment ℝ m v →
    ∃ M', M'.dedges = insert (u, m) R ∪ fanEdges m l ∧ Mk L M'
  | [], m, _, _, _, _, _, h, _, _, hk, _, _ => by
    obtain rfl : m = v := hk
    unfold turn at h; linarith
  | (c, q) :: l, m, hL, hR, hG, huv, hum, hmv, hF, hT, hk, hoff, hd => by
    obtain ⟨k1, k2, k3, k4, k5, k6⟩ := id hk
    have hLb : L.IsBraided := (hG.insert huv).braided hL
    have hFh := frame_of_throw k1 k2 k3
    obtain ⟨μ, hμ0, hμ1, rfl⟩ : ∃ μ, 0 ≤ μ ∧ μ ≤ 1 ∧ q = pt m v μ := eq_line k4
    have hμ0' : μ ≠ 0 := by rintro rfl; exact hk.start_ne pt_zero.symm
    -- the common step: from a link that contains `(u, q)` to one with `(u, m), (m, c), (c, q)`
    have step : ∀ {L₁ : PolygonalLink ℝ (Fin 3 → ℝ)} {R₁ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))},
        L₁.dedges = insert (u, pt m v μ) R₁ → (u, pt m v μ) ∉ R₁ → Good R₁ →
        0 < turn u (pt m v μ) →
        (∀ e ∈ R₁, convexHull ℝ {u, pt m v μ, m} ∩ segment ℝ e.1 e.2 ⊆ {u, pt m v μ}) →
        (∀ e ∈ R₁, convexHull ℝ {m, pt m v μ, c} ∩ segment ℝ e.1 e.2 ⊆ {m, pt m v μ}) →
        ∃ M' : PolygonalLink ℝ (Fin 3 → ℝ),
          M'.dedges = insert (u, m) R₁ ∪ {(m, c), (c, pt m v μ)} ∧ Mk L₁ M' := by
      intro L₁ R₁ h1 h2 h3 h4 h5 h6
      have hF1 : Frame ℝ u (pt m v μ) m := ((hF.left hμ0').rot).swap.rot.rot
      obtain ⟨N, hN, eN⟩ := exists_step h1 h2 hF1 (fun e he => (h5 e he).trans (by
        rintro z (rfl | rfl)
        · exact left_mem_segment ℝ _ _
        · exact right_mem_segment ℝ _ _))
      have eN' : N.dedges = insert (m, pt m v μ) (insert (u, m) R₁) := by
        rw [eN]; ext e; simp only [mem_union, mem_insert_iff, mem_singleton_iff]; tauto
      have hG1 : Good (insert (u, m) R₁) := h3.insert hum
      obtain ⟨M', hM', eM⟩ := exists_step eN' (fun h => by
        have := hG1 _ h; simp only at this; linarith) hFh (fun e he => by
        rcases he with rfl | he
        · rintro z ⟨hz, hz'⟩
          have hzT : z ∈ convexHull ℝ {m, v, u} :=
            (convex_convexHull ℝ _).segment_subset hull₃ hull₁ hz'
          obtain ⟨x, -, -, rfl⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt m v x :=
            eq_line (hd ⟨Or.inl hz, hzT⟩)
          -- a point of `[u, m]` on the line is `m`
          have : x = 0 := by
            obtain ⟨α, β, a1, a2, a3, a4⟩ := hz'
            rw [pt_eq] at a4
            have := hF.bary_unique (α := β) (β := 0) (γ := α) (α' := 1 - x) (β' := x) (γ' := 0)
              (by linarith) (by ring) (by rw [← sub_eq_zero] at a4 ⊢; rw [← a4]; module)
            exact this.2.1.symm
          rw [this, pt_zero]; exact left_mem_segment ℝ _ _
        · refine (h6 e he).trans ?_
          rintro z (rfl | rfl)
          · exact left_mem_segment ℝ _ _
          · exact right_mem_segment ℝ _ _)
      refine ⟨M', eM, Mk.stab ((h3.insert h4).braided h1) ?_
        (StabStep.right N u (pt m v μ) m c hN hM' h4 hum k1 k2 k3)⟩
      refine Good.braided (hG1.union ?_) eM
      rintro e (rfl | rfl)
      · exact k2
      · exact k3
    by_cases hμ1' : μ = 1
    · -- one piece
      subst hμ1'
      rw [pt_one] at step hoff k6 hk hd
      obtain rfl := k6.nil_of_eq
      obtain ⟨M', e, h⟩ := step hL hR hG huv (fun e he => by
        have := hT e he
        rwa [show ({m, v, u} : Set (Fin 3 → ℝ)) = {u, v, m} by
          ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at this)
        (fun e he => (hoff e he).1)
      exact ⟨M', by rw [e]; simp [fanEdges], h⟩
    · have hμ1'' : μ < 1 := lt_of_le_of_ne hμ1 hμ1'
      have hμ0'' : 0 < μ := lt_of_le_of_ne hμ0 hμ0'.symm
      have huq : 0 < turn u (pt m v μ) := by
        have : turn u (pt m v μ) = (1 - μ) * turn u m + μ * turn u v := by
          simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
        rw [this]; exact add_pos (mul_pos (by linarith) hum) (mul_pos hμ0'' huv)
      have hqv : turn (pt m v μ) v < 0 := by
        have := turn_pt m v μ 1
        rw [pt_one] at this; rw [this]; nlinarith
      have hqT : pt m v μ ∈ convexHull ℝ {m, v, u} := hull_pt hull₁ hull₂ hμ0 hμ1
      have hT1 : convexHull ℝ {pt m v μ, v, u} ⊆ convexHull ℝ {m, v, u} :=
        hull_sub hqT hull₂ hull₃
      have hT2 : convexHull ℝ {u, pt m v μ, m} ⊆ convexHull ℝ {m, pt m v μ, u} := by
        rw [show ({m, pt m v μ, u} : Set (Fin 3 → ℝ)) = {u, pt m v μ, m} by
          ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto]
      have hT3 : convexHull ℝ {m, pt m v μ, u} ⊆ convexHull ℝ {m, v, u} :=
        hull_sub hull₁ hqT hull₃
      obtain ⟨L₁, e₁, h₁⟩ := stab_right (l := l) (m := pt m v μ) hL hR hG huv huq hqv
        (hF.right hμ1') (fun e he => (inter_subset_inter_left _ hT1).trans (hT e he)) k6
        (fun e he => (hoff e he).2) (by
          rintro z ⟨hz, hz'⟩
          obtain ⟨x, -, hx1, rfl⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt m v x :=
            eq_line (hd ⟨Or.inr hz, hT1 hz'⟩)
          have := (pt_seg hmv.ne hμ1).2 ⟨hF.ge_of_mem hμ1 hz', hx1⟩
          rwa [pt_one] at this)
      have e₁' : L₁.dedges = insert (u, pt m v μ) (R ∪ fanEdges (pt m v μ) l) := by
        rw [e₁, insert_union]
      obtain ⟨M', e, h⟩ := step e₁' (by
          rintro (h | h)
          · have h1 : (u, pt m v μ) ∈ L.dedges := by rw [hL]; exact Or.inr h
            have h2 : (u, v) ∈ L.dedges := by rw [hL]; exact mem_insert _ _
            have := dedges_fst_unique h1 h2
            exact hμ1' (pt_inj hmv.ne (this.trans pt_one.symm))
          · obtain ⟨x, -, -, hx⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ u = pt m v x :=
              eq_line (hd ⟨Or.inr (fanEdges_sub _ h (left_mem_segment ℝ _ _)), hull₃⟩)
            exact hF.not_mem_line x hx)
        (hG.union k6.edge_pos) huq (by
          rintro e (he | he) z ⟨hz, hz'⟩
          · rcases hT e he ⟨hT3 (hT2 hz), hz'⟩ with rfl | rfl
            · exact Or.inl rfl
            · have := hF.le_of_mem (μ := 1) hμ0 (by rw [pt_one]; exact hT2 hz)
              linarith
          · have hzf := fanEdges_sub e he hz'
            obtain ⟨x, -, -, rfl⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt m v x :=
              eq_line (hd ⟨Or.inr hzf, hT3 (hT2 hz)⟩)
            have a1 := hF.le_of_mem hμ0 (hT2 hz)
            have a2 := (fan_line hmv hμ1 k6 x hzf).1
            right; rw [mem_singleton_iff, le_antisymm a1 a2])
        (by
          rintro e (he | he)
          · exact (hoff e he).1
          · exact fun z hz => Or.inr (k5 ⟨hz.1, fanEdges_sub e he hz.2⟩))
      refine ⟨M', ?_, h₁.trans h⟩
      rw [e, fanEdges]
      ext e
      simp only [mem_union, mem_insert_iff, mem_singleton_iff]
      tauto

/-- **The first new edge turns negatively and is thrown by a fan.** -/
theorem stab_left : ∀ {l u} {L : PolygonalLink ℝ (Fin 3 → ℝ)} {R}, L.dedges = insert (u, v) R →
    (u, v) ∉ R → Good R → 0 < turn u v → turn u m < 0 → 0 < turn m v → Frame ℝ u m v →
    (∀ e ∈ R, convexHull ℝ {u, m, v} ∩ segment ℝ e.1 e.2 ⊆ {u, v}) → FanOK m u l →
    (∀ e ∈ R, FanOff (segment ℝ e.1 e.2) u l) →
    fanSet u l ∩ convexHull ℝ {u, m, v} ⊆ segment ℝ u m →
    ∃ M', M'.dedges = insert (m, v) R ∪ fanEdges u l ∧ Mk L M'
  | [], u, _, _, _, _, _, _, h, _, _, _, hk, _, _ => by
    obtain rfl : u = m := hk
    unfold turn at h; linarith
  | (c, q) :: l, u, L, R, hL, hR, hG, huv, hum, hmv, hF, hT, hk, hoff, hd => by
    obtain ⟨k1, k2, k3, k4, k5, k6⟩ := id hk
    have hLb : L.IsBraided := (hG.insert huv).braided hL
    have hFh := frame_of_throw k1 k2 k3
    obtain ⟨μ, hμ0, hμ1, rfl⟩ : ∃ μ, 0 ≤ μ ∧ μ ≤ 1 ∧ q = pt u m μ := eq_line k4
    have hμ0' : μ ≠ 0 := by rintro rfl; exact hk.start_ne pt_zero.symm
    have hμ0'' : 0 < μ := lt_of_le_of_ne hμ0 hμ0'.symm
    have hqT : pt u m μ ∈ convexHull ℝ {u, m, v} := hull_pt hull₁ hull₂ hμ0 hμ1
    have hqv : 0 < turn (pt u m μ) v := by
      have : turn (pt u m μ) v = (1 - μ) * turn u v + μ * turn m v := by
        simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
      rw [this]; exact add_pos_of_nonneg_of_pos (mul_nonneg (by linarith) huv.le)
        (mul_pos hμ0'' hmv)
    have hT1 : convexHull ℝ {u, v, pt u m μ} ⊆ convexHull ℝ {u, m, v} := hull_sub hull₁ hull₃ hqT
    have hT2 : convexHull ℝ {pt u m μ, m, v} ⊆ convexHull ℝ {u, m, v} := hull_sub hqT hull₂ hull₃
    -- a point of `[q, v]` on the line is `q`
    have hline : ∀ x, pt u m x ∈ segment ℝ (pt u m μ) v → x = μ := by
      rintro x ⟨α, β, a1, a2, a3, a4⟩
      rw [pt_eq, pt_eq] at a4
      have := hF.bary_unique (α := α * (1 - μ)) (β := α * μ) (γ := β) (α' := 1 - x) (β' := x)
        (γ' := 0) (by linear_combination a3) (by ring) (by rw [← sub_eq_zero] at a4 ⊢; rw [← a4]; module)
      have h1 : α = 1 := by linarith [this.2.2]
      rw [h1] at this; linarith [this.2.1]
    obtain ⟨N, hN, eN⟩ := exists_step hL hR ((hF.left hμ0').swap) (fun e he =>
      ((inter_subset_inter_left _ hT1).trans (hT e he)).trans (by
        rintro z (rfl | rfl)
        · exact left_mem_segment ℝ _ _
        · exact right_mem_segment ℝ _ _))
    have eN' : N.dedges = insert (u, pt u m μ) (insert (pt u m μ, v) R) := by
      rw [eN]; ext e; simp only [mem_union, mem_insert_iff, mem_singleton_iff]; tauto
    have hG1 : Good (insert (pt u m μ, v) R) := hG.insert hqv
    obtain ⟨L₁, hL₁, e₁⟩ := exists_step eN' (fun h => by
      have := hG1 _ h; simp only at this; linarith) hFh (fun e he => by
      rcases he with rfl | he
      · rintro z ⟨hz, hz'⟩
        have hzT : z ∈ convexHull ℝ {u, m, v} :=
          (convex_convexHull ℝ _).segment_subset hqT hull₃ hz'
        obtain ⟨x, -, -, rfl⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt u m x :=
          eq_line (hd ⟨Or.inl hz, hzT⟩)
        rw [hline x hz']; exact right_mem_segment ℝ _ _
      · refine (hoff e he).1.trans ?_
        rintro z (rfl | rfl)
        · exact left_mem_segment ℝ _ _
        · exact right_mem_segment ℝ _ _)
    have hG2 : Good ({(u, c), (c, pt u m μ)} : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) := by
      rintro e (rfl | rfl)
      · exact k2
      · exact k3
    have hs : Mk L L₁ := Mk.stab hLb ((hG1.union hG2).braided e₁)
      (StabStep.left N u v (pt u m μ) c hN hL₁ huv k1 hqv k2 k3)
    by_cases hμ1' : μ = 1
    · subst hμ1'
      rw [pt_one] at e₁ k6
      obtain rfl := k6.nil_of_eq
      exact ⟨L₁, by rw [e₁]; simp [fanEdges, pt_one], hs⟩
    · have hμ1'' : μ < 1 := lt_of_le_of_ne hμ1 hμ1'
      have hqm : turn (pt u m μ) m < 0 := by
        have := turn_pt u m μ 1
        rw [pt_one] at this; rw [this]; nlinarith
      have hsub : ∀ e ∈ ({(u, c), (c, pt u m μ)} : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))),
          segment ℝ e.1 e.2 ⊆ convexHull ℝ {u, pt u m μ, c} := by
        rintro e (rfl | rfl)
        · exact (convex_convexHull ℝ _).segment_subset hull₁ hull₃
        · exact (convex_convexHull ℝ _).segment_subset hull₃ hull₂
      have e₁' : L₁.dedges = insert (pt u m μ, v) (R ∪ {(u, c), (c, pt u m μ)}) := by
        rw [e₁, insert_union]
      obtain ⟨M', e, h⟩ := stab_left (l := l) (u := pt u m μ) e₁' (by
          rintro (h | h | h)
          · have h1 : (pt u m μ, v) ∈ L.dedges := by rw [hL]; exact Or.inr h
            have h2 : (u, v) ∈ L.dedges := by rw [hL]; exact mem_insert _ _
            exact hk.start_ne (dedges_snd_unique h2 h1)
          · exact hk.start_ne (congrArg Prod.fst h).symm
          · exact hF.not_mem_line μ (congrArg Prod.snd h))
        (hG.union hG2) hqv hqm hmv (hF.right hμ1') (by
          rintro e (he | he) z ⟨hz, hz'⟩
          · rcases hT e he ⟨hT2 hz, hz'⟩ with rfl | rfl
            · have := hF.ge_of_mem (μ := 0) hμ1 (by rw [pt_zero]; exact hz)
              linarith
            · exact Or.inr rfl
          · have hzh := hsub e he hz'
            obtain ⟨x, -, -, rfl⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt u m x :=
              eq_line (hd ⟨Or.inl hzh, hT2 hz⟩)
            left; rw [le_antisymm (tri_le hum hμ0'' hFh hzh) (hF.ge_of_mem hμ1 hz)]) k6
        (by
          rintro e (he | he)
          · exact (hoff e he).2
          · exact k6.off_of_start fun z hz => k5 ⟨hsub e he hz.2, hz.1⟩)
        (by
          rintro z ⟨hz, hz'⟩
          obtain ⟨x, -, hx1, rfl⟩ : ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ z = pt u m x :=
            eq_line (hd ⟨Or.inr hz, hT2 hz'⟩)
          have := (pt_seg hum.ne hμ1).2 ⟨hF.ge_of_mem hμ1 hz', hx1⟩
          rwa [pt_one] at this)
      refine ⟨M', ?_, hs.trans h⟩
      rw [e, fanEdges]
      ext e
      simp only [mem_union, mem_insert_iff, mem_singleton_iff]
      tauto

end QOU.MathlibExt.PL
