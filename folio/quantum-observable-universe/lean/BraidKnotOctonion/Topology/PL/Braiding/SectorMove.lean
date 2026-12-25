-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorSplit

set_option autoImplicit false

/-!
# Moving one vertex between two sectors

Two sectors share a half-plane: the first runs from `A` to `B`, the second from `B` to `C`. Move
the point of one strand `p` on the shared half-plane along a segment, `B s = (1 - s) B₀ + s B₁`,
with no two strands ever at one point (`Move`). Both sectors then move one strand (`Move.mva`,
`Move.mvb`).

At a wall `z`, the swaps of the two sectors split by meeting places. Those met inside a sector are
crossed by `group_cross`. Those met at the shared half-plane are the **tie**: strand `p` passes the
first coordinate of one strand `q` there, at `z`. On one side of `z` the pair swaps at the end of
the first sector, on the other at the start of the second (it passes through), with the same
letter; or it swaps in both sectors on one side and in neither on the other, and the two letters
cancel (`tie_cross`).

## What is a DEFINITION here

* `Sec.Bs` — the moving half-plane; `Sec.Move` — a move of one vertex.

## What is a THEOREM here

* `Sec.Move.mva`, `Sec.Move.mvb` — both sectors move one strand.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Filter Topology Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

/-- **The moving half-plane.** -/
def Bs (B₀ B₁ : Fin (m + 1) → 𝕜 × 𝕜) (s : 𝕜) : Fin (m + 1) → 𝕜 × 𝕜 :=
  fun q => (1 - s) • B₀ q + s • B₁ q

/-- **A move of one vertex** `p` of the half-plane shared by the sectors `A → B` and `B → C`. -/
structure Move (A C B₀ B₁ : Fin (m + 1) → 𝕜 × 𝕜) (p : Fin (m + 1)) : Prop where
  fix : ∀ q, q ≠ p → B₁ q = B₀ q
  ga0 : Gen A B₀
  gb0 : Gen B₀ C
  ga1 : Gen A B₁
  gb1 : Gen B₁ C
  cola : ∀ s ∈ Icc (0 : 𝕜) 1, ∀ t ∈ Icc (0 : 𝕜) 1, ∀ q r,
    pt A (Bs B₀ B₁ s) q t = pt A (Bs B₀ B₁ s) r t → q = r
  colb : ∀ s ∈ Icc (0 : 𝕜) 1, ∀ t ∈ Icc (0 : 𝕜) 1, ∀ q r,
    pt (Bs B₀ B₁ s) C q t = pt (Bs B₀ B₁ s) C r t → q = r

variable {A C B₀ B₁ : Fin (m + 1) → 𝕜 × 𝕜} {p : Fin (m + 1)}

lemma Bs_zero : Bs B₀ B₁ 0 = B₀ := by funext q; simp [Bs]

lemma Bs_one : Bs B₀ B₁ 1 = B₁ := by funext q; simp [Bs]

lemma Bs_fix (h : Move A C B₀ B₁ p) (s : 𝕜) {q : Fin (m + 1)} (hq : q ≠ p) :
    Bs B₀ B₁ s q = B₀ q := by
  simp only [Bs, h.fix q hq, ← add_smul, sub_add_cancel, one_smul]

lemma dd_Bs (s : 𝕜) (x : Pr m) : dd (Bs B₀ B₁ s) x = (1 - s) * dd B₀ x + s * dd B₁ x := by
  simp only [dd, Bs, Prod.fst_add, Prod.smul_fst, smul_eq_mul]; ring

variable [TopologicalSpace 𝕜] [OrderTopology 𝕜]

lemma cont_Bs (q : Fin (m + 1)) (z : 𝕜) : ContinuousAt (fun s => Bs B₀ B₁ s q) z := by
  unfold Bs; fun_prop

