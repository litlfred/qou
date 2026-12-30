/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Apex
import BraidKnotOctonion.Topology.PL.Markov.Cut

set_option autoImplicit false

/-!
# Fans of throws

An edge `(p, b)` that turns negatively about the axis is cut into finitely many pieces
`(p, q₁), (q₁, q₂), …, (qₖ, b)`, and each piece `(q, q')` is thrown across the axis: it is
replaced by `(q, c), (c, q')`, both turning positively. The list of the pairs `(c, q')` is a
**fan**. Its triangles `{q, q', c}` meet only in the common points of consecutive pieces.

## What is a THEOREM here

* `frame_of_throw` : the triangle of a throw is not flat.
* `FanOK.exists_link` : if the triangles of a fan on the edge `(p, b)` of a link meet the other
  edges only in the ends of their bases, the fan can be carried out: the result is a link, and
  it is Δ-equivalent to the link one started from.
* `FanOK.append` : two fans on consecutive parts of an edge make one fan.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- The edges of a fan that starts in `p`. -/
def fanEdges : (Fin 3 → ℝ) → List ((Fin 3 → ℝ) × (Fin 3 → ℝ)) → Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))
  | _, [] => ∅
  | p, (c, q) :: l => {(p, c), (c, q)} ∪ fanEdges q l

/-- The union of the triangles of a fan that starts in `p`. -/
def fanSet : (Fin 3 → ℝ) → List ((Fin 3 → ℝ) × (Fin 3 → ℝ)) → Set (Fin 3 → ℝ)
  | _, [] => ∅
  | p, (c, q) :: l => convexHull ℝ {p, q, c} ∪ fanSet q l

/-- The list is a fan on the edge from `p` to `b`. -/
def FanOK (b : Fin 3 → ℝ) : (Fin 3 → ℝ) → List ((Fin 3 → ℝ) × (Fin 3 → ℝ)) → Prop
  | p, [] => p = b
  | p, (c, q) :: l => turn p q < 0 ∧ 0 < turn p c ∧ 0 < turn c q ∧ q ∈ segment ℝ p b ∧
      convexHull ℝ {p, q, c} ∩ fanSet q l ⊆ {q} ∧ FanOK b q l

/-- Every triangle of the fan meets `S` only in the ends of its base. -/
def FanOff (S : Set (Fin 3 → ℝ)) : (Fin 3 → ℝ) → List ((Fin 3 → ℝ) × (Fin 3 → ℝ)) → Prop
  | _, [] => True
  | p, (c, q) :: l => convexHull ℝ {p, q, c} ∩ S ⊆ {p, q} ∧ FanOff S q l

