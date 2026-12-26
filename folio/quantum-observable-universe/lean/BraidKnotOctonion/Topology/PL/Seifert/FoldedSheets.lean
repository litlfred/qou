/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.FoldedOrder
import BraidKnotOctonion.Topology.PL.Seifert.EdgeJump

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A Seifert surface over the plane as sheets

Let a Seifert surface be in general position over the plane, and let its boundary be cut into finitely many strands (`Cut`). Then its triangles
are sheets over the plane (`Cut.sheets`), and each point of the plane apart from finitely many ones lies on no edge, or on one interior edge, or on
one strand (`Cut.pic`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L}

private lemma div_pos_of_neg_iff {a b : ℝ} (h : b < 0) : 0 < a / b ↔ a < 0 := by
  rw [← neg_div_neg_eq, div_pos_iff_of_pos_right (neg_pos.2 h), neg_pos]

variable (S) in
/-- The edge `k` of `T` belongs to the boundary. -/
def Bd (T : S.T) (k : Fin 3) : Prop := ∀ T' l, ¬ S.Opp T T' k l

variable (S) in
/-- The point with parameter `s` on the edge `k` of `T`. -/
noncomputable def ln (T : S.T) (k : Fin 3) (s : ℝ) : ℝ × ℝ := (1 - s) • S.P (S.tri T k) + s • S.P (S.tri T (k + 1))

