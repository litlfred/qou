/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordCross
import QOU.BraidsAndKnots.GenBraid.WordSkew

set_option autoImplicit false

/-!
# Reading a straight piece on which one strand moves

On a straight piece from `C` to `C'` along which only one strand moves, the strand passes the
others one at a time in the projection `φ`. The ordered pairs `(p, q)` with `p` above `q` at `C`
and below at `C'` are the **crossings** of the piece (`cr`); the pair `x` meets at the time
`tm x`, where the affine difference `φ(p) - φ(q)` vanishes. Two crossings never meet at the same
time, because both involve the moving strand and the strands it meets are at distinct levels
(`tm_inj`).

Reading the piece (`read_piece`) is an induction on the number of crossings. With none, the
strands keep their order and the piece is read with no letter (`leq_del`). Otherwise cut the
piece at the first crossing time `u₁` and at a time `v` after it and before the next one; the
pieces `C → M → N` carry exactly the first crossing, so they are read as one letter
(`leq_cross`), and the piece `N → C'` has one crossing fewer.

## What is a DEFINITION here

* `GenBraid.pd` — the difference of the projections of a pair.
* `GenBraid.cr` — the crossings of a piece.
* `GenBraid.tm` — the time of a crossing.

## What is a THEOREM here

* `GenBraid.tm_inj` — two crossings meet at distinct times.
* `GenBraid.read_piece` — **reading a piece on which one strand moves.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl mid)
open QOU.BraidKnot QOU.Knot.BraidClosure

namespace GenBraid

variable {n : ℕ}

/-! ## 1. Crossings of a piece and their times -/