variable {a b c p q s t z : Fin 3 → ℝ} {l l' : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {S S' : Set (Fin 3 → ℝ)} {L : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma turn_line (p b : Fin 3 → ℝ) (κ κ' : ℝ) :
    turn (p + κ • (b - p)) (p + κ' • (b - p)) = (κ' - κ) * turn p b := by
  simp only [turn, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring

/-- **The triangle of a throw is not flat.** -/
theorem frame_of_throw (h : turn p q < 0) (h1 : 0 < turn p c) (h2 : 0 < turn c q) :
    Frame ℝ p q c := by
  intro u v e
  have hv : v = 0 := by
    by_contra hv
    have hc : c = p + (-u / v) • (q - p) := by
      have : v • (c - p) = -(u • (q - p)) := by rw [eq_neg_iff_add_eq_zero, add_comm]; exact e
      have h3 : c - p = (-u / v) • (q - p) := by
        rw [div_eq_inv_mul, mul_smul, neg_smul, ← this, smul_smul, inv_mul_cancel₀ hv, one_smul]
      rw [← h3]; module
    have e1 := turn_line p q 0 (-u / v)
    have e2 := turn_line p q (-u / v) 1
    rw [← hc] at e1 e2
    rw [show p + (0 : ℝ) • (q - p) = p by module] at e1
    rw [show p + (1 : ℝ) • (q - p) = q by module] at e2
    rw [e1] at h1; rw [e2] at h2
    nlinarith
  refine ⟨?_, hv⟩
  rw [hv, zero_smul, add_zero] at e
  rcases eq_zero_or_eq_zero_of_smul_eq_zero e with h' | h'
  · exact h'
  · rw [sub_eq_zero.1 h'] at h; unfold turn at h; linarith

/-- **The triangle of a throw meets the line of its base only in its base.** -/
lemma Frame.line (h : Frame ℝ p q c) {κ : ℝ} (hz : p + κ • (q - p) ∈ convexHull ℝ {p, q, c}) :
    0 ≤ κ ∧ κ ≤ 1 := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, h5⟩ := mem_tri.1 hz
  have := h.bary_unique (α := α) (β := β) (γ := γ) (α' := 1 - κ) (β' := κ) (γ' := 0) h4 (by ring)
    (by rw [h5]; module)
  constructor <;> linarith [this.1, this.2.1]

lemma FanOff.mono (hS : S' ⊆ S) : ∀ {p l}, FanOff S p l → FanOff S' p l
  | _, [], _ => trivial
  | _, (_, _) :: _, h => ⟨(inter_subset_inter_right _ hS).trans h.1, h.2.mono hS⟩

lemma FanOK.start_ne (h : FanOK b p ((c, q) :: l)) : p ≠ q := by
  rintro rfl; have := h.1; unfold turn at this; linarith

lemma FanOK.nil_of_eq (h : FanOK b b l) : l = [] := by
  cases l with
  | nil => rfl
  | cons x l =>
    obtain ⟨c, q⟩ := x
    have h1 := h.2.2.2.1
    rw [segment_same] at h1
    exact absurd (mem_singleton_iff.1 h1).symm h.start_ne

/-- A set that meets the fan at most in its first point is avoided by it. -/
lemma FanOK.off_of_start : ∀ {p l}, FanOK b p l → fanSet p l ∩ S ⊆ {p} → FanOff S p l
  | _, [], _, _ => trivial
  | p, (c, q) :: l, h, hS => by
    refine ⟨fun z hz => Or.inl (hS ⟨Or.inl hz.1, hz.2⟩), h.2.2.2.2.2.off_of_start ?_⟩
    rintro z ⟨hz, hz'⟩
    have h1 : z = p := hS ⟨Or.inr hz, hz'⟩
    subst h1
    exact absurd (h.2.2.2.2.1 ⟨subset_convexHull ℝ _ (by simp), hz⟩) h.start_ne

/-- **A fan can be carried out.** -/
theorem FanOK.exists_link : ∀ {l p} {L : PolygonalLink ℝ (Fin 3 → ℝ)}, (p, b) ∈ L.dedges →
    FanOK b p l → (∀ e ∈ L.dedges, e ≠ (p, b) → FanOff (segment ℝ e.1 e.2) p l) →
    ∃ L', DeltaEquiv L L' ∧ L'.dedges = (L.dedges \ {(p, b)}) ∪ fanEdges p l
  | [], p, L, hp, h, _ => absurd h (dedges_ne hp)
  | (c, q) :: l, p, L, hp, h, hD => by
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := id h
    have hF := frame_of_throw h1 h2 h3
    by_cases hqb : q = b
    · subst hqb
      obtain rfl := h6.nil_of_eq
      obtain ⟨L', h'⟩ := exists_isDelta_of_frame hp hF (fun e he => by
        by_cases hne : e = (p, q)
        · rw [hne]; exact inter_subset_right
        · refine ((hD e he hne).1).trans ?_
          rintro z (rfl | rfl)
          · exact left_mem_segment ℝ _ _
          · exact right_mem_segment ℝ _ _)
      exact ⟨L', h'.deltaEquiv, by rw [h'.eq]; simp [fanEdges]⟩
    · obtain ⟨μ, hμ0, hμ1, hq⟩ := eq_line h4
      have hμ0' : μ ≠ 0 := by
        rintro rfl; exact h.start_ne (by rw [hq]; module)
      have hμ1' : μ ≠ 1 := by
        rintro rfl; exact hqb (by rw [hq]; module)
      have hμ0'' := lt_of_le_of_ne hμ0 hμ0'.symm
      have hμ1'' := lt_of_le_of_ne hμ1 hμ1'
      have hqo : q ∈ openSegment ℝ p b :=
        ⟨1 - μ, μ, by linarith, hμ0'', by ring, by rw [hq]; module⟩
      obtain ⟨M, hM⟩ := exists_isDelta_flat hp hqo
      obtain ⟨N, hN⟩ := exists_isDelta_of_frame hM.ac hF (fun e he => by
        rcases hM.cases he with ⟨he1, he2⟩ | rfl | rfl
        · refine ((hD e he1 he2).1).trans ?_
          rintro z (rfl | rfl)
          · exact left_mem_segment ℝ _ _
          · exact right_mem_segment ℝ _ _
        · exact inter_subset_right
        · rintro z ⟨hz, hz'⟩
          obtain ⟨κ, hκ0, hκ1, rfl⟩ := eq_line hz'
          have e1 : q + κ • (b - q) = p + (1 + κ * (1 - μ) / μ) • (q - p) := by
            have : b - q = ((1 - μ) / μ) • (q - p) := by
              have h7 : q - p = μ • (b - p) := by rw [hq]; module
              rw [h7, smul_smul, div_mul_cancel₀ _ hμ0', hq]; module
            rw [this]; module
          rw [e1] at hz
          have h7 := (hF.line hz).2
          have h8 : κ * (1 - μ) / μ = 0 := le_antisymm (by linarith)
            (div_nonneg (mul_nonneg hκ0 (by linarith)) hμ0)
          rw [e1, h8, add_zero, one_smul]
          have : p + (q - p) = q := by module
          rw [this]; exact right_mem_segment ℝ _ _)
      have hqN : (q, b) ∈ N.dedges := by
        rw [hN.eq]; exact Or.inl ⟨hM.cb, fun e => h.start_ne (congrArg Prod.fst e).symm⟩
      have hpc : ∀ z ∈ segment ℝ p c ∪ segment ℝ c q, z ∈ convexHull ℝ {p, q, c} := by
        rintro z (hz | hz)
        · exact (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
            (subset_convexHull ℝ _ (by simp)) hz
        · exact (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
            (subset_convexHull ℝ _ (by simp)) hz
      obtain ⟨L', hL', e'⟩ := h6.exists_link hqN (fun e he hne => by
        rcases hN.cases he with ⟨he1, he2⟩ | rfl | rfl
        · rcases hM.cases he1 with ⟨he3, he4⟩ | rfl | rfl
          · exact (hD e he3 he4).2
          · exact absurd rfl he2
          · exact absurd rfl hne
        · exact h6.off_of_start fun z hz => h5 ⟨hpc z (Or.inl hz.2), hz.1⟩
        · exact h6.off_of_start fun z hz => h5 ⟨hpc z (Or.inr hz.2), hz.1⟩)
      refine ⟨L', Relation.EqvGen.trans _ _ _ hM.deltaEquiv
        (Relation.EqvGen.trans _ _ _ hN.deltaEquiv hL'), ?_⟩
      have hpq := h.start_ne
      have hcq : c ≠ q := hN.cb_ne
      have n1 : ((p, q) : (Fin 3 → ℝ) × (Fin 3 → ℝ)) ∉ L.dedges := fun h' =>
        hqb (dedges_fst_unique h' hp)
      have n2 : ((q, b) : (Fin 3 → ℝ) × (Fin 3 → ℝ)) ∉ L.dedges := fun h' =>
        hpq (dedges_snd_unique hp h')
      rw [e', hN.eq, hM.eq, fanEdges, ← union_assoc]
      congr 1
      ext ⟨u, v⟩
      simp only [mem_diff, mem_union, mem_insert_iff, mem_singleton_iff, Prod.mk.injEq]
      constructor
      · tauto
      · rintro (⟨h7, h8⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
        · refine ⟨Or.inl ⟨Or.inl ⟨h7, h8⟩, ?_⟩, ?_⟩
          · rintro ⟨rfl, rfl⟩; exact n1 h7
          · rintro ⟨rfl, rfl⟩; exact n2 h7
        · exact ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), fun h7 => hpq h7.1⟩
        · exact ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), fun h7 => hcq h7.1⟩

/-! ## Joining fans -/

lemma fanSet_append : ∀ {p l l'}, FanOK q p l → fanSet p (l ++ l') = fanSet p l ∪ fanSet q l'
  | _, [], _, h => by obtain rfl : _ = q := h; simp [fanSet]
  | p, (c, r) :: l, l', h => by
    rw [List.cons_append, fanSet, fanSet, fanSet_append h.2.2.2.2.2, union_assoc]

lemma fanEdges_append : ∀ {p l l'}, FanOK q p l →
    fanEdges p (l ++ l') = fanEdges p l ∪ fanEdges q l'
  | _, [], _, h => by obtain rfl : _ = q := h; simp [fanEdges]
  | p, (c, r) :: l, l', h => by
    rw [List.cons_append, fanEdges, fanEdges, fanEdges_append h.2.2.2.2.2, union_assoc]

lemma FanOff.append : ∀ {p l l'}, FanOK q p l → FanOff S p l → FanOff S q l' →
    FanOff S p (l ++ l')
  | _, [], _, h, _, h' => by obtain rfl : _ = q := h; exact h'
  | _, (_, _) :: _, _, h, h1, h' => ⟨h1.1, h1.2.append h.2.2.2.2.2 h'⟩

/-- The end of a fan with at least one piece is a point of it. -/
lemma FanOK.end_mem : ∀ {p l}, FanOK q p l → l ≠ [] → q ∈ fanSet p l
  | _, [], _, h => absurd rfl h
  | p, (c, r) :: l, h, _ => by
    cases l with
    | nil =>
      obtain rfl : r = q := h.2.2.2.2.2
      exact Or.inl (subset_convexHull ℝ _ (by simp))
    | cons x l => exact Or.inr (h.2.2.2.2.2.end_mem (by simp))

/-- Of two points `r, q` of `[p, b]` with `r` before `q`, the second lies in `[r, b]`. -/
lemma mem_segment_right {r : Fin 3 → ℝ} (hq : q ∈ segment ℝ p b) (hr : r ∈ segment ℝ p q) :
    q ∈ segment ℝ r b := by
  obtain ⟨μ, m0, m1, e⟩ := eq_line hr
  obtain ⟨ν, n0, n1, e'⟩ := eq_line hq
  by_cases h : 1 - μ * ν = 0
  · have : ν = 1 := by nlinarith
    rw [e', this, show p + (1 : ℝ) • (b - p) = b by module]; exact right_mem_segment ℝ _ _
  · have h0 : 0 < 1 - μ * ν := lt_of_le_of_ne (by nlinarith) (Ne.symm h)
    refine ⟨1 - ν * (1 - μ) / (1 - μ * ν), ν * (1 - μ) / (1 - μ * ν), ?_, ?_, by ring, ?_⟩
    · rw [sub_nonneg, div_le_one h0]; nlinarith
    · exact div_nonneg (mul_nonneg n0 (by linarith)) h0.le
    · have h1 : ν * (1 - μ) / (1 - μ * ν) * (1 - μ * ν) = ν * (1 - μ) := div_mul_cancel₀ _ h
      generalize ν * (1 - μ) / (1 - μ * ν) = κ at h1
      rw [e, e']
      ext i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
      linear_combination (b i - p i) * h1

/-- **Two fans on consecutive parts of an edge make one fan.** -/
theorem FanOK.append : ∀ {p l l'}, FanOK q p l → FanOK b q l' → q ∈ segment ℝ p b →
    fanSet p l ∩ fanSet q l' ⊆ {q} → FanOK b p (l ++ l')
  | _, [], _, h, h', _, _ => by obtain rfl : _ = q := h; exact h'
  | p, (c, r) :: l, l', h, h', hq, hd => by
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := id h
    have hrb : r ∈ segment ℝ p b :=
      (convex_segment p b).segment_subset (left_mem_segment ℝ _ _) hq h4
    have hqr : q ∈ segment ℝ r b := by
      exact mem_segment_right hq h4
    refine ⟨h1, h2, h3, hrb, ?_, h6.append h' hqr fun z hz => hd ⟨Or.inr hz.1, hz.2⟩⟩
    change _ ∩ fanSet r (l ++ l') ⊆ _
    rw [fanSet_append h6]
    rintro z ⟨hz, hz' | hz'⟩
    · exact h5 ⟨hz, hz'⟩
    · have h7 : z = q := hd ⟨Or.inl hz, hz'⟩
      subst h7
      by_cases hl : l = []
      · subst hl; exact (show r = z from h6).symm
      · exact h5 ⟨hz, h6.end_mem hl⟩

end QOU.MathlibExt.PL