variable (S) in
/-- **The interior edges**, each with one of its two directions. -/
def IE : Type := {q : S.T × Fin 3 // (∃ T' l, S.Opp q.1 T' q.2 l) ∧ Fintype.equivFin S.V (S.tri q.1 q.2) < Fintype.equivFin S.V (S.tri q.1 (q.2 + 1))}

/-- The triangle on the other side. -/
noncomputable def IE.op (e : S.IE) : S.T := e.2.1.choose

lemma IE.exists_opp (e : S.IE) : ∃ l, S.Opp e.1.1 e.op e.1.2 l := e.2.1.choose_spec

/-- The dart at the other side is unique. -/
lemma Opp.unique {T T₁ T₂ : S.T} {k l₁ l₂ : Fin 3} (h₁ : S.Opp T T₁ k l₁) (h₂ : S.Opp T T₂ k l₂) : T₁ = T₂ ∧ l₁ = l₂ := by
  have := S.coherent (a₁ := (T₁, l₁)) (a₂ := (T₂, l₂)) (Prod.ext (h₁.1.trans h₂.1.symm) (h₁.2.trans h₂.2.symm))
  exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

lemma Opp.ne {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) : T ≠ T' := by
  rintro rfl
  exact (by decide : ∀ k l : Fin 3, l = k + 1 → l + 1 ≠ k) k l (S.tri_injective _ h.1) (S.tri_injective _ h.2)

/-- Each interior edge has one of the two directions. -/
lemma exists_IE {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) :
    ∃ e : S.IE, (e.1 = (T, k) ∧ e.op = T') ∨ (e.1 = (T', l) ∧ e.op = T) := by
  rcases lt_or_gt_of_ne fun e => S.tri_ne T k ((Fintype.equivFin S.V).injective e) with h1 | h1
  · refine ⟨⟨(T, k), ⟨T', l, h⟩, h1⟩, Or.inl ⟨rfl, ?_⟩⟩
    obtain ⟨j, hj⟩ := IE.exists_opp (S := S) ⟨(T, k), ⟨T', l, h⟩, h1⟩
    exact (hj.unique h).1
  · refine ⟨⟨(T', l), ⟨T, k, h.symm⟩, by rw [h.1, h.2]; exact h1⟩, Or.inr ⟨rfl, ?_⟩⟩
    obtain ⟨j, hj⟩ := IE.exists_opp (S := S) ⟨(T', l), ⟨T, k, h.symm⟩, by rw [h.1, h.2]; exact h1⟩
    exact (hj.unique h.symm).1

lemma side_ln (T : S.T) (k : Fin 3) (s t : ℝ) (y : ℝ × ℝ) :
    side (S.ln T k s) (S.ln T k t) y = (t - s) * side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) y := by
  simp only [ln, side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma ln_mix (T : S.T) (k : Fin 3) (s t a b : ℝ) (h : a + b = 1) : a • S.ln T k s + b • S.ln T k t = S.ln T k (a * s + b * t) := by
  obtain rfl : a = 1 - b := by linarith
  unfold ln; module

/-- **The boundary cut into strands.** -/
structure Cut (S : SeifertSurface L) (Φ : Type*) where
  /-- The triangle at the strand. -/
  tr : Φ → S.T
  /-- The edge of this triangle. -/
  ix : Φ → Fin 3
  /-- The start on the edge. -/
  α : Φ → ℝ
  /-- The end on the edge. -/
  β : Φ → ℝ
  α_nonneg : ∀ f, 0 ≤ α f
  lt : ∀ f, α f < β f
  β_le : ∀ f, β f ≤ 1
  bd : ∀ f, S.Bd (tr f) (ix f)
  cover : ∀ T k, S.Bd T k → ∀ x ∈ S.ed T k, ∃ f, tr f = T ∧ ix f = k ∧ x ∈ segment ℝ (S.ln T k (α f)) (S.ln T k (β f))
  /-- The strand `f` is above the triangle `T` somewhere. -/
  abv : Φ → S.T → Bool
  abv_def : ∀ f T, abv f T = true ↔ ∃ p ∈ segment ℝ (S.ln (tr f) (ix f) (α f)) (S.ln (tr f) (ix f) (β f)), p ∈ S.Rg T ∧ S.ht T p < S.ht (tr f) p

/-- Such a function `abv` exists. -/
lemma exists_abv {A B : Type*} (Q : A → B → Prop) : ∃ g : A → B → Bool, ∀ a b, g a b = true ↔ Q a b := by
  have h : ∀ a b, ∃ c : Bool, c = true ↔ Q a b := fun a b => by
    by_cases h : Q a b
    exacts [⟨true, by simp [h]⟩, ⟨false, by simp [h]⟩]
  choose g hg using h
  exact ⟨g, hg⟩

lemma dart_of_pair {T T' : S.T} {k j : Fin 3} (h : s(S.tri T k, S.tri T (k + 1)) = s(S.tri T' j, S.tri T' (j + 1))) :
    (T' = T ∧ j = k) ∨ S.Opp T T' k j := by
  rcases Sym2.eq_iff.1 h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · have := S.coherent (a₁ := (T, k)) (a₂ := (T', j)) (Prod.ext h1 h2)
    exact Or.inl ⟨(congrArg Prod.fst this).symm, (congrArg Prod.snd this).symm⟩
  · exact Or.inr ⟨h2.symm, h1.symm⟩

namespace Generic

variable (hS : S.Generic)
include hS

/-- Two edges with a common point off the exceptional points are equal or opposite. -/
lemma ed_pair {T T' : S.T} {k j : Fin 3} {x : ℝ × ℝ} (hx : x ∉ S.Zs) (h : x ∈ S.ed T k) (h' : x ∈ S.ed T' j) :
    (T' = T ∧ j = k) ∨ S.Opp T T' k j := by
  exact dart_of_pair (eq_of_notMem_Zs hx (S.tri_ne T k) (S.tri_ne T' j) (openSegment_subset_segment ℝ _ _ h) (openSegment_subset_segment ℝ _ _ h'))

end Generic

namespace Cut

variable {Φ : Type*} (C : S.Cut Φ)

/-- The start of a strand. -/
noncomputable def t (f : Φ) : ℝ × ℝ := S.ln (C.tr f) (C.ix f) (C.α f)

/-- The end of a strand. -/
noncomputable def h (f : Φ) : ℝ × ℝ := S.ln (C.tr f) (C.ix f) (C.β f)

lemma exists_ln {f : Φ} {x : ℝ × ℝ} (hx : x ∈ segment ℝ (C.t f) (C.h f)) : ∃ s, C.α f ≤ s ∧ s ≤ C.β f ∧ x = S.ln (C.tr f) (C.ix f) s := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hx
  have := C.lt f
  refine ⟨a * C.α f + b * C.β f, ?_, ?_, ln_mix _ _ _ _ _ _ hab⟩
  · have h1 := mul_le_mul_of_nonneg_left this.le hb
    have h2 : (a + b) * C.α f = C.α f := by rw [hab, one_mul]
    linarith
  · have h1 := mul_le_mul_of_nonneg_left this.le ha
    have h2 : (a + b) * C.β f = C.β f := by rw [hab, one_mul]
    linarith

lemma mem_ed {f : Φ} {x : ℝ × ℝ} (hx : x ∈ segment ℝ (C.t f) (C.h f)) (h1 : ∀ v, x ≠ S.P v) : x ∈ S.ed (C.tr f) (C.ix f) := by
  obtain ⟨s, h2, h3, rfl⟩ := C.exists_ln hx
  have h4 := C.α_nonneg f
  have h5 := C.β_le f
  refine ⟨1 - s, s, sub_pos.2 (lt_of_le_of_ne (h3.trans h5) ?_), lt_of_le_of_ne (h4.trans h2) ?_, by ring, rfl⟩
  · rintro rfl; exact h1 (S.tri (C.tr f) (C.ix f + 1)) (by simp [ln])
  · rintro rfl; exact h1 (S.tri (C.tr f) (C.ix f)) (by simp [ln])

lemma mem_ed_of_open {f : Φ} {x : ℝ × ℝ} (hx : x ∈ openSegment ℝ (C.t f) (C.h f)) : x ∈ S.ed (C.tr f) (C.ix f) := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hx
  have h1 := C.lt f
  have h4 := C.α_nonneg f
  have h5 := C.β_le f
  refine ⟨1 - (a * C.α f + b * C.β f), a * C.α f + b * C.β f, ?_, ?_, by ring, (ln_mix _ _ _ _ _ _ hab).symm⟩
  · have : a * C.α f < a * C.β f := mul_lt_mul_of_pos_left h1 ha
    have : (a + b) * C.β f ≤ 1 := by rw [hab]; linarith
    nlinarith
  · have : a * C.α f < 1 := by nlinarith
    exact add_pos_of_nonneg_of_pos (mul_nonneg ha.le h4) (mul_pos hb (by linarith))

variable (hS : S.Generic)
include hS

lemma mem_Rc {f : Φ} {x : ℝ × ℝ} (hx : x ∈ segment ℝ (C.t f) (C.h f)) : x ∈ S.Rc (C.tr f) ∧ x ∉ S.Rg (C.tr f) := by
  obtain ⟨s, h2, h3, rfl⟩ := C.exists_ln hx
  have h4 := C.α_nonneg f
  have h5 := C.β_le f
  obtain ⟨e1, e2, e3⟩ := hS.bary_edge (C.tr f) (C.ix f) (1 - s) s (by ring)
  refine ⟨(forall_fin (C.ix f) (p := fun j => 0 ≤ S.bary (C.tr f) j _)).2 ⟨?_, ?_, ?_⟩, fun h => (h (C.ix f + 2)).ne' e3⟩
  · exact le_of_le_of_eq (by linarith) e1.symm
  · exact le_of_le_of_eq (h4.trans h2) e2.symm
  · exact e3.ge

lemma ne_tr {f : Φ} {T : S.T} {p : ℝ × ℝ} (hp : p ∈ segment ℝ (C.t f) (C.h f)) (hT : p ∈ S.Rg T) : C.tr f ≠ T := fun e =>
  (C.mem_Rc hS hp).2 (e ▸ hT)

/-- **A strand is above a triangle everywhere or nowhere.** -/
lemma abv_iff {f : Φ} {T : S.T} {p : ℝ × ℝ} (hp : p ∈ segment ℝ (C.t f) (C.h f)) (hT : p ∈ S.Rg T) :
    C.abv f T = true ↔ S.ht T p < S.ht (C.tr f) p := by
  refine (C.abv_def f T).trans ?_
  refine ⟨?_, fun h => ⟨p, hp, hT, h⟩⟩
  rintro ⟨q, hq, hqT, hlt⟩
  by_contra hc
  have hne := hS.ht_ne (C.ne_tr hS hp hT) (C.mem_Rc hS hp).1 hT
  have hlt' : S.ht (C.tr f) p < S.ht T p := lt_of_le_of_ne (not_lt.1 hc) hne
  set a := S.ht T p - S.ht (C.tr f) p with ha
  set b := S.ht (C.tr f) q - S.ht T q with hb
  have ha0 : 0 < a := by linarith
  have hb0 : 0 < b := by linarith
  have hab : b / (a + b) + a / (a + b) = 1 := by rw [← add_div, add_comm b a, div_self (by positivity)]
  have h1 : 0 < b / (a + b) := by positivity
  have h2 : 0 < a / (a + b) := by positivity
  set m := (b / (a + b)) • p + (a / (a + b)) • q with hm
  have m1 : m ∈ segment ℝ (C.t f) (C.h f) := convex_segment _ _ hp hq h1.le h2.le hab
  have m2 : m ∈ S.Rg T := convex_Rg T hT hqT h1.le h2.le hab
  refine hS.ht_ne (C.ne_tr hS m1 m2) (C.mem_Rc hS m1).1 m2 ?_
  rw [hm, ht_affine _ _ _ hab, ht_affine _ _ _ hab]
  have e : ∀ x y : ℝ, (b / (a + b)) * x + (a / (a + b)) * y = (b * x + a * y) / (a + b) := fun x y => by ring
  rw [e, e]
  congr 1
  rw [ha, hb]; ring

variable [Finite Φ]

omit hS in
/-- The points off all lines through two vertices. -/
def Ws (S : SeifertSurface L) : Set (ℝ × ℝ) := {p | ∀ a b, a ≠ b → side (S.P a) (S.P b) p ≠ 0}

/-- **The triangles of the surface as sheets over the plane.** -/
noncomputable def sheets : Sheets S.T Φ where
  R := S.Rg
  dec := fun T p => inferInstanceAs (Decidable (∀ k, 0 < S.bary T k p))
  isOpen := isOpen_Rg
  convex := convex_Rg
  z := S.ht
  s := fun T => if 0 < S.ar T then 1 else -1
  t := C.t
  h := C.h
  edge := fun x T T' => ∃ e : S.IE, x ∈ S.ed e.1.1 e.1.2 ∧ T = e.1.1 ∧ T' = e.op
  abv := C.abv
  W := Ws S
  Z := S.Zs ∪ (range C.t ∪ range C.h)
  sign := fun T => by split_ifs <;> simp
  hW := by
    refine ⟨(fun q : S.V × S.V => (S.P q.1, S.P q.2)) '' {q | q.1 ≠ q.2}, (Set.toFinite _).image _, ?_, fun p hp a b hab => ?_⟩
    · rintro _ ⟨q, hq, rfl⟩ h; exact hq (hS.P_injective h)
    · exact hp _ ⟨(a, b), hab, rfl⟩
  hZ := hS.finite_Zs.union ((finite_range _).union (finite_range _))
  hZW := by
    have key : ∀ f s, S.ln (C.tr f) (C.ix f) s ∉ Ws S := fun f s h => h _ _ (S.tri_ne (C.tr f) (C.ix f)) (by
      simp only [ln, side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)
    rintro z (⟨a, b, -, -, hab, -, -, h, -⟩ | ⟨f, rfl⟩ | ⟨f, rfl⟩) hz
    exacts [hz a b hab (Generic.side_segment h), key _ _ hz, key _ _ hz]
  side_ne := fun p hp f => by
    unfold t h
    rw [side_ln]
    exact mul_ne_zero (sub_pos.2 (C.lt f)).ne' (hp _ _ (S.tri_ne _ _))

variable {C}

lemma sheets_Z {x : ℝ × ℝ} (hx : x ∉ (C.sheets hS).Z) : x ∉ S.Zs ∧ (∀ f, x ≠ C.t f) ∧ ∀ f, x ≠ C.h f :=
  ⟨fun h => hx (Or.inl h), fun f h => hx (Or.inr (Or.inl ⟨f, h.symm⟩)), fun f h => hx (Or.inr (Or.inr ⟨f, h.symm⟩))⟩

lemma ev_of {x : ℝ × ℝ} {P : ℝ × ℝ → Prop} (h : Around x {y | P y}) : (C.sheets hS).Ev x P := h.mono fun _ h _ => h

lemma lt_of_away {x : ℝ × ℝ} {T T' : S.T} (h : Around x {y | y ∉ S.Rg T}) : (C.sheets hS).Lt x T T' ∧ (C.sheets hS).Lt x T' T :=
  ⟨ev_of hS (h.mono fun _ h h1 _ => absurd h1 h), ev_of hS (h.mono fun _ h _ h1 => absurd h1 h)⟩

lemma lt_of_ht {x : ℝ × ℝ} {T T' : S.T} (h : S.ht T x < S.ht T' x) : (C.sheets hS).Lt x T T' :=
  ev_of hS ((Generic.ht_lt_near h).mono fun _ h _ _ => h)

theorem ordered {x : ℝ × ℝ} (hx : x ∉ S.Zs) : (C.sheets hS).Ordered x := fun _ _ hT =>
  (hS.order hT hx).imp (fun h => ev_of hS h) fun h => ev_of hS (h.mono fun _ h a b => h b a)

lemma stable_of {x : ℝ × ℝ} (hx : x ∉ S.Zs) {T : S.T} (h : ∀ k, x ∉ S.ed T k) : x ∈ S.Rg T ∨ Around x {y | y ∉ S.Rg T} :=
  (hS.trichotomy T hx).imp_right fun h' => h'.resolve_right fun ⟨k, hk⟩ => h k hk

lemma stable_of' {x : ℝ × ℝ} (hx : x ∉ S.Zs) {T : S.T} (h : ∀ k, x ∉ S.ed T k) : (C.sheets hS).Stable x T :=
  (stable_of hS hx h).imp id fun h => ev_of hS h

/-- **At an interior edge.** -/
theorem interior {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) {x : ℝ × ℝ} (hx : x ∉ S.Zs) (hxe : x ∈ S.ed T k)
    (he : (C.sheets hS).edge x T T') : (C.sheets hS).Interior x T T' where
  ne := h.ne
  edge := he
  off := fun f hf => by
    have h1 := C.mem_ed hf fun v e => hx (e ▸ hS.P_mem_Zs v)
    rcases hS.ed_pair hx hxe h1 with ⟨e1, e2⟩ | h2
    · exact C.bd f T' l (by rw [e1, e2]; exact h)
    · exact C.bd f T k h2.symm
  stable := fun T'' h1 h2 => stable_of' hS hx fun j hj => by
    rcases hS.ed_pair hx hxe hj with ⟨e, -⟩ | h3
    exacts [h1 e, h2 (h3.unique h).1]
  together := fun T'' h1 h2 => by
    rcases stable_of hS (T := T'') hx fun j hj => by
        rcases hS.ed_pair hx hxe hj with ⟨e, -⟩ | h3
        exacts [h1 e, h2 (h3.unique h).1] with h3 | h3
    · have e := hS.ht_opp h hxe
      rcases lt_or_gt_of_ne (hS.ht_ne h1.symm (hS.ed_subset hxe) h3) with h4 | h4
      · exact Or.inr ⟨lt_of_ht hS h4, lt_of_ht hS (e ▸ h4)⟩
      · exact Or.inl ⟨lt_of_ht hS h4, lt_of_ht hS (e ▸ h4)⟩
    · exact Or.inl ⟨(lt_of_away hS h3).1, (lt_of_away hS h3).1⟩
  pair := by
    have n1 := hS.near_edge hxe
    have n2 := hS.near_edge (T := T') (k := l) (x := x) (by rw [h.ed_eq]; exact hxe)
    have a1 := hS.ar_ne T
    have a2 := hS.ar_ne T'
    have hs : ∀ y, side (S.P (S.tri T' l)) (S.P (S.tri T' (l + 1))) y = -side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) y := fun y => by
      rw [h.1, h.2]; unfold side; ring
    have hW : ∀ y ∈ Ws S, side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) y ≠ 0 := fun y hy => hy _ _ (S.tri_ne T k)
    change ((if 0 < S.ar T then (1 : ℤ) else -1) = (if 0 < S.ar T' then 1 else -1) ∧ _) ∨
      ((if 0 < S.ar T' then (1 : ℤ) else -1) = -(if 0 < S.ar T then 1 else -1) ∧ _)
    rcases lt_or_gt_of_ne a1 with b1 | b1 <;> rcases lt_or_gt_of_ne a2 with b2 | b2 <;>
      simp only [b1, b2, not_lt.2 b1.le, not_lt.2 b2.le, if_true, if_false]
    · refine Or.inl ⟨trivial, ?_⟩
      refine Around.mono (Around.inter n1 n2) fun y ⟨h1, h2⟩ hy => ?_
      rw [mem_setOf_eq] at h1 h2
      change y ∈ S.Rg T ↔ y ∉ S.Rg T'
      rw [h1, h2, bary_eq_side, bary_eq_side, hs, div_pos_of_neg_iff b1, div_pos_of_neg_iff b2]
      have := hW y hy
      constructor
      · intro h; linarith
      · intro h; exact lt_of_le_of_ne (by linarith) this
    · refine Or.inr ⟨by norm_num, ?_⟩
      refine Around.mono (Around.inter n1 n2) fun y ⟨h1, h2⟩ hy => ?_
      rw [mem_setOf_eq] at h1 h2
      change y ∈ S.Rg T ↔ y ∈ S.Rg T'
      rw [h1, h2, bary_eq_side, bary_eq_side, hs, div_pos_of_neg_iff b1, div_pos_iff_of_pos_right b2]
      constructor <;> intro h <;> linarith
    · refine Or.inr ⟨by norm_num, ?_⟩
      refine Around.mono (Around.inter n1 n2) fun y ⟨h1, h2⟩ hy => ?_
      rw [mem_setOf_eq] at h1 h2
      change y ∈ S.Rg T ↔ y ∈ S.Rg T'
      rw [h1, h2, bary_eq_side, bary_eq_side, hs, div_pos_iff_of_pos_right b1, div_pos_of_neg_iff b2]
      constructor <;> intro h <;> linarith
    · refine Or.inl ⟨trivial, ?_⟩
      refine Around.mono (Around.inter n1 n2) fun y ⟨h1, h2⟩ hy => ?_
      rw [mem_setOf_eq] at h1 h2
      change y ∈ S.Rg T ↔ y ∉ S.Rg T'
      rw [h1, h2, bary_eq_side, bary_eq_side, hs, div_pos_iff_of_pos_right b1, div_pos_iff_of_pos_right b2]
      have := hW y hy
      constructor
      · intro h; linarith
      · intro h; exact lt_of_le_of_ne (by linarith) this.symm

/-- **At a strand.** -/
theorem boundary {f : Φ} {x : ℝ × ℝ} (hx : x ∉ S.Zs) (hxf : x ∈ openSegment ℝ (C.t f) (C.h f)) :
    (C.sheets hS).Boundary x (C.tr f) f := by
  have hxe := C.mem_ed_of_open hxf
  have hxs := openSegment_subset_segment ℝ _ _ hxf
  have off : ∀ T, T ≠ C.tr f → ∀ j, x ∉ S.ed T j := fun T hT j hj => by
    rcases hS.ed_pair hx hxe hj with ⟨e, -⟩ | h3
    exacts [hT e, C.bd f _ _ h3]
  refine ⟨hxf, fun T hT => stable_of' hS hx (off T hT), ?_, ?_, fun T hT => ?_⟩
  · refine Around.mono (hS.near_edge hxe) fun y h1 hy => ?_
    rw [mem_setOf_eq] at h1
    change y ∈ S.Rg _ ↔ 0 < (((if 0 < S.ar (C.tr f) then 1 else -1 : ℤ)) : ℝ) * side (C.t f) (C.h f) y
    unfold t h
    rw [h1, bary_eq_side, side_ln]
    have := sub_pos.2 (C.lt f)
    rcases lt_or_gt_of_ne (hS.ar_ne (C.tr f)) with b | b
    · rw [if_neg (not_lt.2 b.le), div_pos_of_neg_iff b]
      push_cast
      rw [neg_one_mul, neg_pos, ← neg_pos, ← neg_pos (a := (C.β f - C.α f) * _), ← mul_neg, mul_pos_iff_of_pos_left this]
    · rw [if_pos b, div_pos_iff_of_pos_right b]
      push_cast
      rw [one_mul, mul_pos_iff_of_pos_left this]
  · change C.abv f (C.tr f) = false
    refine Bool.eq_false_iff.2 fun h => ?_
    obtain ⟨p, h1, h2, -⟩ := (C.abv_def f _).1 h
    exact (C.mem_Rc hS h1).2 h2
  · change (C.abv f T = true ∧ _) ∨ (C.abv f T = false ∧ _)
    rcases stable_of hS hx (off T hT) with h | h
    · have h1 := C.abv_iff hS hxs h
      rcases lt_or_gt_of_ne (hS.ht_ne hT.symm (hS.ed_subset hxe) h) with h2 | h2
      · exact Or.inr ⟨by rw [← Bool.not_eq_true, h1]; exact h2.not_gt, lt_of_ht hS h2⟩
      · exact Or.inl ⟨h1.2 h2, lt_of_ht hS h2⟩
    · cases C.abv f T
      · exact Or.inr ⟨rfl, (lt_of_away hS h).2⟩
      · exact Or.inl ⟨rfl, (lt_of_away hS h).1⟩

/-- **Each point apart from finitely many ones** lies on no edge, or on one interior edge, or on one strand. -/
theorem pic {x : ℝ × ℝ} (hx : x ∉ (C.sheets hS).Z) : (C.sheets hS).Ordered x ∧ ((C.sheets hS).Regular x ∨
    (∃ T₀ T₁, (C.sheets hS).Interior x T₀ T₁) ∨ ∃ T₀ f, (C.sheets hS).Boundary x T₀ f) := by
  obtain ⟨h1, h2, h3⟩ := sheets_Z hS hx
  refine ⟨ordered hS h1, ?_⟩
  by_cases h : ∃ T k, x ∈ S.ed T k
  · right
    obtain ⟨T, k, hk⟩ := h
    by_cases hb : S.Bd T k
    · right
      obtain ⟨f, rfl, rfl, hf⟩ := C.cover T k hb x hk
      exact ⟨_, f, boundary hS h1 (mem_openSegment_of_ne_left_right (h2 f).symm (h3 f).symm hf)⟩
    · left
      unfold Bd at hb
      push_neg at hb
      obtain ⟨T', l, ho⟩ := hb
      obtain ⟨e, ⟨e1, e2⟩ | ⟨e1, e2⟩⟩ := exists_IE ho
      · exact ⟨T, T', interior hS ho h1 hk ⟨e, by rw [e1]; exact hk, by rw [e1], e2.symm⟩⟩
      · have hk' : x ∈ S.ed T' l := by rw [ho.ed_eq]; exact hk
        exact ⟨T', T, interior hS ho.symm h1 hk' ⟨e, by rw [e1]; exact hk', by rw [e1], e2.symm⟩⟩
  · left
    push_neg at h
    exact ⟨fun T => stable_of' hS h1 (h T), fun f hf => h _ _ (C.mem_ed hf fun v e => h1 (e ▸ hS.P_mem_Zs v))⟩

end Cut

end SeifertSurface

end QOU.MathlibExt.PL
