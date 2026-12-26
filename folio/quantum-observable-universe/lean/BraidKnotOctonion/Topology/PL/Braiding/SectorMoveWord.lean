-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorWall

set_option autoImplicit false

/-!
# The word of two sectors is unchanged by moving one vertex

One strand `p` of the half-plane shared by two sectors moves along a segment, `B s = (1 - s) B₀ +
s B₁`, with no two strands ever at one point (`Move`). Off finitely many walls both sectors stay
in general position (`walls`): each condition of general position is an affine function of `s`
that is nonzero at `s = 0`, so it vanishes at most once. Between walls the word is constant
(`word_const`), across each wall it changes by braid relations (`wall_cross`), so the words of the
two sectors at the two ends of the move are related by braid relations (`move_word`).

## What is a THEOREM here

* `Sec.chain_on` — a relation that holds between walls and across each of finitely many walls of
  an interval holds between its ends.
* `Sec.fin_walls` — finitely many affine functions nonzero at `0` vanish at finitely many points.
* `Sec.walls` — the move is in general position off finitely many walls.
* `Sec.move_word` — the move theorem for the word of two sectors.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Filter Topology Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

/-- **Crossing finitely many walls of an interval one at a time**: a relation that is transitive
through points of `[lo, hi]` off the walls, that holds on every subinterval without walls, and
across each wall between points near it, holds between any two points of `[lo, hi]` off the
walls. -/
theorem chain_on [TopologicalSpace 𝕜] [OrderTopology 𝕜] {R : 𝕜 → 𝕜 → Prop} (Z : Finset 𝕜) {lo hi : 𝕜}
    (htrans : ∀ x y w, lo ≤ y → y ≤ hi → y ∉ Z → R x y → R y w → R x w)
    (hconst : ∀ x y, lo ≤ x → x ≤ y → y ≤ hi → (∀ s ∈ Icc x y, s ∉ Z) → R x y)
    (hwall : ∀ z ∈ Z, lo < z → z < hi → ∀ᶠ x in 𝓝[<] z, ∀ᶠ y in 𝓝[>] z, R x y) :
    ∀ a b, lo ≤ a → a ≤ b → b ≤ hi → a ∉ Z → b ∉ Z → R a b := by
  intro a b hla hab hbh
  induction hn : (Z.filter fun z => a < z ∧ z < b).card using Nat.strong_induction_on
    generalizing a with
  | _ n ih =>
    intro ha hb
    by_cases hE : (Z.filter fun z => a < z ∧ z < b) = ∅
    · refine hconst a b hla hab hbh fun s hs hsZ => ?_
      rcases eq_or_lt_of_le hs.1 with e | e
      · exact ha (e ▸ hsZ)
      rcases eq_or_lt_of_le hs.2 with e' | e'
      · exact hb (e' ▸ hsZ)
      have : s ∈ Z.filter fun z => a < z ∧ z < b := Finset.mem_filter.2 ⟨hsZ, e, e'⟩
      rw [hE] at this; exact Finset.notMem_empty _ this
    obtain ⟨z, hz, hmin⟩ := Finset.exists_min_image _ id (Finset.nonempty_iff_ne_empty.2 hE)
    obtain ⟨hzZ, haz, hzb⟩ := Finset.mem_filter.1 hz
    have hfin : ∀ᶠ s in 𝓝 z, s ∉ Z.erase z := by
      have hc : IsClosed ((Z.erase z : Finset 𝕜) : Set 𝕜) := (Z.erase z).finite_toSet.isClosed
      exact hc.compl_mem_nhds (by simp)
    have hoff : ∀ᶠ s in 𝓝[≠] z, s ∉ Z := by
      filter_upwards [nhdsWithin_le_nhds hfin, self_mem_nhdsWithin] with s h1 h2 h3
      exact h1 (Finset.mem_erase.2 ⟨h2, h3⟩)
    have hL : ∀ᶠ x in 𝓝[<] z, (a < x ∧ x < z) ∧ x ∉ Z ∧ ∀ᶠ y in 𝓝[>] z, R x y := by
      filter_upwards [hwall z hzZ (by linarith) (by linarith),
        nhdsWithin_mono _ (fun s (h : s < z) => ne_of_lt h) hoff,
        Ioo_mem_nhdsLT haz] with x h1 h2 h3
      exact ⟨h3, h2, h1⟩
    obtain ⟨x, ⟨hax, hxz⟩, hxZ, hR⟩ := hL.exists
    have hR' : ∀ᶠ y in 𝓝[>] z, R x y ∧ y ∉ Z ∧ z < y ∧ y < b := by
      filter_upwards [hR, nhdsWithin_mono _ (fun s (h : z < s) => ne_of_gt h) hoff,
        Ioo_mem_nhdsGT hzb] with y h1 h2 h3
      exact ⟨h1, h2, h3.1, h3.2⟩
    obtain ⟨y, hxy, hyZ, hzy, hyb⟩ := hR'.exists
    have hax' : R a x := hconst a x hla hax.le (by linarith) fun s hs hsZ => by
      rcases eq_or_lt_of_le hs.1 with e | e
      · exact ha (e ▸ hsZ)
      have := hmin s (Finset.mem_filter.2 ⟨hsZ, e, by linarith [hs.2]⟩)
      simp only [id] at this; linarith [hs.2]
    have hlt : (Z.filter fun w => y < w ∧ w < b).card < n := by
      rw [← hn]
      refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset fun w hw => ?_).2
        ⟨z, hz, fun h => by linarith [(Finset.mem_filter.1 h).2.1]⟩)
      obtain ⟨h1, h2, h3⟩ := Finset.mem_filter.1 hw
      exact Finset.mem_filter.2 ⟨h1, by linarith, h3⟩
    exact htrans _ _ _ (by linarith) (by linarith) hxZ hax'
      (htrans _ _ _ (by linarith) (by linarith) hyZ hxy
        (ih _ hlt y (by linarith) hyb.le rfl hyZ hb))