/-- **The first sector moves one strand.** -/
lemma Move.mva (h : Move A C B₀ B₁ p) : Mv (fun _ => A) (Bs B₀ B₁) p where
  cA _ _ := continuousAt_const
  cB q := cont_Bs q
  fixA _ _ _ := rfl
  fixB s q hq := by rw [Bs_fix h s hq, Bs_fix h 0 hq]
  endfix := Or.inl fun _ => rfl
  aff s x y := by simp only [pq, dd_Bs, Bs_zero, Bs_one]; ring
  gen0 := by rw [Bs_zero]; exact h.ga0
  col := h.cola

/-- **The second sector moves one strand.** -/
lemma Move.mvb (h : Move A C B₀ B₁ p) : Mv (Bs B₀ B₁) (fun _ => C) p where
  cA q := cont_Bs q
  cB _ _ := continuousAt_const
  fixA s q hq := by rw [Bs_fix h s hq, Bs_fix h 0 hq]
  fixB _ _ _ := rfl
  endfix := Or.inr fun _ => rfl
  aff s x y := by simp only [pq, dd_Bs, Bs_zero, Bs_one]; ring
  gen0 := by rw [Bs_zero]; exact h.gb0
  col := h.colb

lemma dd_swap (D : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : dd D x.swap = - dd D x := by
  simp only [dd, Prod.fst_swap, Prod.snd_swap]; ring

/-- The moving difference at the tie changes sign at `z`. -/
lemma tie_flip {z : 𝕜} {x : Pr m} (hz : dd (Bs B₀ B₁ z) x = 0) (s : 𝕜) :
    dd (Bs B₀ B₁ s) x * z = dd B₀ x * (z - s) := by
  have e1 := dd_Bs (B₀ := B₀) (B₁ := B₁) s x
  have e2 := dd_Bs (B₀ := B₀) (B₁ := B₁) z x
  rw [hz] at e2
  rw [e1]; linear_combination (-s) * e2

/-- **The tie, on the two sides of a wall**: the swaps met at the shared half-plane read the same
letter (passing through), or a pair of letters that cancel on one side and nothing on the
other. -/
theorem tie_cross (h : Move A C B₀ B₁ p) {z : 𝕜} (hz0 : 0 < z) (hz1 : z < 1) :
    ∀ᶠ x in 𝓝[<] z, ∀ᶠ y in 𝓝[>] z, ∀ la lb la' lb' : List (Pr m),
      IsEv A (Bs B₀ B₁ x) la → IsEv (Bs B₀ B₁ x) C lb →
      IsEv A (Bs B₀ B₁ y) la' → IsEv (Bs B₀ B₁ y) C lb' →
      WordRel ((la.filter fun g => mt A (Bs B₀ B₁ z) g = 1).filterMap (ltr A (Bs B₀ B₁ x)) ++
          (lb.filter fun g => mt (Bs B₀ B₁ z) C g = 0).filterMap (ltr (Bs B₀ B₁ x) C))
        ((la'.filter fun g => mt A (Bs B₀ B₁ z) g = 1).filterMap (ltr A (Bs B₀ B₁ y)) ++
          (lb'.filter fun g => mt (Bs B₀ B₁ z) C g = 0).filterMap (ltr (Bs B₀ B₁ y) C)) := by
  set Bz := Bs B₀ B₁ z with hBz
  have ra := ev_rel h.mva z
  have rb := ev_rel h.mvb z
  -- a pair tied at the shared half-plane at `z`
  have tied : ∀ g : Pr m, g.1 ≠ g.2 → dd Bz g = 0 →
      ∃ q, q ≠ p ∧ (Bz q).1 = (Bz p).1 ∧ (g = (p, q) ∨ g = (q, p)) := by
    intro g hg hd
    unfold dd at hd
    by_cases h1 : g.1 = p
    · refine ⟨g.2, fun e => hg (h1.trans e.symm), by rw [← h1]; linarith, Or.inl ?_⟩
      exact Prod.ext h1 rfl
    by_cases h2 : g.2 = p
    · exact ⟨g.1, h1, by rw [← h2]; linarith, Or.inr (Prod.ext rfl h2)⟩
    exfalso
    rw [hBz, Bs_fix h z h1, Bs_fix h z h2] at hd
    exact h.ga0.startB _ _ hg hd
  -- the groups at the shared half-plane are swaps of tied pairs
  have memA : ∀ s, (∀ g, SW A (Bs B₀ B₁ s) g → Rel (fun _ => A) (Bs B₀ B₁) z g) →
      ∀ g, SW A (Bs B₀ B₁ s) g → mt A Bz g = 1 → 0 < dd A g ∧ dd Bz g = 0 := by
    intro s hs g hg hm
    rcases hs g hg with h' | h' | h'
    · exact absurd hm (mt_mem h').2.ne
    · exact h'
    · exfalso; exact hg.ne (by
        by_contra hn; exact h.ga0.startA _ _ hn h'.1)
  have memB : ∀ s, (∀ g, SW (Bs B₀ B₁ s) C g → Rel (Bs B₀ B₁) (fun _ => C) z g) →
      ∀ g, SW (Bs B₀ B₁ s) C g → mt Bz C g = 0 → dd Bz g = 0 ∧ dd C g < 0 := by
    intro s hs g hg hm
    rcases hs g hg with h' | h' | h'
    · exact absurd hm (mt_mem h').1.ne'
    · exfalso; exact hg.ne (by
        by_contra hn; exact h.gb0.startB _ _ hn h'.2)
    · exact h'
  by_cases ht : ∃ q, q ≠ p ∧ (Bz q).1 = (Bz p).1
  swap
  · -- no tie: the groups are empty
    push_neg at ht
    have noT : ∀ g : Pr m, g.1 ≠ g.2 → dd Bz g ≠ 0 := fun g hg hd => by
      obtain ⟨q, hq, hq', -⟩ := tied g hg hd; exact ht q hq hq'
    filter_upwards [nhdsWithin_le_nhds ra, nhdsWithin_le_nhds rb] with x hax hbx
    filter_upwards [nhdsWithin_le_nhds ra, nhdsWithin_le_nhds rb] with y hay hby
    intro la lb la' lb' hla hlb hla' hlb'
    have e1 : ∀ (s : 𝕜) (l : List (Pr m)), IsEv A (Bs B₀ B₁ s) l →
        (∀ g, SW A (Bs B₀ B₁ s) g → Rel (fun _ => A) (Bs B₀ B₁) z g) →
        l.filter (fun g => mt A Bz g = 1) = [] := by
      intro s l hl hs
      rw [List.filter_eq_nil_iff]
      intro g hg hm
      have hsw := (hl.2 g).1 hg
      exact noT g hsw.ne (memA s hs g hsw (by simpa using hm)).2
    have e2 : ∀ (s : 𝕜) (l : List (Pr m)), IsEv (Bs B₀ B₁ s) C l →
        (∀ g, SW (Bs B₀ B₁ s) C g → Rel (Bs B₀ B₁) (fun _ => C) z g) →
        l.filter (fun g => mt Bz C g = 0) = [] := by
      intro s l hl hs
      rw [List.filter_eq_nil_iff]
      intro g hg hm
      have hsw := (hl.2 g).1 hg
      exact noT g hsw.ne (memB s hs g hsw (by simpa using hm)).1
    rw [e1 x la hla hax, e2 x lb hlb hbx, e1 y la' hla' hay, e2 y lb' hlb' hby]
    exact WordRel.refl _
  obtain ⟨q, hqp, hq⟩ := ht
  have hpq : p ≠ q := Ne.symm hqp
  have uniq : ∀ r, r ≠ p → (Bz r).1 = (Bz p).1 → r = q := by
    intro r hr e
    by_contra hn
    have : (B₀ r).1 - (B₀ q).1 = 0 := by rw [← Bs_fix h z hr, ← Bs_fix h z hqp]; linarith
    exact h.ga0.startB _ _ hn this
  have hDz : dd Bz (p, q) = 0 := by simp only [dd]; linarith
  have tied' : ∀ g : Pr m, g.1 ≠ g.2 → dd Bz g = 0 → g = (p, q) ∨ g = (q, p) := by
    intro g hg hd
    obtain ⟨r, hr, hr', hg'⟩ := tied g hg hd
    rw [uniq r hr hr'] at hg'; exact hg'
  have hsw : ∀ D : Fin (m + 1) → 𝕜 × 𝕜, dd D ((q, p) : Pr m) = - dd D (p, q) := fun D =>
    dd_swap D (p, q)
  obtain ⟨e, he, hAe⟩ : ∃ e : Pr m, (e = (p, q) ∨ e = (q, p)) ∧ 0 < dd A e := by
    rcases lt_or_gt_of_ne (h.ga0.startA p q hpq) with o | o
    · exact ⟨(q, p), Or.inr rfl, by rw [hsw]; simp only [dd]; linarith⟩
    · exact ⟨(p, q), Or.inl rfl, o⟩
  obtain ⟨f, hf, hCf⟩ : ∃ f : Pr m, (f = (p, q) ∨ f = (q, p)) ∧ dd C f < 0 := by
    rcases lt_or_gt_of_ne (h.gb0.startB p q hpq) with o | o
    · exact ⟨(p, q), Or.inl rfl, o⟩
    · exact ⟨(q, p), Or.inr rfl, by rw [hsw]; simp only [dd]; linarith⟩
  have hz01 : z ∈ Icc (0 : 𝕜) 1 := ⟨hz0.le, hz1.le⟩
  have hBe : dd Bz e = 0 := by rcases he with rfl | rfl <;> simp [hDz, hsw]
  have hBf : dd Bz f = 0 := by rcases hf with rfl | rfl <;> simp [hDz, hsw]
  have he12 : e.1 ≠ e.2 := by rcases he with rfl | rfl <;> simp [hpq, hqp]
  have hf12 : f.1 ≠ f.2 := by rcases hf with rfl | rfl <;> simp [hpq, hqp]
  set He := (Bz e.1).2 - (Bz e.2).2 with hHe
  set Hf := (Bz f.1).2 - (Bz f.2).2 with hHf
  have hHe0 : He ≠ 0 := by
    intro e0
    refine he12 (h.cola z hz01 1 ⟨zero_le_one, le_rfl⟩ _ _ ?_)
    simp only [pt, sub_self, zero_smul, one_smul, zero_add]
    exact Prod.ext (by simp only [dd] at hBe; linarith) (by linarith)
  have hHf0 : Hf ≠ 0 := by
    intro e0
    refine hf12 (h.colb z hz01 0 ⟨le_rfl, zero_le_one⟩ _ _ ?_)
    simp only [pt, sub_zero, one_smul, zero_smul, add_zero]
    exact Prod.ext (by simp only [dd] at hBf; linarith) (by linarith)
  -- the groups at the shared half-plane, on one side
  have gA : ∀ s, (∀ g, SW A (Bs B₀ B₁ s) g → Rel (fun _ => A) (Bs B₀ B₁) z g) →
      ∀ l, IsEv A (Bs B₀ B₁ s) l →
        l.filter (fun g => mt A Bz g = 1) = if dd (Bs B₀ B₁ s) e < 0 then [e] else [] := by
    intro s hs l hl
    have mem : ∀ g, g ∈ l.filter (fun g => mt A Bz g = 1) ↔ g = e ∧ dd (Bs B₀ B₁ s) e < 0 := by
      intro g
      rw [List.mem_filter, hl.2 g, decide_eq_true_iff]
      constructor
      · rintro ⟨hg, hm⟩
        obtain ⟨h1, h2⟩ := memA s hs g hg hm
        have hge : g = e := by
          rcases tied' g hg.ne h2 with rfl | rfl <;> rcases he with rfl | rfl
          · rfl
          · rw [hsw] at hAe; linarith
          · rw [hsw] at h1; linarith
          · rfl
        subst hge; exact ⟨rfl, hg.2⟩
      · rintro ⟨rfl, hd⟩
        exact ⟨⟨hAe, hd⟩, by unfold mt; rw [hBe, sub_zero, div_self hAe.ne']⟩
    split_ifs with hd
    · exact AngRead.eq_of_pairwise_key (mt A (Bs B₀ B₁ s)) (hl.1.sublist List.filter_sublist)
        (List.pairwise_singleton _ _) fun g => by rw [mem g]; simp [hd]
    · rw [List.eq_nil_iff_forall_not_mem]; intro g hg; exact hd ((mem g).1 hg).2
  have gB : ∀ s, (∀ g, SW (Bs B₀ B₁ s) C g → Rel (Bs B₀ B₁) (fun _ => C) z g) →
      ∀ l, IsEv (Bs B₀ B₁ s) C l →
        l.filter (fun g => mt Bz C g = 0) = if 0 < dd (Bs B₀ B₁ s) f then [f] else [] := by
    intro s hs l hl
    have mem : ∀ g, g ∈ l.filter (fun g => mt Bz C g = 0) ↔ g = f ∧ 0 < dd (Bs B₀ B₁ s) f := by
      intro g
      rw [List.mem_filter, hl.2 g, decide_eq_true_iff]
      constructor
      · rintro ⟨hg, hm⟩
        obtain ⟨h1, h2⟩ := memB s hs g hg hm
        have hgf : g = f := by
          rcases tied' g hg.ne h1 with rfl | rfl <;> rcases hf with rfl | rfl
          · rfl
          · rw [hsw] at hCf; linarith
          · rw [hsw] at h2; linarith
          · rfl
        subst hgf; exact ⟨rfl, hg.1⟩
      · rintro ⟨rfl, hd⟩
        exact ⟨⟨hd, hCf⟩, by unfold mt; rw [hBf, zero_div]⟩
    split_ifs with hd
    · exact AngRead.eq_of_pairwise_key (mt (Bs B₀ B₁ s) C) (hl.1.sublist List.filter_sublist)
        (List.pairwise_singleton _ _) fun g => by rw [mem g]; simp [hd]
    · rw [List.eq_nil_iff_forall_not_mem]; intro g hg; exact hd ((mem g).1 hg).2
  obtain ⟨hAc, hBc⟩ := h.mva.cAt z
  obtain ⟨hAc', hBc'⟩ := h.mvb.cAt z
  set R := rkF A Bz e with hR
  have hq2 : (Bz e.2).1 = (Bz p).1 := by rcases he with rfl | rfl <;> simp [hq]
  have hf2 : (Bz f.2).1 = (Bz p).1 := by rcases hf with rfl | rfl <;> simp [hq]
  have dBz : ∀ r, dd Bz (r, e.2) = dd Bz (r, f.2) := fun r => by
    simp only [dd]; rw [hq2, hf2]
  have pqA : ∀ r, pq A Bz e (r, e.2) = dd A e * dd Bz (r, e.2) := fun r => by
    simp only [pq, hBe, zero_mul, sub_zero]
  have pqB : ∀ r, pq Bz C f (r, f.2) = - dd C f * dd Bz (r, f.2) := fun r => by
    simp only [pq, hBf, zero_mul, zero_sub]; ring
  have hRR : rkF Bz C f = R := by
    rw [hR]; unfold rkF; congr 1; ext r
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, pqA, pqB, dBz]
    constructor <;> intro hh
    · exact mul_pos hAe ((pos_iff_pos_of_mul_pos hh).1 (by linarith))
    · exact mul_pos (by linarith) ((pos_iff_pos_of_mul_pos hh).1 hAe)
  -- the strands at the point of the tie are `p` and `q`
  have at2 : ∀ r, (Bz r).1 = (Bz p).1 → r = p ∨ r = q := fun r hr => by
    by_cases hrp : r = p
    · exact Or.inl hrp
    · exact Or.inr (uniq r hrp hr)
  have inE : ∀ r, r = p ∨ r = q → r = e.1 ∨ r = e.2 := by
    rintro r (rfl | rfl) <;> rcases he with rfl | rfl <;> simp
  have inF : ∀ r, r = p ∨ r = q → r = f.1 ∨ r = f.2 := by
    rintro r (rfl | rfl) <;> rcases hf with rfl | rfl <;> simp
  have emptyA : ∀ s, (univ.filter fun r => pq A Bz e (r, e.2) = 0 ∧
      0 < pq A (Bs B₀ B₁ s) e (r, e.2)).card = 0 := by
    intro s; rw [card_eq_zero, filter_eq_empty_iff]; intro r _ hr
    rw [pqA] at hr
    have h0 : dd Bz (r, e.2) = 0 := (mul_eq_zero.1 hr.1).resolve_left hAe.ne'
    have hr2 : (Bz r).1 = (Bz p).1 := by simp only [dd] at h0; linarith
    rw [pq_snd (A := A) (B := Bs B₀ B₁ s) e r (inE r (at2 r hr2))] at hr
    exact lt_irrefl _ hr.2
  have emptyB : ∀ s, (univ.filter fun r => pq Bz C f (r, f.2) = 0 ∧
      0 < pq (Bs B₀ B₁ s) C f (r, f.2)).card = 0 := by
    intro s; rw [card_eq_zero, filter_eq_empty_iff]; intro r _ hr
    rw [pqB] at hr
    have h0 : dd Bz (r, f.2) = 0 := (mul_eq_zero.1 hr.1).resolve_left (by linarith)
    have hr2 : (Bz r).1 = (Bz p).1 := by simp only [dd] at h0; linarith
    rw [pq_snd (A := Bs B₀ B₁ s) (B := C) f r (inF r (at2 r hr2))] at hr
    exact lt_irrefl _ hr.2
  have rA : ∀ᶠ s in 𝓝 z, rkF A (Bs B₀ B₁ s) e = R := by
    filter_upwards [ev_rkF (A := fun _ => A) (B := Bs B₀ B₁) hAc hBc e] with s hs
    simp only [← hBz] at hs
    rw [hs, emptyA s, add_zero]; rfl
  have rB : ∀ᶠ s in 𝓝 z, rkF (Bs B₀ B₁ s) C f = R := by
    filter_upwards [ev_rkF (A := Bs B₀ B₁) (B := fun _ => C) hAc' hBc' f] with s hs
    simp only [← hBz] at hs
    rw [hs, emptyB s, add_zero]; exact hRR
  have detA : det2 ((A e.1).1 - (A e.2).1, (A e.1).2 - (A e.2).2)
      ((Bz e.1).1 - (Bz e.2).1, (Bz e.1).2 - (Bz e.2).2) = dd A e * He := by
    have : (Bz e.1).1 - (Bz e.2).1 = 0 := hBe
    simp only [det2, this, mul_zero, sub_zero]; rfl
  have detB : det2 ((Bz f.1).1 - (Bz f.2).1, (Bz f.1).2 - (Bz f.2).2)
      ((C f.1).1 - (C f.2).1, (C f.1).2 - (C f.2).2) = - (Hf * dd C f) := by
    have : (Bz f.1).1 - (Bz f.2).1 = 0 := hBf
    simp only [det2, this, zero_mul, zero_sub]; rfl
  have oA : ∀ᶠ s in 𝓝 z, ov A (Bs B₀ B₁ s) e = decide (0 < He) := by
    have hdet : det2 ((A e.1).1 - (A e.2).1, (A e.1).2 - (A e.2).2)
        ((Bz e.1).1 - (Bz e.2).1, (Bz e.1).2 - (Bz e.2).2) ≠ 0 := by
      rw [detA]; exact mul_ne_zero hAe.ne' hHe0
    filter_upwards [ev_ov (A := fun _ => A) (B := Bs B₀ B₁) hAc hBc hdet] with s hs
    simp only [← hBz] at hs
    rw [hs]; unfold ov; rw [detA, decide_eq_decide]
    exact ⟨fun hh => (pos_iff_pos_of_mul_pos hh).1 hAe, fun hh => mul_pos hAe hh⟩
  have oB : ∀ᶠ s in 𝓝 z, ov (Bs B₀ B₁ s) C f = decide (0 < Hf) := by
    have hdet : det2 ((Bz f.1).1 - (Bz f.2).1, (Bz f.1).2 - (Bz f.2).2)
        ((C f.1).1 - (C f.2).1, (C f.1).2 - (C f.2).2) ≠ 0 := by
      rw [detB]; exact neg_ne_zero.2 (mul_ne_zero hHf0 hCf.ne)
    filter_upwards [ev_ov (A := Bs B₀ B₁) (B := fun _ => C) hAc' hBc' hdet] with s hs
    simp only [← hBz] at hs
    rw [hs]; unfold ov; rw [detB, decide_eq_decide]
    constructor
    · intro hh; by_contra hn; push_neg at hn; nlinarith
    · intro hh; nlinarith
  have hRm : R < m := by
    have hsub : (univ.filter fun r => 0 < pq A Bz e (r, e.2)) ⊆ (univ.erase e.1).erase e.2 := by
      intro r hr
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
      simp only [Finset.mem_erase, Finset.mem_univ, and_true]
      refine ⟨fun h' => ?_, fun h' => ?_⟩
      · rw [h', pqA] at hr; simp [dd] at hr
      · rw [h', pqA, show ((e.1, e.2) : Pr m) = e from rfl, hBe, mul_zero] at hr
        exact lt_irrefl _ hr
    have hc := Finset.card_le_card hsub
    rw [card_erase_of_mem (by simp [Ne.symm he12]), card_erase_of_mem (Finset.mem_univ _),
      card_univ, Fintype.card_fin] at hc
    have hc' : R ≤ m + 1 - 1 - 1 := hc
    have := e.1.isLt; have := e.2.isLt
    have : e.1.val ≠ e.2.val := fun h' => he12 (Fin.ext h')
    omega
  have fl := tie_flip (B₀ := B₀) (B₁ := B₁) hBe
  have hB0e : dd B₀ e ≠ 0 := h.ga0.startB _ _ he12
  filter_upwards [nhdsWithin_le_nhds ra, nhdsWithin_le_nhds rb, nhdsWithin_le_nhds rA,
    nhdsWithin_le_nhds rB, nhdsWithin_le_nhds oA, nhdsWithin_le_nhds oB, self_mem_nhdsWithin]
    with x hax hbx rax rbx oax obx (hxz : x < z)
  filter_upwards [nhdsWithin_le_nhds ra, nhdsWithin_le_nhds rb, nhdsWithin_le_nhds rA,
    nhdsWithin_le_nhds rB, nhdsWithin_le_nhds oA, nhdsWithin_le_nhds oB, self_mem_nhdsWithin]
    with y hay hby ray rby oay oby (hzy : z < y)
  intro la lb la' lb' hla hlb hla' hlb'
  rw [gA x hax la hla, gB x hbx lb hlb, gA y hay la' hla', gB y hby lb' hlb']
  have wA : ∀ s, rkF A (Bs B₀ B₁ s) e = R → ov A (Bs B₀ B₁ s) e = decide (0 < He) →
      (if dd (Bs B₀ B₁ s) e < 0 then [e] else []).filterMap (ltr A (Bs B₀ B₁ s)) =
        if dd (Bs B₀ B₁ s) e < 0 then [((⟨R, hRm⟩ : Fin m), decide (0 < He))] else [] := by
    intro s r o; split_ifs with hd
    · simp only [List.filterMap_cons, List.filterMap_nil, ltr_eq_of ⟨hAe, hd⟩ r o hRm]
    · rfl
  have wB : ∀ s, rkF (Bs B₀ B₁ s) C f = R → ov (Bs B₀ B₁ s) C f = decide (0 < Hf) →
      (if 0 < dd (Bs B₀ B₁ s) f then [f] else []).filterMap (ltr (Bs B₀ B₁ s) C) =
        if 0 < dd (Bs B₀ B₁ s) f then [((⟨R, hRm⟩ : Fin m), decide (0 < Hf))] else [] := by
    intro s r o; split_ifs with hd
    · simp only [List.filterMap_cons, List.filterMap_nil, ltr_eq_of ⟨hd, hCf⟩ r o hRm]
    · rfl
  rw [wA x rax oax, wB x rbx obx, wA y ray oay, wB y rby oby]
  have sN : ∀ s, dd B₀ e * (z - s) < 0 → dd (Bs B₀ B₁ s) e < 0 := fun s hs =>
    lt_of_mul_lt_mul_right (by rw [fl s, zero_mul]; exact hs) hz0.le
  have sP : ∀ s, 0 < dd B₀ e * (z - s) → 0 < dd (Bs B₀ B₁ s) e := fun s hs =>
    lt_of_mul_lt_mul_right (by rw [fl s, zero_mul]; exact hs) hz0.le
  have opp : (dd (Bs B₀ B₁ x) e < 0 ∧ 0 < dd (Bs B₀ B₁ y) e) ∨
      (0 < dd (Bs B₀ B₁ x) e ∧ dd (Bs B₀ B₁ y) e < 0) := by
    rcases lt_or_gt_of_ne hB0e with o | o
    · exact Or.inl ⟨sN x (mul_neg_of_neg_of_pos o (sub_pos.2 hxz)),
        sP y (mul_pos_of_neg_of_neg o (sub_neg.2 hzy))⟩
    · exact Or.inr ⟨sP x (mul_pos o (sub_pos.2 hxz)),
        sN y (mul_neg_of_pos_of_neg o (sub_neg.2 hzy))⟩
  have hfe : f = e ∨ f = e.swap := by
    rcases he with rfl | rfl <;> rcases hf with rfl | rfl <;> simp
  rcases hfe with rfl | rfl
  · -- the pair passes through
    rcases opp with ⟨o1, o2⟩ | ⟨o1, o2⟩
    · simp only [if_pos o1, if_neg (not_lt.2 o1.le), if_neg (not_lt.2 o2.le), if_pos o2,
        List.append_nil, List.nil_append]
      exact WordRel.refl _
    · simp only [if_pos o1, if_neg (not_lt.2 o1.le), if_neg (not_lt.2 o2.le), if_pos o2,
        List.append_nil, List.nil_append]
      exact WordRel.refl _
  · -- a pair that cancels
    have hHf' : Hf = - He := by simp only [hHf, hHe, Prod.fst_swap, Prod.snd_swap]; ring
    have hneg : decide (0 < Hf) = !decide (0 < He) := by
      rw [hHf']
      rcases lt_or_gt_of_ne hHe0 with o | o
      · rw [decide_eq_true (neg_pos.2 o), decide_eq_false (not_lt.2 o.le)]; rfl
      · rw [decide_eq_false (not_lt.2 (neg_nonpos.2 o.le)), decide_eq_true o]; rfl
    simp only [dd_swap, neg_pos, hneg]
    have hc : ∀ b : Bool, WordRel [((⟨R, hRm⟩ : Fin m), b), (⟨R, hRm⟩, !b)] [] := fun b =>
      Relation.EqvGen.rel _ _ (WordStep.cancel [] [] (⟨R, hRm⟩ : Fin m) b)
    rcases opp with ⟨o1, o2⟩ | ⟨o1, o2⟩
    · simp only [if_pos o1, if_neg (not_lt.2 o2.le), List.append_nil, List.singleton_append]
      exact hc _
    · simp only [if_neg (not_lt.2 o1.le), if_pos o2, List.append_nil, List.singleton_append]
      exact (hc _).symm

end Sec

end QOU.MathlibExt.PL