lemma phi_lerp (ε u : ℝ) (v w : ℝ × ℝ) :
    phi ε ((1 - u) • v + u • w) = (1 - u) * phi ε v + u * phi ε w := by
  simp only [phi, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- The difference of the projections of a pair. -/
def pd (ε : ℝ) (X : Cfg n) (x : Fin n × Fin n) : ℝ := phi ε (X x.1) - phi ε (X x.2)

lemma dd_lerp (ε u : ℝ) (C C' : Cfg n) (x : Fin n × Fin n) :
    pd ε ((1 - u) • C + u • C') x = (1 - u) * pd ε C x + u * pd ε C' x := by
  simp only [pd, Pi.add_apply, Pi.smul_apply, phi_lerp]; ring

lemma dd_swap (ε : ℝ) (X : Cfg n) (p q : Fin n) : pd ε X (q, p) = -pd ε X (p, q) := by
  simp only [pd]; ring

/-- The crossings of the piece from `C` to `C'`. -/
noncomputable def cr (ε : ℝ) (C C' : Cfg n) : Finset (Fin n × Fin n) :=
  Finset.univ.filter fun x => 0 < pd ε C x ∧ pd ε C' x < 0

lemma mem_cr {ε : ℝ} {C C' : Cfg n} {x : Fin n × Fin n} :
    x ∈ cr ε C C' ↔ 0 < pd ε C x ∧ pd ε C' x < 0 := by
  simp [cr]

/-- The time of a crossing. -/
noncomputable def tm (ε : ℝ) (C C' : Cfg n) (x : Fin n × Fin n) : ℝ :=
  pd ε C x / (pd ε C x - pd ε C' x)

lemma dd_tm {ε : ℝ} {C C' : Cfg n} {x : Fin n × Fin n} (hx : x ∈ cr ε C C') (u : ℝ) :
    pd ε ((1 - u) • C + u • C') x = (pd ε C x - pd ε C' x) * (tm ε C C' x - u) := by
  obtain ⟨h0, h1⟩ := mem_cr.1 hx
  have hne : pd ε C x - pd ε C' x ≠ 0 := by linarith
  rw [dd_lerp, mul_sub, tm, mul_comm (pd ε C x - pd ε C' x), div_mul_cancel₀ _ hne]; ring

lemma tm_mem {ε : ℝ} {C C' : Cfg n} {x : Fin n × Fin n} (hx : x ∈ cr ε C C') :
    0 < tm ε C C' x ∧ tm ε C C' x < 1 := by
  obtain ⟨h0, h1⟩ := mem_cr.1 hx
  exact ⟨div_pos h0 (by linarith), (div_lt_one (by linarith)).2 (by linarith)⟩

/-- A pair above at `C` is still above before its crossing time. -/
lemma pos_before {ε : ℝ} {C C' : Cfg n} {x : Fin n × Fin n} (h0 : 0 < pd ε C x) {u : ℝ}
    (hu0 : 0 ≤ u) (hu1 : u < 1) (hcr : x ∈ cr ε C C' → u < tm ε C C' x) :
    0 < pd ε ((1 - u) • C + u • C') x := by
  by_cases h1 : pd ε C' x < 0
  · have hx : x ∈ cr ε C C' := mem_cr.2 ⟨h0, h1⟩
    rw [dd_tm hx]
    exact mul_pos (by linarith) (by linarith [hcr hx])
  · push_neg at h1
    rw [dd_lerp]
    have := mul_pos (by linarith : (0 : ℝ) < 1 - u) h0
    have := mul_nonneg hu0 h1
    linarith

lemma lerp_apply_fix (u : ℝ) {C C' : Cfg n} {s : Fin n} (h : C s = C' s) :
    ((1 - u) • C + u • C') s = C s := by
  simp only [Pi.add_apply, Pi.smul_apply, ← h]
  rw [← add_smul, sub_add_cancel, one_smul]

lemma Move.fix {C C' : Cfg n} (hm : Move C C') {r : Fin n} (hr : C r ≠ C' r) {s : Fin n}
    (hs : s ≠ r) : C s = C' s :=
  (hm r s (Ne.symm hs)).resolve_left hr

/-- A crossing involves a moving strand. -/
lemma cr_moves {ε : ℝ} {C C' : Cfg n} {x : Fin n × Fin n} (hx : x ∈ cr ε C C') :
    C x.1 ≠ C' x.1 ∨ C x.2 ≠ C' x.2 := by
  by_contra h
  push_neg at h
  obtain ⟨h0, h1⟩ := mem_cr.1 hx
  simp only [pd, h.1, h.2] at h0
  simp only [pd] at h1
  linarith

lemma cr_ne {ε : ℝ} {C C' : Cfg n} {x : Fin n × Fin n} (hx : x ∈ cr ε C C') : x.1 ≠ x.2 := by
  intro h
  have := (mem_cr.1 hx).1
  simp [pd, h] at this

/-- **Two crossings meet at distinct times.** -/
theorem tm_inj {ε : ℝ} {C C' : Cfg n} (hC : Level ε C) (hm : Move C C') {x y : Fin n × Fin n}
    (hx : x ∈ cr ε C C') (hy : y ∈ cr ε C C') (he : tm ε C C' x = tm ε C C' y) : x = y := by
  set u := tm ε C C' x with hu
  set X : Cfg n := (1 - u) • C + u • C' with hX
  have zx : phi ε (X x.1) = phi ε (X x.2) := by
    have := dd_tm hx u; rw [sub_self, mul_zero] at this
    simp only [pd] at this; linarith
  have zy : phi ε (X y.1) = phi ε (X y.2) := by
    have := dd_tm hy u; rw [← he, sub_self, mul_zero] at this
    simp only [pd] at this; linarith
  -- the moving strand
  obtain ⟨r, hr, hrx⟩ : ∃ r, C r ≠ C' r ∧ (x.1 = r ∨ x.2 = r) := by
    rcases cr_moves hx with h | h
    · exact ⟨_, h, Or.inl rfl⟩
    · exact ⟨_, h, Or.inr rfl⟩
  have fixφ : ∀ s, s ≠ r → phi ε (X s) = phi ε (C s) := fun s hs => by
    rw [hX, lerp_apply_fix u (hm.fix hr hs)]
  have hry : y.1 = r ∨ y.2 = r := by
    by_contra h
    push_neg at h
    rcases cr_moves hy with h' | h'
    · exact h' (hm.fix hr h.1)
    · exact h' (hm.fix hr h.2)
  have hxn := cr_ne hx
  have hyn := cr_ne hy
  -- the strand met by the moving one
  have meet : ∀ s s', s ≠ r → s' ≠ r → phi ε (X r) = phi ε (X s) →
      phi ε (X r) = phi ε (X s') → s = s' := fun s s' hs hs' h1 h2 =>
    hC _ _ (by rw [← fixφ s hs, ← fixφ s' hs', ← h1, ← h2])
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  simp only at hrx hry hxn hyn zx zy
  have cx := (mem_cr.1 hx).1
  have cy := (mem_cr.1 hy).1
  simp only [pd] at cx cy
  rcases hrx with rfl | rfl <;> rcases hry with rfl | rfl
  · rw [meet x2 y2 (Ne.symm hxn) (Ne.symm hyn) zx zy]
  · have := meet x2 y1 (Ne.symm hxn) hyn zx zy.symm
    subst this; linarith
  · have := meet x1 y2 hxn (Ne.symm hyn) zx.symm zy
    subst this; linarith
  · rw [meet x1 y1 hxn hyn zx.symm zy.symm]

/-! ## 2. Reading the piece -/

lemma endPerm_append_single (w : BraidWord n) (c : BraidCrossing n) :
    GeomBraid.endPerm (w ++ [c]) = crossingSwap c * GeomBraid.endPerm w := by
  rw [GeomBraid.endPerm, List.length_append, List.length_singleton,
    GeomBraid.prefixPerm_append_add]
  simp [GeomBraid.prefixPerm]

lemma stdCfg_eq_sCfg {ε : ℝ} {σ : Equiv.Perm (Fin n)} {C : Cfg n} (h : ⇑σ = rkF ε C) :
    stdCfg σ = sCfg ε C := by
  funext p; simp only [stdCfg, sCfg]; rw [← h]

lemma Wl_cons_eq (ε : ℝ) (w : BraidWord n) {C : Cfg n} (h : ⇑(GeomBraid.endPerm w) = rkF ε C)
    (l : List (Cfg n)) : Wl ε w ++ l = WlI ε w ++ sCfg ε C :: l := by
  rw [Wl_eq, stdCfg_eq_sCfg h, List.append_assoc, List.singleton_append]

lemma move_lerp {C C' : Cfg n} (hm : Move C C') (v : ℝ) : Move ((1 - v) • C + v • C') C' := by
  intro p q hpq
  rcases hm p q hpq with h | h
  · left; rw [lerp_apply_fix v h, h]
  · right; rw [lerp_apply_fix v h, h]

/-- **Reading a piece on which one strand moves.** -/
theorem read_piece {ε : ℝ} (hε : |ε| ≤ 1 / 2) {σ : Equiv.Perm (Fin n)} {C' : Cfg n}
    (hC' : Level ε C') (rest : List (Cfg n)) :
    ∀ k (C : Cfg n) (w : BraidWord n), (cr ε C C').card = k → Level ε C → Move C C' →
      ⇑(GeomBraid.endPerm w) = rkF ε C → Adm σ (Wl ε w ++ C :: C' :: rest) →
      ∃ w' : BraidWord n, LEq σ (Wl ε w ++ C :: C' :: rest) (Wl ε w' ++ C' :: rest) ∧
        ⇑(GeomBraid.endPerm w') = rkF ε C' := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro C w hk hC hm hw h
  rcases (cr ε C C').eq_empty_or_nonempty with hcr | hcr
  · -- no crossing
    have hord : ∀ p q, phi ε (C p) < phi ε (C q) → phi ε (C' p) < phi ε (C' q) := by
      intro p q hpq
      have h0 : 0 < pd ε C (q, p) := by simp only [pd]; linarith
      have h1 : ¬ pd ε C' (q, p) < 0 := fun h1 => by
        have : (q, p) ∈ cr ε C C' := mem_cr.2 ⟨h0, h1⟩
        rw [hcr] at this; exact absurd this (Finset.notMem_empty _)
      have hne : phi ε (C' q) ≠ phi ε (C' p) := fun e => by
        have := hC' _ _ e; subst this; exact lt_irrefl _ hpq
      simp only [pd] at h1
      push_neg at h1
      exact lt_of_le_of_ne (by linarith) (Ne.symm hne)
    have hiff : ∀ p q, phi ε (C p) < phi ε (C q) ↔ phi ε (C' p) < phi ε (C' q) := by
      intro p q
      refine ⟨hord p q, fun h2 => ?_⟩
      rcases lt_trichotomy (phi ε (C p)) (phi ε (C q)) with h3 | h3 | h3
      · exact h3
      · have := hC _ _ h3; subst this; exact absurd h2 (lt_irrefl _)
      · exact absurd (hord q p h3) (lt_asymm h2)
    have hrk := rkF_eq_of_iff hiff
    refine ⟨w, ?_, hw.trans hrk⟩
    have hs : sCfg ε C' = sCfg ε C := by funext p; simp only [sCfg, hrk]
    rw [Wl_cons_eq ε w hw, Wl_cons_eq ε w (hw.trans hrk), hs]
    rw [Wl_cons_eq ε w hw] at h
    exact leq_del ε hC hord h
  · -- the first crossing
    obtain ⟨x, hx, hmin⟩ := Finset.exists_min_image (cr ε C C') (tm ε C C') hcr
    obtain ⟨hx0, hx1⟩ := tm_mem hx
    have hfirst : ∀ y ∈ cr ε C C', y ≠ x → tm ε C C' x < tm ε C C' y := fun y hy hyx =>
      lt_of_le_of_ne (hmin y hy) fun e => hyx (tm_inj hC hm hy hx e.symm)
    -- a time after it and before the next one
    obtain ⟨v, hv1, hv2, hvn⟩ : ∃ v, tm ε C C' x < v ∧ v < 1 ∧
        ∀ y ∈ cr ε C C', y ≠ x → v < tm ε C C' y := by
      let S : Finset ℝ := insert 1 (((cr ε C C').erase x).image (tm ε C C'))
      have hS : S.Nonempty := ⟨1, Finset.mem_insert_self _ _⟩
      have hlt : tm ε C C' x < S.min' hS := by
        rw [Finset.lt_min'_iff]
        intro t ht
        rcases Finset.mem_insert.1 ht with rfl | ht
        · exact hx1
        · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 ht
          obtain ⟨hyx, hy⟩ := Finset.mem_erase.1 hy
          exact hfirst y hy hyx
      refine ⟨(tm ε C C' x + S.min' hS) / 2, by linarith, ?_, fun y hy hyx => ?_⟩
      · have := S.min'_le 1 (Finset.mem_insert_self _ _); linarith
      · have := S.min'_le (tm ε C C' y)
          (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_erase.2 ⟨hyx, hy⟩)))
        linarith
    set u := tm ε C C' x with hu
    obtain ⟨M, hM⟩ : ∃ M : Cfg n, M = (1 - u) • C + u • C' := ⟨_, rfl⟩
    obtain ⟨N, hN⟩ : ∃ N : Cfg n, N = (1 - v) • C + v • C' := ⟨_, rfl⟩
    obtain ⟨a, b⟩ := x
    have hab0 := (mem_cr.1 hx).1
    -- the facts the crossing step asks for
    have dM : pd ε M (a, b) = 0 := by rw [hM, dd_tm hx, ← hu, sub_self, mul_zero]
    have dN : pd ε N (a, b) < 0 := by
      rw [hN, dd_tm hx]; exact mul_neg_of_pos_of_neg (by linarith [(mem_cr.1 hx).2]) (by linarith)
    have ordM : ∀ y, 0 < pd ε C y → y ≠ (a, b) → 0 < pd ε M y := fun y h0 hy => by
      rw [hM]; exact pos_before h0 hx0.le hx1 fun hyc => hfirst y hyc hy
    have ordN : ∀ y, 0 < pd ε C y → y ≠ (a, b) → 0 < pd ε N y := fun y h0 hy => by
      rw [hN]; exact pos_before h0 (by linarith) hv2 fun hyc => hvn y hyc hy
    have hCab : phi ε (C b) < phi ε (C a) := by simp only [pd] at hab0; linarith
    have hMab : phi ε (M a) = phi ε (M b) := by simp only [pd] at dM; linarith
    have hMne : M a ≠ M b := by
      intro e
      have hp := (Adm.chain h)
      rw [List.isChain_split, List.isChain_cons_cons] at hp
      have := hp.2.1 u ⟨hx0.le, hx1.le⟩ a b (by rw [hM] at e; simpa using e)
      rw [this] at hCab; exact lt_irrefl _ hCab
    have hNab : phi ε (N a) < phi ε (N b) := by simp only [pd] at dN; linarith
    have hpair : ∀ p q, ¬ (p = a ∧ q = b) → (p, q) ≠ (a, b) := fun p q h e =>
      h ⟨congrArg Prod.fst e, congrArg Prod.snd e⟩
    have hMo : ∀ p q, ¬ (p = a ∧ q = b) → ¬ (p = b ∧ q = a) →
        phi ε (C q) < phi ε (C p) → phi ε (M q) < phi ε (M p) := fun p q h1 _ h3 => by
      have := ordM (p, q) (by simp only [pd]; linarith) (hpair p q h1)
      simp only [pd] at this; linarith
    have hNo : ∀ p q, ¬ (p = a ∧ q = b) → ¬ (p = b ∧ q = a) →
        (phi ε (C p) < phi ε (C q) ↔ phi ε (N p) < phi ε (N q)) := fun p q h1 h2 => by
      constructor
      · intro h3
        have := ordN (q, p) (by simp only [pd]; linarith)
          (hpair q p fun ⟨e1, e2⟩ => h2 ⟨e2, e1⟩)
        simp only [pd] at this; linarith
      · intro h3
        rcases lt_trichotomy (phi ε (C p)) (phi ε (C q)) with h4 | h4 | h4
        · exact h4
        · have := hC _ _ h4; subst this; exact absurd h3 (lt_irrefl _)
        · have := ordN (p, q) (by simp only [pd]; linarith) (hpair p q h1)
          simp only [pd] at this; linarith
    have hNl : Level ε N := by
      intro p q e
      by_contra hpq
      have e' : pd ε N (p, q) = 0 := by simp only [pd]; rw [e, sub_self]
      rcases lt_trichotomy (pd ε C (p, q)) 0 with h4 | h4 | h4
      · have h5 : 0 < pd ε C (q, p) := by rw [dd_swap]; linarith
        by_cases hq : (q, p) = (a, b)
        · rw [← hq, dd_swap, e', neg_zero] at dN; exact lt_irrefl _ dN
        · have := ordN _ h5 hq; rw [dd_swap, e', neg_zero] at this; exact lt_irrefl _ this
      · exact hpq (hC _ _ (by simp only [pd] at h4; linarith))
      · by_cases hq : (p, q) = (a, b)
        · rw [hq] at e'; rw [e'] at dN; exact lt_irrefl _ dN
        · have := ordN _ h4 hq; rw [e'] at this; exact lt_irrefl _ this
    -- the list moves: insert `M`, insert `N`, repeat `N`
    have hu01 : u ∈ Icc (0 : ℝ) 1 := ⟨hx0.le, hx1.le⟩
    have e1 := leq_ins (pre := Wl ε w) (A := C) (B := C') (suf := rest) h u hu01
    rw [← hM] at e1
    have h1 : Adm σ ((Wl ε w ++ [C]) ++ M :: C' :: rest) := by
      have := e1.right; simpa using this
    have hc' : (v - u) / (1 - u) * (1 - u) = v - u := div_mul_cancel₀ _ (by linarith)
    have hcm : (v - u) / (1 - u) ∈ Icc (0 : ℝ) 1 :=
      ⟨div_nonneg (by linarith) (by linarith), (div_le_one (by linarith)).2 (by linarith)⟩
    have e2 := leq_ins (pre := Wl ε w ++ [C]) (A := M) (B := C') (suf := rest) h1 _ hcm
    have hN' : (1 - (v - u) / (1 - u)) • M + ((v - u) / (1 - u)) • C' = N := by
      rw [hM, hN]
      funext p
      refine Prod.ext ?_ ?_ <;>
        simp only [Pi.add_apply, Pi.smul_apply, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
          Prod.smul_snd, smul_eq_mul]
      · linear_combination ((C' p).1 - (C p).1) * hc'
      · linear_combination ((C' p).2 - (C p).2) * hc'
    rw [hN'] at e2
    simp only [List.append_assoc, List.singleton_append] at e2
    have h2 : Adm σ ((Wl ε w ++ [C, M]) ++ N :: C' :: rest) := by
      have := e2.right; simpa using this
    have e3 := leq_stut (pre := Wl ε w ++ [C, M]) (A := N) (suf := C' :: rest) h2
    have h3 : Adm σ (WlI ε w ++ sCfg ε C :: C :: M :: N :: N :: C' :: rest) := by
      have := e3.right; rw [← Wl_cons_eq ε w hw]; simpa using this
    obtain ⟨c, hrk, e4⟩ := leq_cross (tail := C' :: rest) hε hC hNl hCab hMab hMne hNab hMo hNo h3
    have hwc : ⇑(GeomBraid.endPerm (w ++ [c])) = rkF ε N := by
      rw [endPerm_append_single, hrk, ← hw]; rfl
    have hlist : WlI ε w ++ sCfg ε C :: (fun p => skw ε (mid c (rkF ε C p))) :: sCfg ε N ::
        N :: C' :: rest = Wl ε (w ++ [c]) ++ N :: C' :: rest := by
      rw [Wl_append, ← stdCfg_eq_sCfg hw, ← stdCfg_eq_sCfg (σ := crossingSwap c * GeomBraid.endPerm w)
        (by rw [← endPerm_append_single]; exact hwc), ← hw]
      simp
    rw [hlist] at e4
    -- the rest of the piece has one crossing fewer
    have hsub : cr ε N C' ⊆ cr ε C C' := by
      intro y hy
      obtain ⟨h0, h1'⟩ := mem_cr.1 hy
      refine mem_cr.2 ⟨?_, h1'⟩
      by_contra h5
      push_neg at h5
      rw [hN, dd_lerp] at h0
      have := mul_nonpos_of_nonneg_of_nonpos (by linarith : (0 : ℝ) ≤ 1 - v) h5
      have := mul_nonpos_of_nonneg_of_nonpos (by linarith : (0 : ℝ) ≤ v) h1'.le
      linarith
    have hlt : (cr ε N C').card < k := by
      rw [← hk]
      refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset hsub).2 ⟨(a, b), hx, ?_⟩)
      intro hN2; exact absurd (mem_cr.1 hN2).1 (not_lt.2 dN.le)
    obtain ⟨w', e5, hw'⟩ := ih _ hlt N (w ++ [c]) rfl hNl (hN ▸ move_lerp hm v) hwc e4.right
    refine ⟨w', ?_, hw'⟩
    have e3' : LEq σ (Wl ε w ++ C :: M :: N :: C' :: rest)
        (WlI ε w ++ sCfg ε C :: C :: M :: N :: N :: C' :: rest) := by
      have := e3; rw [← Wl_cons_eq ε w hw]; simpa using this
    exact e1.trans (e2.trans (e3'.trans (e4.trans e5)))

end GenBraid

end QOU.MathlibExt.PL
