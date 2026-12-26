/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Same

set_option autoImplicit false

/-!
# The result of throwing the last bad edge is well defined

* `fan_refine` : a fan and a finer generic fan on the same edge give Markov equivalent braids.
* `throw_same` : **any two fans on the same edge give Markov equivalent braids**, when all other
  edges turn positively.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b c p q r z : Fin 3 → ℝ} {κ κ' μ : ℝ}
  {l l' l₁ l₂ P : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {S : Set (Fin 3 → ℝ)}
  {L₀ L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma exists_pt' (h : z ∈ segment ℝ (pt a b κ) (pt a b κ')) (h1 : κ ≤ κ') :
    ∃ x, κ ≤ x ∧ x ≤ κ' ∧ z = pt a b x := by
  obtain ⟨μ, m0, m1, rfl⟩ := eq_line h
  exact ⟨κ + μ * (κ' - κ), by nlinarith, by nlinarith, by unfold pt; module⟩

lemma fan_line' (hab : turn a b < 0) : ∀ {l κ}, κ ≤ κ' → FanOK (pt a b κ') (pt a b κ) l →
    ∀ x, pt a b x ∈ fanSet (pt a b κ) l → κ ≤ x ∧ x ≤ κ'
  | [], _, _, _, _, h => h.elim
  | (c, q) :: l, κ, h1, h, x, hx => by
    obtain ⟨ν, h2, h3, rfl⟩ := exists_pt' h.2.2.2.1 h1
    have hlt : κ < ν := lt_of_le_of_ne h2 fun e => h.start_ne (by rw [e])
    rcases hx with hx | hx
    · have hF := frame_of_throw h.1 h.2.1 h.2.2.1
      have e : pt a b x = pt a b κ + ((x - κ) / (ν - κ)) • (pt a b ν - pt a b κ) := by
        have : (x - κ) / (ν - κ) * (ν - κ) = x - κ := div_mul_cancel₀ _ (by linarith)
        generalize (x - κ) / (ν - κ) = y at this
        unfold pt; ext i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
        linear_combination -(b i - a i) * this
      rw [e] at hx
      have h4 := hF.line hx
      rw [div_le_one (by linarith)] at h4
      have h5 : 0 ≤ (x - κ) / (ν - κ) * (ν - κ) := mul_nonneg h4.1 (by linarith)
      rw [div_mul_cancel₀ _ (by linarith)] at h5
      constructor <;> linarith [h4.2]
    · have := fan_line' hab h3 h.2.2.2.2.2 x hx
      exact ⟨by linarith [this.1], this.2⟩

/-- The cuts of a fan come after its start. -/
lemma FanOK.cuts_gt : ∀ {l κ}, κ ≤ κ' → FanOK (pt a b κ') (pt a b κ) l → ∀ r ∈ cuts l,
    ∃ x, κ < x ∧ x ≤ κ' ∧ r = pt a b x
  | [], _, _, _, _, ⟨_, h⟩ => absurd h List.not_mem_nil
  | (c, q) :: l, κ, h1, h, r, ⟨c', hr⟩ => by
    obtain ⟨ν, h2, h3, rfl⟩ := exists_pt' h.2.2.2.1 h1
    have hlt : κ < ν := lt_of_le_of_ne h2 fun e => h.start_ne (by rw [e])
    rcases List.mem_cons.1 hr with hr | hr
    · exact ⟨ν, hlt, h3, congrArg Prod.snd hr⟩
    · obtain ⟨x, h4, h5⟩ := h.2.2.2.2.2.cuts_gt h3 r ⟨c', hr⟩
      exact ⟨x, hlt.trans h4, h5⟩

lemma FanOK.start_mem (h : FanOK b p l) (hl : l ≠ []) : p ∈ fanSet p l := by
  cases l with
  | nil => exact absurd rfl hl
  | cons x l => exact Or.inl hull₁

/-- The second part of a joined fan. -/
lemma FanOK.of_append : ∀ {P p}, FanOK q p P → FanOK b p (P ++ l) →
    FanOK b q l ∧ fanSet p P ∩ fanSet q l ⊆ {q}
  | [], p, h, h' => by
    obtain rfl : p = q := h
    exact ⟨h', fun z hz => hz.1.elim⟩
  | (c, r) :: P, p, h, h' => by
    obtain ⟨h1, h2⟩ := h.2.2.2.2.2.of_append h'.2.2.2.2.2
    refine ⟨h1, ?_⟩
    rintro z ⟨hz | hz, hz'⟩
    · have h3 := h'.2.2.2.2.1
      change _ ∩ fanSet r (P ++ l) ⊆ _ at h3
      rw [fanSet_append h.2.2.2.2.2] at h3
      have h4 : z = r := h3 ⟨hz, Or.inr hz'⟩
      by_cases hP : P = []
      · subst hP
        exact h4.trans h.2.2.2.2.2
      · exact h2 ⟨h4 ▸ h.2.2.2.2.2.start_mem hP, hz'⟩
    · exact h2 ⟨hz, hz'⟩

lemma FanOff.of_append : ∀ {P p}, FanOK q p P → FanOff S p (P ++ l) → FanOff S p P ∧ FanOff S q l
  | [], p, h, h' => by obtain rfl : p = q := h; exact ⟨trivial, h'⟩
  | (c, r) :: P, p, h, h' => by
    have := FanOff.of_append h.2.2.2.2.2 h'.2
    exact ⟨⟨h'.1, this.1⟩, this.2⟩

/-- Cutting a fan at one of its cuts. -/
lemma FanOK.split : ∀ {l κ}, κ ≤ 1 → FanOK b (pt a b κ) l → pt a b μ ∈ cuts l →
    turn a b < 0 → ∃ l₁ l₂, l = l₁ ++ l₂ ∧ FanOK (pt a b μ) (pt a b κ) l₁ ∧ FanOK b (pt a b μ) l₂
  | [], _, _, _, ⟨_, h⟩, _ => absurd h List.not_mem_nil
  | (c, r) :: l, κ, h1, h, hq, hab => by
    obtain ⟨ν, h2, h3, rfl⟩ := exists_pt h.2.2.2.1 h1
    by_cases hr : pt a b ν = pt a b μ
    · refine ⟨[(c, pt a b ν)], l, rfl, ⟨h.1, h.2.1, h.2.2.1, ?_, by simp [fanSet], hr⟩, ?_⟩
      · rw [hr]; exact right_mem_segment ℝ _ _
      · rw [← hr]; exact h.2.2.2.2.2
    · have hq' : pt a b μ ∈ cuts l := by
        obtain ⟨c', hc⟩ := hq
        rcases List.mem_cons.1 hc with hc | hc
        · exact absurd (congrArg Prod.snd hc).symm hr
        · exact ⟨c', hc⟩
      obtain ⟨l₁, l₂, e, h4, h5⟩ := h.2.2.2.2.2.split h3 hq' hab
      obtain ⟨x, h6, -, h7⟩ := FanOK.cuts_gt (a := a) (b := b) (κ' := 1) h3
        (by rw [pt_one]; exact h.2.2.2.2.2) _ hq'
      have h8 := pt_inj hab.ne h7
      refine ⟨(c, pt a b ν) :: l₁, l₂, by rw [e]; rfl, ⟨h.1, h.2.1, h.2.2.1,
        (pt_seg hab.ne (by linarith)).2 ⟨h2, by linarith⟩, ?_, h4⟩, h5⟩
      have h9 := h.2.2.2.2.1
      rw [e, fanSet_append h4] at h9
      exact fun z hz => h9 ⟨hz.1, Or.inl hz.2⟩

lemma cuts_append : cuts (l ++ l') = cuts l ∪ cuts l' := by
  ext q; simp [cuts, exists_or]

/-- **A fan and a finer one.** The two fans share the first part `P`. -/
theorem fan_refine (hG : Good (L₀.dedges \ {(a, b)})) : ∀ {F H P κ L}, 0 ≤ κ → κ ≤ 1 →
    FanOK (pt a b κ) a P → Throw L₀ a b (P ++ F) L → Throw L₀ a b (P ++ H) L' →
    fanSet (pt a b κ) F ∩ fanSet (pt a b κ) H ⊆ segment ℝ a b → cuts F ⊆ cuts H →
    (∀ f ∈ F, ∀ h ∈ H, turn f.1 h.2 ≠ 0) →
    (∀ f ∈ F, ∀ h ∈ H, ∀ z ∈ segment ℝ a b, turn f.1 z = 0 → turn h.1 z ≠ 0) → Mk L L'
  | [], H, P, κ, L, _, _, hP, hF, hH, _, _, _, _ => by
    have h1 := (hP.of_append hF.ok).1
    have e : pt a b κ = b := h1
    have h2 := (hP.of_append hH.ok).1
    rw [e] at h2
    obtain rfl := h2.nil_of_eq
    refine Mk.same ((hG.union (FanOK.edge_pos hF.ok)).braided hF.eq) (hF.eq.trans hH.eq.symm)
  | (c, q) :: F, H, P, κ, L, h0, h1, hP, hF, hH, hd, hcut, hop, hop' => by
    have hab := hF.bad
    obtain ⟨kF, dF⟩ := hP.of_append hF.ok
    obtain ⟨kH, dH⟩ := hP.of_append hH.ok
    obtain ⟨κ', h2, h3, rfl⟩ := exists_pt kF.2.2.2.1 h1
    have hlt : κ < κ' := lt_of_le_of_ne h2 fun e => kF.start_ne (by rw [e])
    obtain ⟨H₁, H₂, rfl, k₁, k₂⟩ := kH.split h1 (hcut ⟨c, List.mem_cons_self⟩) hab
    have kF' := kF.2.2.2.2.2
    have aP : pt a b 0 = a := pt_zero
    -- the fans in terms of parameters
    have line₁ := fan_line' hab hlt.le k₁
    have line₂ := fan_line hab h3 k₂
    have lineF := fan_line hab h3 kF'
    have eH := fanSet_append (l' := H₂) k₁
    have d₁ : fanSet (pt a b κ) H₁ ∩ fanSet (pt a b κ') F ⊆ {pt a b κ'} := by
      rintro z ⟨hz, hz'⟩
      obtain ⟨x, -, -, rfl⟩ := pt_of_seg (hd ⟨Or.inr hz', by rw [eH]; exact Or.inl hz⟩)
      rw [mem_singleton_iff, le_antisymm (line₁ x hz).2 (lineF x hz').1]
    have k₃ : FanOK b (pt a b κ) (H₁ ++ F) := k₁.append kF' kF.2.2.2.1 d₁
    have hκm : pt a b κ ∈ segment ℝ a b := pt_mem h0 h1
    have dP₁ : fanSet a P ∩ fanSet (pt a b κ) H₁ ⊆ {pt a b κ} := fun z hz =>
      dH ⟨hz.1, by rw [eH]; exact Or.inl hz.2⟩
    have dPF : fanSet a P ∩ fanSet (pt a b κ') F ⊆ {pt a b κ} := fun z hz =>
      dF ⟨hz.1, Or.inr hz.2⟩
    have k₄ : FanOK b a (P ++ (H₁ ++ F)) := hP.append k₃ hκm (by
      rw [fanSet_append k₁]
      rintro z ⟨hz, hz' | hz'⟩
      · exact dP₁ ⟨hz, hz'⟩
      · exact dPF ⟨hz, hz'⟩)
    have offF : ∀ e ∈ L₀.dedges, e ≠ (a, b) → FanOff (segment ℝ e.1 e.2) a P ∧
        FanOff (segment ℝ e.1 e.2) (pt a b κ) ((c, pt a b κ') :: F) := fun e he hne =>
      FanOff.of_append hP (hF.off e he hne)
    have offH : ∀ e ∈ L₀.dedges, e ≠ (a, b) → FanOff (segment ℝ e.1 e.2) (pt a b κ) H₁ :=
      fun e he hne => (FanOff.of_append k₁ (FanOff.of_append hP (hH.off e he hne)).2).1
    obtain ⟨M, hM⟩ := Throw.exists_link hF.mem hab k₄ (fun e he hne =>
      (offF e he hne).1.append hP ((offH e he hne).append k₁ (offF e he hne).2.2))
    -- the first piece
    have m1 : Mk L M := by
      have hG' : Good (L₀.dedges \ {(a, b)} ∪ fanEdges a P ∪ fanEdges (pt a b κ') F) :=
        (hG.union hP.edge_pos).union kF'.edge_pos
      refine single_fan (s := pt a b κ) (t := pt a b κ') (c := c) (l := H₁) hG'
        ⟨kF.1, kF.2.1, kF.2.2.1, ?_⟩ ?_ ?_ k₁ ?_ ?_ ?_ ?_
      · rintro e ((he | he) | he)
        · exact (offF e he.1 he.2).2.1
        · exact fun z hz => Or.inl (dF ⟨fanEdges_sub e he hz.2, Or.inl hz.1⟩)
        · exact fun z hz => Or.inr (kF.2.2.2.2.1 ⟨hz.1, fanEdges_sub e he hz.2⟩)
      · rw [hF.eq, fanEdges_append hP, fanEdges]
        ext e; simp only [mem_union]; tauto
      · rw [hM.eq, fanEdges_append hP, fanEdges_append k₁]
        ext e; simp only [mem_union]; tauto
      · rintro e ((he | he) | he)
        · exact offH e he.1 he.2
        · exact k₁.off_of_start fun z hz => dP₁ ⟨fanEdges_sub e he hz.2, hz.1⟩
        · have := FanOK.off_of_ends (a := pt a b κ) (b := pt a b κ') (S := segment ℝ e.1 e.2) kF.1
            (l := H₁) le_rfl zero_le_one (by rw [pt_zero]; exact k₁) (by
              rw [pt_zero]
              exact fun z hz => Or.inr (d₁ ⟨hz.1, fanEdges_sub e he hz.2⟩))
          rwa [pt_zero] at this
      · rintro z ⟨hz, hz'⟩
        obtain ⟨x, -, -, rfl⟩ := pt_of_seg (hd ⟨Or.inl hz, by rw [eH]; exact Or.inl hz'⟩)
        exact (pt_seg hab.ne hlt.le).2 (line₁ x hz')
      · exact fun f hf => hop _ List.mem_cons_self f (List.mem_append_left _ hf)
      · exact fun f hf z hz => hop' _ List.mem_cons_self f (List.mem_append_left _ hf) z
          ((convex_segment a b).segment_subset hκm (pt_mem (h0.trans h2) h3) hz)
    refine m1.trans (fan_refine hG (F := F) (H := H₂) (P := P ++ H₁) (κ := κ') (h0.trans h2) h3
      (hP.append k₁ ?_ dP₁) (by rw [List.append_assoc]; exact hM)
      (by rw [List.append_assoc]; exact hH) ?_ ?_
      (fun f hf h hh => hop f (List.mem_cons_of_mem _ hf) h (List.mem_append_right _ hh))
      (fun f hf h hh => hop' f (List.mem_cons_of_mem _ hf) h (List.mem_append_right _ hh)))
    · have := (pt_seg (a := a) (b := b) (κ := 0) (κ' := κ') (ν := κ) hab.ne (h0.trans h2)).2
        ⟨h0, h2⟩
      rwa [pt_zero] at this
    · exact fun z hz => hd ⟨Or.inr hz.1, by rw [eH]; exact Or.inr hz.2⟩
    · intro r hr
      have h4 : r ∈ cuts (H₁ ++ H₂) := hcut (by
        obtain ⟨c', hc⟩ := hr; exact ⟨c', List.mem_cons_of_mem _ hc⟩)
      rw [cuts_append] at h4
      refine h4.resolve_left fun h5 => ?_
      obtain ⟨x, -, hx, e⟩ := k₁.cuts_gt hlt.le r h5
      obtain ⟨y, hy, -, e'⟩ := FanOK.cuts_gt (a := a) (b := b) (κ' := 1) h3
        (by rw [pt_one]; exact kF') r hr
      have := pt_inj hab.ne (e.symm.trans e')
      linarith

/-! ## Generic refinements -/

/-- The turn from an apex grows along the edge. -/
lemma turn_mono (h1 : turn c (pt a b κ) < 0) (h2 : 0 < turn c (pt a b κ')) (h : κ < κ') :
    ∃ δ > 0, ∀ x y, turn c (pt a b x) - turn c (pt a b y) = (x - y) * δ := by
  refine ⟨turn c b - turn c a, ?_, fun x y => by rw [turn_pt_right, turn_pt_right]; ring⟩
  rw [turn_pt_right] at h1 h2
  by_contra hc
  push_neg at hc
  nlinarith

/-- No cut lies opposite an apex of the same fan, and each apex has at most one opposite point. -/
lemma FanOK.opp_cuts : ∀ {l κ}, κ ≤ 1 → FanOK b (pt a b κ) l →
    (∀ f ∈ l, turn f.1 (pt a b κ) < 0 ∧ ∃ δ > 0, ∀ x y,
      turn f.1 (pt a b x) - turn f.1 (pt a b y) = (x - y) * δ) ∧
    ∀ f ∈ l, ∀ h ∈ l, turn f.1 h.2 ≠ 0
  | [], _, _, _ => by simp
  | (c, q) :: l, κ, h1, h => by
    obtain ⟨κ', h2, h3, rfl⟩ := exists_pt h.2.2.2.1 h1
    have hlt : κ < κ' := lt_of_le_of_ne h2 fun e => h.start_ne (by rw [e])
    obtain ⟨i1, i2⟩ := h.2.2.2.2.2.opp_cuts h3
    have hc : turn c (pt a b κ) < 0 := by
      have : turn c (pt a b κ) = -turn (pt a b κ) c := turn_swap _ _
      rw [this]; linarith [h.2.1]
    obtain ⟨δ, hδ, hδ'⟩ := turn_mono hc h.2.2.1 hlt
    refine ⟨?_, ?_⟩
    · intro f hf
      rcases List.mem_cons.1 hf with rfl | hf
      · exact ⟨hc, δ, hδ, hδ'⟩
      · obtain ⟨g1, ε, hε, hε'⟩ := i1 f hf
        refine ⟨?_, ε, hε, hε'⟩
        have := hε' κ κ'
        nlinarith
    · intro f hf g hg
      rcases List.mem_cons.1 hf with rfl | hf <;> rcases List.mem_cons.1 hg with rfl | hg
      · exact h.2.2.1.ne'
      · obtain ⟨x, hx, -, e⟩ := FanOK.cuts_gt (a := a) (b := b) (κ' := 1) h3
          (by rw [pt_one]; exact h.2.2.2.2.2) g.2 ⟨g.1, hg⟩
        rw [e]
        have := hδ' x κ'
        have h5 := h.2.2.1
        simp only at h5 ⊢
        nlinarith
      · exact (i1 f hf).1.ne
      · exact i2 f hf g hg

/-- The points of `[a, b]` opposite an apex. -/
def opps (a b : Fin 3 → ℝ) (l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Set (Fin 3 → ℝ) :=
  {z | z ∈ segment ℝ a b ∧ ∃ f ∈ l, turn f.1 z = 0}

lemma opps_finite (h : FanOK b a l) : (opps a b l).Finite := by
  have h1 := (FanOK.opp_cuts (a := a) (b := b) (κ := 0) zero_le_one (by rwa [pt_zero])).1
  have : opps a b l ⊆ ⋃ f ∈ {f | f ∈ l}, {z | z ∈ segment ℝ a b ∧ turn f.1 z = 0} := by
    rintro z ⟨hz, f, hf, h⟩
    exact mem_biUnion (show f ∈ {f | f ∈ l} from hf) ⟨hz, h⟩
  refine (Set.Finite.biUnion (List.finite_toSet l) fun f hf => Set.Subsingleton.finite ?_).subset
    this
  rintro z ⟨hz, hz'⟩ w ⟨hw, hw'⟩
  obtain ⟨x, -, -, rfl⟩ := pt_of_seg hz
  obtain ⟨y, -, -, rfl⟩ := pt_of_seg hw
  obtain ⟨-, δ, hδ, h2⟩ := h1 f hf
  have := h2 x y
  rw [hz', hw', sub_self] at this
  rw [show x = y by linarith [(mul_eq_zero.1 this.symm).resolve_right hδ.ne']]

lemma cuts_finite (l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : (cuts l).Finite :=
  ((List.finite_toSet l).image Prod.snd).subset fun _ ⟨c, h⟩ => ⟨(c, _), h, rfl⟩

lemma disjoint_cuts_opps (h : FanOK b a l) : Disjoint (cuts l) (opps a b l) := by
  have h1 := (FanOK.opp_cuts (a := a) (b := b) (κ := 0) zero_le_one (by rwa [pt_zero])).2
  rw [Set.disjoint_left]
  rintro z ⟨c, hz⟩ ⟨-, f, hf, h2⟩
  exact h1 f hf _ hz h2

lemma cuts_sub (h : FanOK b a l) : cuts l ⊆ segment ℝ a b := by
  intro r hr
  obtain ⟨x, h1, h2, rfl⟩ := FanOK.cuts_gt (a := a) (b := b) (κ := 0) (κ' := 1) zero_le_one
    (by rwa [pt_zero, pt_one]) r hr
  exact pt_mem h1.le h2

/-- The heights of the planes of a fan. -/
lemma exists_heights (hab : turn a b < 0) (h : FanOK b a l) : ∃ X : Set ℝ, X.Finite ∧
    ∀ z ∈ fanSet a l, ∃ d ∈ X, det₃ (b - a) (axisPt d - a) (z - a) = 0 := by
  obtain ⟨X, hX⟩ := fan_wing (a := a) (b := b) (κ := 0) hab zero_le_one (by rwa [pt_zero])
  rw [pt_zero] at hX
  exact ⟨X, hX.fin, fun z hz => (hX.plane z hz).imp fun d hd => ⟨hd.1, by rw [det_pen]; exact hd.2⟩⟩

lemma Throw.end_cut (h : Throw L₀ a b l L) : b ∈ cuts l := h.ok.end_cut (by
  rintro h'; have := h.ok; rw [h'] at this; exact dedges_ne h.mem this)

/-- **A good fan that is generic with respect to a given fan refines it.** -/
theorem refine_good {O W Y Z : Set (Fin 3 → ℝ)} {X : Set ℝ}
    (hG : Good (L₀.dedges \ {(a, b)})) (hF : Throw L₀ a b l L)
    (hT : Throw L₀ a b l' L') (hg : GoodFan a b O W Y Z X 0 1 l') (hW : cuts l ⊆ W)
    (hY : opps a b l ⊆ Y) (hZ : opps a b l ⊆ Z) (hWY : Disjoint W Y)
    (hX : ∀ z ∈ fanSet a l, ∃ d ∈ X, det₃ (b - a) (axisPt d - a) (z - a) = 0) : Mk L L' := by
  have hab := hF.bad
  refine fan_refine hG (P := []) (κ := 0) (F := l) (H := l') le_rfl zero_le_one pt_zero.symm
    hF hT ?_ ?_ ?_ ?_
  · rintro z ⟨hz, hz'⟩
    rw [pt_zero] at hz
    obtain ⟨d, hd, hd'⟩ := hX z hz
    obtain ⟨x, rfl⟩ := hg.planes z hz' d hd hd'
    have := hg.line x hz'
    exact pt_mem this.1 this.2
  · intro r hr
    obtain ⟨x, h4, h5, rfl⟩ := FanOK.cuts_gt (a := a) (b := b) (κ := 0) (κ' := 1) zero_le_one
      (by rw [pt_zero, pt_one]; exact hF.ok) r hr
    rcases eq_or_lt_of_le h5 with rfl | h5
    · rw [pt_one]; exact hT.end_cut
    · exact hg.cut x h4 h5 (hW hr)
  · intro f hf h hh h4
    have hm : h.2 ∈ cuts l' := ⟨h.1, hh⟩
    have h5 := hY ⟨cuts_sub hT.ok hm, f, hf, h4⟩
    have h6 := hg.uncut h hh h5
    rw [pt_one] at h6
    rw [h6] at h5
    exact Set.disjoint_left.1 hWY (hW hF.end_cut) h5
  · intro f hf h hh z hz h4
    exact hg.opp h hh z (hZ ⟨hz, f, hf, h4⟩) hz

/-- **A generic refinement of a fan.** Its apexes have no opposite point in the finite set `Z`, and
it is not cut in `Y`. -/
theorem exists_refinement (hL : NoFlat L₀) (hG : Good (L₀.dedges \ {(a, b)}))
    (hF : Throw L₀ a b l L) {Y Z : Set (Fin 3 → ℝ)} (hY : Y.Finite)
    (hZ : Z.Finite) (h2 : Disjoint (cuts l) Y) :
    ∃ l' L', Throw L₀ a b l' L' ∧ Mk L L' ∧
      Disjoint (cuts l') Y ∧ Disjoint (opps a b l') Z := by
  obtain ⟨X, hX, hX'⟩ := exists_heights hF.bad hF.ok
  have hWY : Disjoint (cuts l) (Y ∪ opps a b l) :=
    disjoint_union_right.2 ⟨h2, disjoint_cuts_opps hF.ok⟩
  obtain ⟨l', L', hT, hg⟩ := exists_throw (O := ∅) (W := cuts l) (Y := Y ∪ opps a b l)
    (Z := Z ∪ opps a b l) hL hF.mem hF.bad leaves_empty (cuts_finite l)
    (hY.union (opps_finite hF.ok)) (hZ.union (opps_finite hF.ok)) hWY hX
  refine ⟨l', L', hT, refine_good hG hF hT hg subset_rfl subset_union_right subset_union_right
    hWY hX', ?_, ?_⟩
  · rw [Set.disjoint_left]
    rintro z ⟨c, hz⟩ hz'
    have h4 := hg.uncut _ hz (Or.inl hz')
    rw [pt_one] at h4
    have h4 : z = b := h4
    subst h4
    exact Set.disjoint_left.1 h2 hF.end_cut hz'
  · rw [Set.disjoint_left]
    rintro z ⟨hz, f, hf, h4⟩ hz'
    exact hg.opp f hf z (Or.inl hz') hz h4

/-- **Two fans on the same edge give Markov equivalent braids**, when all other edges turn
positively. -/
theorem throw_same (hL : NoFlat L₀) (hG : Good (L₀.dedges \ {(a, b)})) (h : Throw L₀ a b l L)
    (h' : Throw L₀ a b l' L') : Mk L L' := by
  -- generic refinements of both fans
  obtain ⟨F, LF, hF, mF, -, zF⟩ := exists_refinement hL hG h (Y := ∅)
    (Z := cuts l') finite_empty (cuts_finite l') (by simp)
  obtain ⟨G, LG, hG', mG, yG, zG⟩ := exists_refinement hL hG h' (Y := opps a b F)
    (Z := cuts F) (opps_finite hF.ok) (cuts_finite F) zF.symm
  -- a common refinement of these
  obtain ⟨X, hX, hX'⟩ := exists_heights hF.bad hF.ok
  obtain ⟨X₁, hX₁, hX₁'⟩ := exists_heights hG'.bad hG'.ok
  have hWY : Disjoint (cuts F ∪ cuts G) (opps a b F ∪ opps a b G) := by
    rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    exact ⟨⟨disjoint_cuts_opps hF.ok, zG.symm⟩, yG, disjoint_cuts_opps hG'.ok⟩
  have hfin := (opps_finite hF.ok).union (opps_finite hG'.ok)
  obtain ⟨H, LH, hH, hg⟩ := exists_throw (O := ∅) hL hF.mem hF.bad leaves_empty
    ((cuts_finite F).union (cuts_finite G)) hfin hfin hWY (hX.union hX₁)
  have m1 : Mk LF LH := refine_good hG hF hH hg subset_union_left subset_union_left
    subset_union_left hWY fun z hz => (hX' z hz).imp fun _ h => ⟨Or.inl h.1, h.2⟩
  have m2 : Mk LG LH := refine_good hG hG' hH hg subset_union_right subset_union_right
    subset_union_right hWY fun z hz => (hX₁' z hz).imp fun _ h => ⟨Or.inr h.1, h.2⟩
  exact (mF.trans m1).trans (mG.trans m2).symm

end QOU.MathlibExt.PL
