/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.HomeomorphGroup
import BraidKnotOctonion.Topology.ClosedBraidGroup.ArtinGroup

set_option autoImplicit false

/-!
# Artin's theorem on the group of a closed braid

E. Artin (*Theorie der Zöpfe*, 1925; see also J. S. Birman, *Braids, links, and mapping class groups*, Theorem 2.2) proved
that the group of the closure of a braid `β` on `n` strands is `⟨x_1, …, x_n | β x_j = x_j⟩`.  We prove it for the
polygonal closure `closureLink w` of every braid word `w`, with the fundamental group of its complement in space at any
base point (`nonempty_fundamentalGroup_equiv`).

The polygonal closure consists of the points `pt w p k u`.  Its pieces in the strip are the crossings of `shape w` and the
other pieces are the sides of the rectangles that are the level lines of the distance from the axis.  So the coordinates
`((x, y), z)` map it to `(shape w).L`, and the theorem follows from `nonempty_equiv`.
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

open QOU.BraidKnot QOU.BraidsAndKnots.ArtinRepresentation QOU.Knot.BraidClosure

open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid

/-- The coordinates of space as a point of the plane and a height. -/
def coords : (Fin 3 → ℝ) ≃ₜ (ℝ × ℝ) × ℝ where
  toFun v := ((v 0, v 1), v 2)
  invFun p := ![p.1.1, p.1.2, p.2]
  left_inv v := by ext i; fin_cases i <;> rfl
  right_inv p := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by
    refine continuous_pi fun i => ?_
    fin_cases i
    exacts [continuous_fst.comp continuous_fst, continuous_snd.comp continuous_fst, continuous_snd]

variable {n : ℕ} (w : BraidWord n)