/-- An affine function nonzero at `0` vanishes only at one point. -/
lemma aff_root {a b s : 𝕜} (ha : a ≠ 0) (h : (1 - s) * a + s * b = 0) : s = a / (a - b) := by
  have hab : a - b ≠ 0 := by
    intro e
    have hb : b = a := by linarith
    rw [hb] at h
    exact ha (by linear_combination h)
  rw [eq_div_iff hab]; linear_combination -h

/-- **Finitely many affine functions nonzero at `0` vanish at finitely many points.** -/
lemma fin_walls {ι : Type*} [Fintype ι] (a b : ι → 𝕜) (ha : ∀ i, a i ≠ 0) :
    ∃ Z : Finset 𝕜, ∀ s, s ∉ Z → ∀ i, (1 - s) * a i + s * b i ≠ 0 :=
  ⟨univ.image fun i => a i / (a i - b i), fun s hs i h =>
    hs (Finset.mem_image.2 ⟨i, Finset.mem_univ _, (aff_root (ha i) h).symm⟩)⟩

/-- The height determinant of a pair between two half-planes. -/
def hgt (D E : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : 𝕜 :=
  det2 ((D x.1).1 - (D x.2).1, (D x.1).2 - (D x.2).2) ((E x.1).1 - (E x.2).1, (E x.1).2 - (E x.2).2)

variable {A C B₀ B₁ : Fin (m + 1) → 𝕜 × 𝕜} {p : Fin (m + 1)}

lemma hgt_left (s : 𝕜) (x : Pr m) :
    hgt A (Bs B₀ B₁ s) x = (1 - s) * hgt A B₀ x + s * hgt A B₁ x := by
  simp only [hgt, det2, Bs, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

lemma hgt_right (s : 𝕜) (x : Pr m) :
    hgt (Bs B₀ B₁ s) C x = (1 - s) * hgt B₀ C x + s * hgt B₁ C x := by
  simp only [hgt, det2, Bs, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

lemma pq_left (s : 𝕜) (x y : Pr m) :
    pq A (Bs B₀ B₁ s) x y = (1 - s) * pq A B₀ x y + s * pq A B₁ x y := by
  simp only [pq, dd_Bs]; ring

lemma pq_right (s : 𝕜) (x y : Pr m) :
    pq (Bs B₀ B₁ s) C x y = (1 - s) * pq B₀ C x y + s * pq B₁ C x y := by
  simp only [pq, dd_Bs]; ring

/-- The pairs of pairs that general position asks to be apart. -/
abbrev PP (m : ℕ) := {xy : Pr m × Pr m // xy.1.1 ≠ xy.1.2 ∧ xy.2.1 ≠ xy.2.2 ∧
  xy.1.1 ≠ xy.2.1 ∧ xy.1.1 ≠ xy.2.2}

/-- **The move is in general position off finitely many walls.** -/
theorem walls (h : Move A C B₀ B₁ p) :
    ∃ Z : Finset 𝕜, ∀ s, s ∉ Z → Gen A (Bs B₀ B₁ s) ∧ Gen (Bs B₀ B₁ s) C := by
  obtain ⟨Z1, h1⟩ := fin_walls (ι := {x : Pr m // x.1 ≠ x.2}) (fun x => dd B₀ x.1)
    (fun x => dd B₁ x.1) fun x => h.ga0.startB _ _ x.2
  obtain ⟨Z2, h2⟩ := fin_walls (ι := {x : Pr m // x.1 ≠ x.2}) (fun x => hgt A B₀ x.1)
    (fun x => hgt A B₁ x.1) fun x => h.ga0.height _ _ x.2
  obtain ⟨Z3, h3⟩ := fin_walls (ι := {x : Pr m // x.1 ≠ x.2}) (fun x => hgt B₀ C x.1)
    (fun x => hgt B₁ C x.1) fun x => h.gb0.height _ _ x.2
  obtain ⟨Z4, h4⟩ := fin_walls (ι := PP m) (fun x => pq A B₀ x.1.1 x.1.2)
    (fun x => pq A B₁ x.1.1 x.1.2) fun x => h.ga0.pairs _ _ x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2
  obtain ⟨Z5, h5⟩ := fin_walls (ι := PP m) (fun x => pq B₀ C x.1.1 x.1.2)
    (fun x => pq B₁ C x.1.1 x.1.2) fun x => h.gb0.pairs _ _ x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2
  refine ⟨Z1 ∪ Z2 ∪ Z3 ∪ Z4 ∪ Z5, fun s hs => ?_⟩
  simp only [Finset.mem_union, not_or] at hs
  obtain ⟨⟨⟨⟨n1, n2⟩, n3⟩, n4⟩, n5⟩ := hs
  have sB : ∀ q r : Fin (m + 1), q ≠ r → (Bs B₀ B₁ s q).1 - (Bs B₀ B₁ s r).1 ≠ 0 :=
    fun q r hqr => by
      have := h1 s n1 ⟨(q, r), hqr⟩
      rw [← dd_Bs] at this; exact this
  refine ⟨⟨h.ga0.startA, sB, fun q r hqr => ?_, fun x y a1 a2 a3 a4 => ?_⟩,
    ⟨sB, h.gb0.startB, fun q r hqr => ?_, fun x y a1 a2 a3 a4 => ?_⟩⟩
  · have := h2 s n2 ⟨(q, r), hqr⟩
    rw [← hgt_left] at this; exact this
  · have := h4 s n4 ⟨(x, y), a1, a2, a3, a4⟩
    rw [← pq_left] at this; exact this
  · have := h3 s n3 ⟨(q, r), hqr⟩
    rw [← hgt_right] at this; exact this
  · have := h5 s n5 ⟨(x, y), a1, a2, a3, a4⟩
    rw [← pq_right] at this; exact this

/-- **The move theorem for two sectors**: moving one vertex of their shared half-plane changes
the word of the two sectors only by braid relations. -/
theorem move_word (h : Move A C B₀ B₁ p) {la lb la' lb' : List (Pr m)} (hla : IsEv A B₀ la)
    (hlb : IsEv B₀ C lb) (hla' : IsEv A B₁ la') (hlb' : IsEv B₁ C lb') :
    WordRel (la.filterMap (ltr A B₀) ++ lb.filterMap (ltr B₀ C))
      (la'.filterMap (ltr A B₁) ++ lb'.filterMap (ltr B₁ C)) := by
  letI : TopologicalSpace 𝕜 := Preorder.topology 𝕜
  haveI : OrderTopology 𝕜 := ⟨rfl⟩
  obtain ⟨Z, hZ⟩ := walls h
  set Z' := Z.filter fun s => 0 < s ∧ s < 1 with hZ'
  have genAt : ∀ s ∈ Icc (0 : 𝕜) 1, s ∉ Z' → Gen A (Bs B₀ B₁ s) ∧ Gen (Bs B₀ B₁ s) C := by
    intro s hs hsZ
    rcases eq_or_lt_of_le hs.1 with e | e
    · subst e; rw [Bs_zero]; exact ⟨h.ga0, h.gb0⟩
    rcases eq_or_lt_of_le hs.2 with e' | e'
    · subst e'; rw [Bs_one]; exact ⟨h.ga1, h.gb1⟩
    exact hZ s fun hm => hsZ (Finset.mem_filter.2 ⟨hm, e, e'⟩)
  let R : 𝕜 → 𝕜 → Prop := fun x y => ∀ la lb la' lb' : List (Pr m),
    IsEv A (Bs B₀ B₁ x) la → IsEv (Bs B₀ B₁ x) C lb →
    IsEv A (Bs B₀ B₁ y) la' → IsEv (Bs B₀ B₁ y) C lb' →
    WordRel (la.filterMap (ltr A (Bs B₀ B₁ x)) ++ lb.filterMap (ltr (Bs B₀ B₁ x) C))
      (la'.filterMap (ltr A (Bs B₀ B₁ y)) ++ lb'.filterMap (ltr (Bs B₀ B₁ y) C))
  have key : R 0 1 := by
    refine chain_on (R := R) Z' (lo := 0) (hi := 1) ?_ ?_ ?_ 0 1 le_rfl zero_le_one le_rfl
      (by simp [hZ']) (by simp [hZ'])
    · intro x y w hy0 hy1 hyZ Rxy Ryw la lb la' lb' hla hlb hla' hlb'
      obtain ⟨g1, g2⟩ := genAt y ⟨hy0, hy1⟩ hyZ
      obtain ⟨ma, hma⟩ := exists_isEv g1
      obtain ⟨mb, hmb⟩ := exists_isEv g2
      exact (Rxy la lb ma mb hla hlb hma hmb).trans (Ryw ma mb la' lb' hma hmb hla' hlb')
    · intro x y hx0 hxy hy1 hoff la lb la' lb' hla hlb hla' hlb'
      have hG : ∀ s ∈ Icc x y, Gen A (Bs B₀ B₁ s) ∧ Gen (Bs B₀ B₁ s) C := fun s hs =>
        genAt s ⟨hx0.trans hs.1, hs.2.trans hy1⟩ (hoff s hs)
      have kc : ∀ c : 𝕜, KeepsSign x y fun _ => c := fun c _ => Iff.rfl
      have kd : ∀ e, KeepsSign x y fun s => dd (Bs B₀ B₁ s) e := fun e =>
        keepsSign_affine hxy _ _ fun s => dd_Bs s e
      have e1 := word_const (A := fun _ => A) (B := Bs B₀ B₁) hxy (fun _ => kc _) kd
        (fun e f => keepsSign_affine hxy _ _ fun s => pq_left s e f)
        (fun e => keepsSign_affine hxy _ _ fun s => hgt_left s e) (fun s hs => (hG s hs).1) hla hla'
      have e2 := word_const (A := Bs B₀ B₁) (B := fun _ => C) hxy kd (fun _ => kc _)
        (fun e f => keepsSign_affine hxy _ _ fun s => pq_right s e f)
        (fun e => keepsSign_affine hxy _ _ fun s => hgt_right s e) (fun s hs => (hG s hs).2) hlb hlb'
      beta_reduce at e1 e2
      rw [e1, e2]; exact WordRel.refl _
    · intro z hz hz0 hz1
      exact wall_cross h hz0 hz1
  have := key la lb la' lb' (by rwa [Bs_zero]) (by rwa [Bs_zero]) (by rwa [Bs_one])
    (by rwa [Bs_one])
  rwa [Bs_zero, Bs_one] at this

end Sec

end QOU.MathlibExt.PL