/-- Every strand is on a component. -/
theorem exists_rep (p : Fin n) : ∃ (a : Fin (reps w).card) (m : ℕ), m < period w (repOf w a) ∧ (endPerm w ^ m) (repOf w a) = p := by
  obtain ⟨r, hr, hmin⟩ := (Set.toFinite {s | (endPerm w).SameCycle p s}).exists_minimalFor id _ ⟨p, Equiv.Perm.SameCycle.refl _ _⟩
  have hmem : r ∈ reps w := by
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
    intro s hs
    by_contra hc
    exact hc (hmin (hr.trans hs : (endPerm w).SameCycle p s) (not_le.1 hc).le)
  have : r ∈ Set.range ((reps w).orderEmbOfFin rfl) := by rw [Finset.range_orderEmbOfFin]; exact hmem
  obtain ⟨a, ha⟩ := this
  have ha' : repOf w a = r := ha
  have hsc : (endPerm w).SameCycle r p := Equiv.Perm.SameCycle.symm hr
  obtain ⟨m, hm⟩ := hsc.exists_nat_pow_eq
  refine ⟨a, m % period w (repOf w a), Nat.mod_lt _ (period_pos _ _), ?_⟩
  rw [← hm, ← ha', ← Equiv.Perm.iterate_eq_pow, ← Equiv.Perm.iterate_eq_pow]
  exact Function.iterate_mod_minimalPeriod_eq

/-- A pass of the closed braid has at least one piece. -/
theorem passLen_pos : 0 < passLen w := by have := five_le_passLen w; omega

/-- **The points of the closed braid of a word.** -/
theorem mem_closureLink_carrier {v : Fin 3 → ℝ} : v ∈ (closureLink w).carrier ↔ ∃ p, ∃ k < passLen w, ∃ u ∈ Icc (0 : ℝ) 1, v = pt w p k u := by
  unfold PolygonalLink.carrier Polygon.carrier
  simp only [mem_iUnion, Polygon.mem_edge_iff_seg]
  constructor
  · rintro ⟨a, i, u, hu, e⟩
    exact ⟨_, _, Nat.mod_lt i.val (passLen_pos w), u, hu, by rw [← e]; exact closureComp_seg w (repOf w a) i u⟩
  · rintro ⟨p, k, hk, u, hu, rfl⟩
    obtain ⟨a, m, hm, rfl⟩ := exists_rep w p
    have hN := closureComp_N w (repOf w a)
    have hlt : m * passLen w + k < (closureComp w (repOf w a)).n + 1 := by
      rw [hN]; nlinarith
    refine ⟨a, ⟨m * passLen w + k, hlt⟩, u, hu, ?_⟩
    refine (closureComp_seg w (repOf w a) ⟨m * passLen w + k, hlt⟩ u).trans ?_
    have e1 : (m * passLen w + k) / passLen w = m := by
      rw [mul_comm, Nat.mul_add_div (passLen_pos w), Nat.div_eq_of_lt hk, add_zero]
    have e2 : (m * passLen w + k) % passLen w = k := by
      rw [mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hk]
    simp only [e1, e2]

/-- The end of a piece is the start of the next one. -/
theorem exists_pt_lt_one (p : Fin n) {k : ℕ} (hk : k < passLen w) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    ∃ p', ∃ k' < passLen w, ∃ u' ∈ Ico (0 : ℝ) 1, pt w p k u = pt w p' k' u' := by
  rcases hu.2.lt_or_eq with h | rfl
  · exact ⟨p, k, hk, u, ⟨hu.1, h⟩, rfl⟩
  · by_cases h : k + 1 < passLen w
    · exact ⟨p, k + 1, h, 0, ⟨le_rfl, one_pos⟩, pt_one_succ w p h⟩
    · have : k = passLen w - 1 := by omega
      subst this
      exact ⟨endPerm w p, 0, passLen_pos w, 0, ⟨le_rfl, one_pos⟩, pt_one_last w p⟩

/-- The place of a crossing of the diagram of a word. -/
theorem shape_g {s : ℕ} (hs : s < w.length) : (shape w).g s = (w.get ⟨s, hs⟩).gen.val := dif_pos hs

/-- The sign of a crossing of the diagram of a word. -/
theorem shape_e {s : ℕ} (hs : s < w.length) : (shape w).e s = sgn hs := dif_pos hs

/-- The strands of the diagram of a word in the strip. -/
theorem stripYZ_eq {s : ℕ} (hs : s < w.length) (q : Fin n) {ξ : ℝ} (b : ℕ) (hb : b < 2) (hξ : if b = 0 then ξ ≤ 1 / 2 else 1 / 2 ≤ ξ) :
    stripYZ w s q b (2 * ξ - b) = (-(shape w).Y s ξ (q + 1), (shape w).Z s ξ (q + 1)) := by
  have hb' : b = 0 ∨ b = 1 := by omega
  have ht : min (2 * ξ) (2 - 2 * ξ) = if b = 0 then 2 * ξ else 2 - 2 * ξ := by
    split_ifs at hξ ⊢
    · exact min_eq_left (by linarith)
    · exact min_eq_right (by linarith)
  unfold Shape.Y Shape.Z
  rw [ht, shape_g w hs, shape_e w hs]
  by_cases h1 : q = loIdx (w.get ⟨s, hs⟩).gen
  · have e : q.val = (w.get ⟨s, hs⟩).gen.val := by rw [h1]; rfl
    have c : q.val + 1 = (w.get ⟨s, hs⟩).gen.val + 1 := by omega
    rw [if_pos c, if_pos c, h1, stripYZ_lo hs, ← h1, e]
    rcases hb' with rfl | rfl <;> simp only [if_true, one_ne_zero, if_false] <;> ext <;> push_cast <;> ring
  by_cases h2 : q = hiIdx (w.get ⟨s, hs⟩).gen
  · have e : q.val = (w.get ⟨s, hs⟩).gen.val + 1 := by rw [h2]; rfl
    have c : ¬q.val + 1 = (w.get ⟨s, hs⟩).gen.val + 1 := by omega
    have c' : q.val + 1 = (w.get ⟨s, hs⟩).gen.val + 2 := by omega
    rw [if_neg c, if_pos c', if_neg c, if_pos c', h2, stripYZ_hi hs, ← h2, e]
    rcases hb' with rfl | rfl <;> simp only [if_true, one_ne_zero, if_false] <;> ext <;> push_cast <;> ring
  · have e1 : q.val ≠ (w.get ⟨s, hs⟩).gen.val := fun e => h1 (Fin.ext (by simp only [loIdx, e]))
    have e2 : q.val ≠ (w.get ⟨s, hs⟩).gen.val + 1 := fun e => h2 (Fin.ext (by simp only [hiIdx, e]))
    rw [stripYZ_other hs b _ h1 h2, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    ext <;> simp [lvl]

/-- The points of the polygonal closure lie on the closed braid of the diagram. -/
theorem coords_pt_mem {p : Fin n} {k : ℕ} (hk : k < passLen w) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) : coords (pt w p k u) ∈ (shape w).L := by
  obtain ⟨p, k, hk, u, hu, e⟩ := exists_pt_lt_one w p hk hu
  rw [e]
  by_cases h : k < 2 * w.length
  · have hs : k / 2 < w.length := by omega
    have hb : k % 2 < 2 := Nat.mod_lt _ (by norm_num)
    have hkr : (k : ℝ) = 2 * (k / 2 : ℕ) + (k % 2 : ℕ) := by exact_mod_cast (Nat.div_add_mod k 2).symm
    set q := prefixPerm w (k / 2) p with hq
    have hb0 : (0 : ℝ) ≤ (k % 2 : ℕ) := Nat.cast_nonneg _
    have hb1 : ((k % 2 : ℕ) : ℝ) ≤ 1 := by exact_mod_cast (by omega : k % 2 ≤ 1)
    refine Or.inl ⟨k / 2, hs, ((k % 2 : ℕ) + u) / 2, ⟨by linarith [hu.1], by linarith [hu.2]⟩, q + 1, ⟨by omega, ?_⟩, ?_⟩
    · exact q.isLt
    · have key := stripYZ_eq w hs q (ξ := ((k % 2 : ℕ) + u) / 2) (k % 2) hb (by
        split_ifs with h0
        · rw [h0]; push_cast; linarith [hu.2]
        · have : k % 2 = 1 := by omega
          rw [this]; push_cast; linarith [hu.1])
      rw [show 2 * (((k % 2 : ℕ) + u) / 2) - ((k % 2 : ℕ) : ℝ) = u by ring] at key
      rw [pt_strip w h, ← hq, key]
      show ((((k : ℝ) + u) / 2, _), _) = _
      refine Prod.ext (Prod.ext ?_ rfl) rfl
      show ((k : ℝ) + u) / 2 = ((k / 2 : ℕ) : ℝ) + ((k % 2 : ℕ) + u) / 2
      rw [hkr]; ring
  · have hj : k - 2 * w.length < 5 := by unfold passLen at hk; omega
    have hm : (0 : ℝ) ≤ w.length := Nat.cast_nonneg _
    have ha : 0 < lvl (endPerm w p) := by linarith [one_le_lvl (endPerm w p)]
    rw [pt_arc w h]
    refine Or.inr ⟨?_, rfl, (endPerm w p) + 1, ⟨by omega, (endPerm w p).isLt⟩, ?_⟩
    · rintro ⟨h1, h2, h3⟩
      exact closureRect_not_strip hm ha hj hu ⟨h1.le, h2, h3⟩
    · refine (closureLevel_rect hm ha hj hu).trans ?_
      unfold lvl; push_cast; rfl

/-- The points of the closing arc at a level. -/
theorem exists_rect {m a : ℝ} (hm : 0 ≤ m) (ha : 0 < a) {q : ℝ × ℝ} (hq : ¬(0 < q.1 ∧ q.1 < m ∧ q.2 < 0)) (h : closureLevel m q = a) :
    ∃ j < 5, ∃ u ∈ Icc (0 : ℝ) 1, q = closureRect m a j u := by
  obtain ⟨x, y⟩ := q
  unfold closureLevel at h
  simp only at h hq
  have h1 : x - m ≤ a := h ▸ (le_max_left _ _).trans (le_max_left _ _)
  have h2 : -x ≤ a := h ▸ (le_max_right _ _).trans (le_max_left _ _)
  have h3 := abs_le.1 (h ▸ le_max_right (max (x - m) (-x)) |y| : |y| ≤ a)
  have hd : ∀ {c d : ℝ}, 0 ≤ c → 0 < d → c ≤ d → c / d ∈ Icc (0 : ℝ) 1 := fun hc hd hcd =>
    ⟨div_nonneg hc hd.le, (div_le_one hd).2 hcd⟩
  have hcase : x - m = a ∨ -x = a ∨ y = a ∨ y = -a := by
    rcases max_cases (max (x - m) (-x)) |y| with ⟨e, -⟩ | ⟨e, -⟩
    · rcases max_cases (x - m) (-x) with ⟨e', -⟩ | ⟨e', -⟩ <;> rw [e, e'] at h
      exacts [Or.inl h, Or.inr (Or.inl h)]
    · rw [e] at h
      rcases abs_cases y with ⟨e', -⟩ | ⟨e', -⟩ <;> rw [e'] at h
      exacts [Or.inr (Or.inr (Or.inl h)), Or.inr (Or.inr (Or.inr (by linarith)))]
  rcases hcase with e | e | e | e
  · refine ⟨1, by norm_num, (y + a) / (2 * a), hd (by linarith) (by linarith) (by linarith), ?_⟩
    simp only [closureRect]; ext <;> simp only
    · linarith
    · rw [mul_div_cancel₀ _ (by linarith : (2 * a) ≠ 0)]; ring
  · refine ⟨3, by norm_num, (a - y) / (2 * a), hd (by linarith) (by linarith) (by linarith), ?_⟩
    simp only [closureRect]; ext <;> simp only
    · linarith
    · rw [mul_div_cancel₀ _ (by linarith : (2 * a) ≠ 0)]; ring
  · refine ⟨2, by norm_num, (m + a - x) / (m + 2 * a), hd (by linarith) (by linarith) (by linarith), ?_⟩
    simp only [closureRect]; ext <;> simp only
    · rw [mul_div_cancel₀ _ (by linarith : (m + 2 * a) ≠ 0)]; ring
    · exact e
  · by_cases hx : x ≤ 0
    · refine ⟨4, by norm_num, (x + a) / a, hd (by linarith) ha (by linarith), ?_⟩
      simp only [closureRect]; ext <;> simp only
      · rw [mul_div_cancel₀ _ ha.ne']; ring
      · exact e
    · have hx' : m ≤ x := not_lt.1 fun h' => hq ⟨not_le.1 hx, h', by linarith⟩
      refine ⟨0, by norm_num, (x - m) / a, hd (by linarith) ha h1, ?_⟩
      simp only [closureRect]; ext <;> simp only
      · rw [mul_div_cancel₀ _ ha.ne']; ring
      · exact e

/-- Every point of the closed braid of the diagram is a point of the polygonal closure. -/
theorem exists_pt_of_mem {p : (ℝ × ℝ) × ℝ} (hp : p ∈ (shape w).L) : ∃ q, ∃ k < passLen w, ∃ u ∈ Icc (0 : ℝ) 1, p = coords (pt w q k u) := by
  rcases hp with ⟨s, hs, ξ, hξ, q, ⟨hq1, hq2⟩, rfl⟩ | ⟨h1, h2, j, ⟨hj1, hj2⟩, h3⟩
  · have hs : s < w.length := hs
    have hq2 : q ≤ n := hq2
    obtain ⟨b, hb, hbξ, hu⟩ : ∃ b : ℕ, b < 2 ∧ (if b = 0 then ξ ≤ 1 / 2 else 1 / 2 ≤ ξ) ∧ 2 * ξ - (b : ℝ) ∈ Icc (0 : ℝ) 1 := by
      rcases le_total ξ (1 / 2) with h | h
      · exact ⟨0, by norm_num, by simpa using h, by push_cast; linarith [hξ.1], by push_cast; linarith⟩
      · exact ⟨1, by norm_num, by simpa using h, by push_cast; linarith, by push_cast; linarith [hξ.2]⟩
    let q' : Fin n := ⟨q - 1, by omega⟩
    have hk : 2 * s + b < 2 * w.length := by omega
    have e1 : (2 * s + b) / 2 = s := by omega
    have e2 : (2 * s + b) % 2 = b := by omega
    refine ⟨(prefixPerm w s).symm q', 2 * s + b, by unfold passLen; omega, 2 * ξ - b, hu, ?_⟩
    rw [pt_strip w hk, e1, e2, Equiv.apply_symm_apply, stripYZ_eq w hs q' b hb hbξ, show (q' : ℕ) + 1 = q by simp only [q']; omega]
    show _ = (((((2 * s + b : ℕ) : ℝ) + (2 * ξ - b)) / 2, _), _)
    refine Prod.ext (Prod.ext ?_ rfl) rfl
    simp only; push_cast; ring
  · have hj2 : j ≤ n := hj2
    let q' : Fin n := ⟨j - 1, by omega⟩
    have hl : lvl q' = j := by unfold lvl; simp only [q']; push_cast [hj1]; ring
    have ha : (0 : ℝ) < j := by exact_mod_cast hj1
    obtain ⟨i, hi, u, hu, e⟩ := exists_rect (m := (w.length : ℝ)) (Nat.cast_nonneg _) ha h1 h3
    refine ⟨(endPerm w).symm q', 2 * w.length + i, by unfold passLen; omega, u, hu, ?_⟩
    rw [pt_arc w (by omega), Equiv.apply_symm_apply, hl, Nat.add_sub_cancel_left, ← e]
    exact Prod.ext rfl h2

/-- **Artin's theorem.** The fundamental group of the complement of the closure of a braid word is the group
`⟨x_0, …, x_N | β (x_j) = x_j⟩` of its braid `β`. -/
theorem nonempty_fundamentalGroup_equiv {N : ℕ} (w : BraidWord (N + 1)) (v : {v : Fin 3 → ℝ // v ∉ (closureLink w).carrier}) :
    Nonempty (FundamentalGroup {v : Fin 3 → ℝ // v ∉ (closureLink w).carrier} v ≃* linkGroupAlg (wordBraid w)) := by
  have hmem : ∀ v : Fin 3 → ℝ, v ∉ (closureLink w).carrier ↔ coords v ∉ (shape w).L := by
    intro v
    rw [not_iff_not, mem_closureLink_carrier]
    constructor
    · rintro ⟨p, k, hk, u, hu, rfl⟩; exact coords_pt_mem w hk hu
    · intro h
      obtain ⟨p, k, hk, u, hu, e⟩ := exists_pt_of_mem w h
      exact ⟨p, k, hk, u, hu, coords.injective e⟩
  let H : {v : Fin 3 → ℝ // v ∉ (closureLink w).carrier} ≃ₜ (shape w).Compl := coords.subtype hmem
  obtain ⟨e1⟩ := nonempty_mulEquiv_of_homeomorph H v
  obtain ⟨e2⟩ := nonempty_equiv w
  exact ⟨(e1.trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ _)).trans e2.symm⟩

end BraidKnotOctonion.ClosedBraidPlane
