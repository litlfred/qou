/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Parts
import BraidKnotOctonion.Topology.PL.Braiding.StabRead

set_option autoImplicit false

/-!
# Reading a closed braid with a new innermost strand

Let `D` be the data of an angular closed braid on `m + 1` strands. Suppose that in the last sector the
strand `s` is the innermost one. Put a new strand `0` next to the axis, inside of all others, and let
`s` and the new strand change places in the last sector (`NewStrand`). This is a stabilisation next to
the axis.

Move both closed braids into general position at the same time and cut the sectors into equal parts.
The heights of `s` and of the new strand are then different at the place where they cross, so one part
reads one more letter `σ_0^{±1}`, and all other letters move up by one (`stab_data`).

## What is a DEFINITION here

* `AngData` — the conditions on the data of an angular closed braid, and `angEdges`, its edges.
* `NewStrand` — the new innermost strand.

## What is a THEOREM here

* `AngData.eventually_good`, `AngData.parts` — small changes of the data, and cutting the sectors, are
  isotopies through closed braids.
* `NewStrand.word` — the word gets one more letter.
* `stab_data` — **both closed braids are isotopic to closed braids that read `u ++ v`, and
  `u ++ [σ_0^{±1}] ++ v` with the letters of `u` and `v` moved up by one.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ}
  {L K : PolygonalLink ℝ (Fin 3 → ℝ)}

variable (M σ d D) in
/-- **The data of an angular closed braid.** -/
structure AngData : Prop where
  three : 3 ≤ M
  pos : ∀ p k, k < M → 0 < (D p k).1
  det : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)
  sec : SectorsDisjoint M d
  slab : SlabDistinct M σ D

variable (M σ d D) in
/-- The directed edges of an angular closed braid. -/
def angEdges : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e | ∃ p, ∃ k < M, e = (angVert d D p k, passNext M σ (angVert d D) p k)}

lemma GoodEquiv.same (h : L.IsBraided) (e : L.dedges = K.dedges) : GoodEquiv L K :=
  GoodEquiv.step h (by rw [isBraided_iff, ← e, ← isBraided_iff]; exact h) (.same e)

namespace AngData

lemma inj (h : AngData M σ d D) : PassInjective M σ (angVert d D) :=
  angVert_passInjective M σ d D h.pos h.det h.sec h.slab

/-- The closed braid with these data. -/
noncomputable def link (h : AngData M σ d D) : PolygonalLink ℝ (Fin 3 → ℝ) :=
  passClosure M σ (angVert d D) h.three h.inj

lemma link_dedges (h : AngData M σ d D) : h.link.dedges = angEdges M σ d D :=
  passClosure_dedges _ _ _ _ _

lemma braided (h : AngData M σ d D) : h.link.IsBraided :=
  passClosure_angVert_isBraided M σ d D h.three h.inj h.pos h.det

lemma good (h : AngData M σ d D) (e : L.dedges = angEdges M σ d D) : GoodEquiv h.link L :=
  .same h.braided (h.link_dedges.trans e.symm)

/-- The coordinates of the data. -/
def coords (M : ℕ) (D : Fin (m + 1) → ℕ → ℝ × ℝ) : Coord m M → ℝ := fun v =>
  if v.2 then (D v.1.1 v.1.2).1 else (D v.1.1 v.1.2).2

lemma dataOf_coords (D : Fin (m + 1) → ℕ → ℝ × ℝ) (p : Fin (m + 1)) {k : ℕ} (hk : k < M) :
    dataOf (coords M D) p k = D p k := by simp [dataOf, coords, hk]

lemma continuous_dataOf (p : Fin (m + 1)) (k : ℕ) :
    Continuous fun x : Coord m M → ℝ => dataOf x p k := by
  by_cases hk : k < M
  · simp only [dataOf, hk, dif_pos]; fun_prop
  · simp only [dataOf, hk, dif_neg, not_false_eq_true]; exact continuous_const

/-- **A small change of the data** is an isotopy through closed braids. -/
theorem eventually_good (h : AngData M σ d D) : ∀ᶠ x in nhds (coords M D),
    (∀ p k, k < M → 0 < (dataOf x p k).1) ∧
      ∀ h' : AngData M σ d (dataOf x), GoodEquiv h.link h'.link := by
  obtain ⟨ε, hε, H⟩ := h.braided.exists_nhd
  have hc : ∀ p (k : Fin M), ∀ᶠ x in nhds (coords M D), 0 < (dataOf x p k).1 ∧
      ∀ t ∈ Icc (0 : ℝ) 1, dist (angPt (dirAt M d k t) (datAt M σ (dataOf x) p k t))
        (angPt (dirAt M d k t) (datAt M σ D p k t)) < ε := by
    intro p k
    refine Filter.Eventually.and ?_ (eventually_place d h.pos hε
      (fun p k hk => dataOf_coords D p hk) p k.2)
    refine continuousAt_const.eventually_lt (continuous_dataOf p k).fst.continuousAt ?_
    rw [dataOf_coords D p k.2]; exact h.pos p k k.2
  filter_upwards [Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun k => hc p k] with x hx
  refine ⟨fun p k hk => (hx p ⟨k, hk⟩).1, fun h' => ?_⟩
  obtain ⟨f, hf, hf'⟩ := exists_vertex_map h.three h.inj h'.inj
  refine H f ?_ _ hf'
  intro e he
  rw [h.link_dedges] at he
  obtain ⟨p, k, hk, rfl⟩ := he
  simp only
  rw [hf p k hk]
  have := (hx p ⟨k, hk⟩).2 0 ⟨le_rfl, zero_le_one⟩
  simpa [dirAt, datAt] using this

/-- **Cutting the sectors.** -/
theorem parts (h : AngData M σ d D) {N : ℕ} (hN : 1 ≤ N) :
    ∃ h' : AngData (M * N) σ (partDir M N d) (partDat M N σ D), GoodEquiv h.link h'.link := by
  have hM' : 3 ≤ M * N := le_trans h.three (Nat.le_mul_of_pos_right M hN)
  have hdet' : ∀ k, k < M * N → 0 < det2 (partDir M N d k) (angDirNext (M * N) (partDir M N d) k) := by
    intro k hk
    rw [partDir_next hN hk, partDir, det2_dirAt, (part_place hN k).2.2.2, add_sub_cancel_left]
    have : (0 : ℝ) < N := by exact_mod_cast hN
    exact mul_pos (by positivity) (h.det _ (part_sector hk))
  have h' : AngData (M * N) σ (partDir M N d) (partDat M N σ D) :=
    ⟨hM', fun p k hk => datAt_pos h.pos p (part_sector hk) (part_place hN k).1 (part_place hN k).2.1.le,
      hdet', part_sectorsDisjoint hN h.det h.sec, part_slabDistinct hN h.slab⟩
  exact ⟨h', (part_subdividedBy hN h.three hM' h.pos h.inj h'.inj).good h.braided⟩

/-- A generic angular closed braid reads its word. -/
lemma reads (h : AngData M σ d D) (hG : AngRead.Generic M σ D) : Reads h.link (AngRead.word M σ D) :=
  ⟨M, h.three, σ, d, D, h.inj, h.pos, h.det, h.sec, hG, rfl, rfl⟩

end AngData

/-! ## The new strand -/

variable {σ' : Equiv.Perm (Fin (m + 2))} {D' : Fin (m + 2) → ℕ → ℝ × ℝ} {s : Fin (m + 1)}

variable (M σ σ' D D' s) in
/-- **A new innermost strand** `0`, which changes places with `s` in the last sector. -/
structure NewStrand : Prop where
  zero : σ' 0 = (σ s).succ
  spec : σ' s.succ = 0
  perm : ∀ r, r ≠ s → σ' r.succ = (σ r).succ
  dat : ∀ r k, k < M → D' r.succ k = D r k
  inner : ∀ r k, k < M → (D r k).1 < (D' 0 k).1
  last : ∀ r, r ≠ s → (D r (M - 1)).1 < (D s (M - 1)).1
  first : ∀ r, r ≠ s → (D (σ r) 0).1 < (D (σ s) 0).1

lemma convex_lt {a b a' b' t : ℝ} (h : a < a') (h' : b < b') (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    (1 - t) * a + t * b < (1 - t) * a' + t * b' := by
  rcases eq_or_lt_of_le h0 with rfl | h0
  · linarith
  · have := mul_lt_mul_of_pos_left h' h0
    have := mul_le_mul_of_nonneg_left h.le (sub_nonneg.2 h1)
    linarith

lemma datAt_fst (p : Fin (m + 1)) (i : ℕ) (t : ℝ) : (datAt M σ D p i t).1 =
    (1 - t) * (D p i).1 + t * (angDataNext M σ D p i).1 := by simp [datAt]

namespace NewStrand

variable (h : NewStrand M σ D σ' D' s) {i : ℕ} {t : ℝ}
include h

lemma next_eq (hi : i < M) (r : Fin (m + 1)) (hr : i + 1 < M ∨ r ≠ s) :
    angDataNext M σ' D' r.succ i = angDataNext M σ D r i := by
  unfold angDataNext
  split_ifs with h1
  · exact h.dat r _ h1
  · rw [h.perm r (hr.resolve_left h1)]; exact h.dat _ _ (by omega)

lemma datAt_eq (hi : i < M) (r : Fin (m + 1)) (hr : i + 1 < M ∨ r ≠ s) :
    datAt M σ' D' r.succ i t = datAt M σ D r i t := by
  unfold datAt; rw [h.next_eq hi r hr, h.dat r i hi]

/-- The new strand is inside. -/
lemma lt_zero (hi : i < M) (r : Fin (m + 1)) (hr : i + 1 < M ∨ r ≠ s) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    (datAt M σ D r i t).1 < (datAt M σ' D' 0 i t).1 := by
  rw [datAt_fst, datAt_fst]
  refine convex_lt (h.inner r i hi) ?_ h0 h1
  unfold angDataNext
  split_ifs with h2
  · exact h.inner r _ h2
  · rw [h.zero, h.dat _ _ (by omega)]; exact h.first r (hr.resolve_left h2)

/-- In the last sector the strand `s` is inside, before and after. -/
lemma lt_spec (hi : i + 1 = M) (r : Fin (m + 1)) (hr : r ≠ s) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    (datAt M σ D r i t).1 < (datAt M σ D s i t).1 ∧
      (datAt M σ D r i t).1 < (datAt M σ' D' s.succ i t).1 := by
  have hi' : i = M - 1 := by omega
  have hl := h.last r hr
  rw [← hi'] at hl
  constructor <;> rw [datAt_fst, datAt_fst] <;> refine convex_lt ?_ ?_ h0 h1
  · exact hl
  · unfold angDataNext; rw [if_neg (by omega), if_neg (by omega)]; exact h.first r hr
  · rw [h.dat s i (by omega)]; exact hl
  · unfold angDataNext
    rw [if_neg (by omega), if_neg (by omega), h.spec]
    exact h.inner _ _ (by omega)

/-- The strands of the first closed braid are slab-distinct when those of the second one are. -/
lemma slab (hs : SlabDistinct M σ' D') : SlabDistinct M σ D := by
  intro k hk t ht p p' e
  change datAt M σ D p k t = datAt M σ D p' k t at e
  by_cases h1 : k + 1 < M ∨ (p ≠ s ∧ p' ≠ s)
  · have a := h.datAt_eq (t := t) hk p (h1.imp_right And.left)
    have b := h.datAt_eq (t := t) hk p' (h1.imp_right And.right)
    exact Fin.succ_injective _ (hs k hk t ht _ _ (show datAt M σ' D' _ k t = datAt M σ' D' _ k t by
      rw [a, b, e]))
  · push_neg at h1
    have hk' : k + 1 = M := by omega
    by_contra hne
    by_cases hp : p = s
    · subst hp
      have := (h.lt_spec hk' p' (Ne.symm hne) ht.1 ht.2).1
      rw [e] at this; exact lt_irrefl _ this
    · have := h1.2 hp
      subst this
      have := (h.lt_spec hk' p hp ht.1 ht.2).1
      rw [e] at this; exact lt_irrefl _ this

/-- **The word gets one more letter.** -/
theorem word (hM : 3 ≤ M) {N : ℕ} (hN : 1 ≤ N)
    (hG' : AngRead.Generic (M * N) σ' (partDat M N σ' D')) :
    AngRead.Generic (M * N) σ (partDat M N σ D) ∧ ∃ (u v : List (Fin m × Bool)) (e : Bool),
      AngRead.word (M * N) σ (partDat M N σ D) = u ++ v ∧
      AngRead.word (M * N) σ' (partDat M N σ' D') = u.map up ++ (0, e) :: v.map up := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  -- the difference between the new strand and `s` in the last sector
  let δ : ℝ → ℝ := fun t => (datAt M σ' D' 0 (M - 1) t).1 - (datAt M σ' D' s.succ (M - 1) t).1
  have hδ : ∀ t, δ t = (1 - t) * ((D' 0 (M - 1)).1 - (D s (M - 1)).1) -
      t * ((D' 0 0).1 - (D (σ s) 0).1) := by
    intro t
    simp only [δ, datAt_fst, angDataNext, if_neg (show ¬ M - 1 + 1 < M by omega), h.zero, h.spec]
    rw [h.dat s _ (by omega), h.dat _ 0 (by omega)]; ring
  have hP : 0 < (D' 0 (M - 1)).1 - (D s (M - 1)).1 := sub_pos.2 (h.inner s _ (by omega))
  have hQ : 0 < (D' 0 0).1 - (D (σ s) 0).1 := sub_pos.2 (h.inner _ _ (by omega))
  have hanti : ∀ {t t'}, t ≤ t' → δ t' ≤ δ t := by
    intro t t' htt
    rw [hδ, hδ]
    nlinarith [mul_le_mul_of_nonneg_right htt hP.le, mul_le_mul_of_nonneg_right htt hQ.le]
  -- the last part that begins with the new strand inside
  obtain ⟨j, hj, hj1, hj2⟩ : ∃ j, j < N ∧ 0 < δ (j / N) ∧ δ ((j + 1) / N) < 0 := by
    classical
    let P : ℕ → Prop := fun j => 0 < δ (j / N)
    have h0 : P 0 := by simp only [P, hδ]; simpa using hP
    set j := Nat.findGreatest P (N - 1) with hj
    have hjN : j ≤ N - 1 := Nat.findGreatest_le _
    refine ⟨j, by omega, Nat.findGreatest_spec (P := P) (Nat.zero_le _) h0, ?_⟩
    by_cases hj1 : j + 1 ≤ N - 1
    · have h1 : ¬ P (j + 1) := Nat.findGreatest_is_greatest (Nat.lt_succ_self _) hj1
      have h2 : δ ((j + 1 : ℕ) / N) ≤ 0 := not_lt.1 h1
      push_cast at h2
      refine lt_of_le_of_ne h2 fun e => ?_
      -- the two strands are at different places on every half-plane
      have hk : N * (M - 1) + (j + 1) < M * N := by
        have : N * (M - 1) + N = M * N := by
          rw [← Nat.mul_succ, Nat.mul_comm]; congr 1; omega
        omega
      have e1 : (N * (M - 1) + (j + 1)) / N = M - 1 := by
        rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt (by omega), Nat.add_zero]
      have e2 : (N * (M - 1) + (j + 1)) % N = j + 1 := by
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
      have := hG'.inj _ hk 0 s.succ (by
        rw [partDat, partDat, e1, e2]; push_cast; exact sub_eq_zero.1 e)
      exact Fin.succ_ne_zero _ this.symm
    · have : j + 1 = N := by omega
      have e1 : ((j : ℝ) + 1) / N = 1 := by
        rw [div_eq_one_iff_eq hN'.ne']; exact_mod_cast this
      rw [e1, hδ]; linarith
  -- a part, and where it is
  have hpart : ∀ k, k < M * N → ¬ (k / N + 1 < M) → k / N = M - 1 := fun k hk h1 => by
    have := part_sector hk; omega
  have hst : ∀ {m : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → ℝ × ℝ} (p : Fin (m + 1)) k,
      partDat M N σ D p k = datAt M σ D p (k / N) ((k % N : ℕ) / N) := fun p k => rfl
  have t0 : ∀ k, 0 ≤ (((k % N : ℕ) : ℝ) + 1) / N := fun k => by positivity
  have houter : ∀ k, k < M * N → ¬ (k / N + 1 < M) →
      AngRead.Outer (M * N) σ σ' (partDat M N σ D) (partDat M N σ' D') s k := by
    intro k hk h1
    obtain ⟨g0, g1, g2, -⟩ := part_place hN k
    have hi := part_sector hk
    have hi' : k / N + 1 = M := by omega
    constructor <;> intro r hr
    · exact h.datAt_eq hi r (Or.inr hr)
    · rw [partDat_next hN _ hk, partDat_next hN _ hk]; exact h.datAt_eq hi r (Or.inr hr)
    · exact h.lt_zero hi r (Or.inr hr) g0 g1.le
    · rw [partDat_next hN _ hk, partDat_next hN _ hk]
      exact h.lt_zero hi r (Or.inr hr) (t0 k) g2
    · exact (h.lt_spec hi' r hr g0 g1.le).2
    · rw [partDat_next hN _ hk, partDat_next hN _ hk]; exact (h.lt_spec hi' r hr (t0 k) g2).2
    · exact (h.lt_spec hi' r hr g0 g1.le).1
    · rw [partDat_next hN _ hk, partDat_next hN _ hk]; exact (h.lt_spec hi' r hr (t0 k) g2).1
  have hk₁ : N * (M - 1) + j < M * N := by
    have : N * (M - 1) + N = M * N := by rw [← Nat.mul_succ, Nat.mul_comm]; congr 1; omega
    omega
  have e1 : (N * (M - 1) + j) / N = M - 1 := by
    rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt hj, Nat.add_zero]
  have e2 : (N * (M - 1) + j) % N = j := by rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hj]
  refine AngRead.word_stab (s := s) hG' hk₁ (fun k hk hne => ?_) (houter _ hk₁ (by rw [e1]; omega))
    ⟨?_, ?_⟩ ?_
  · by_cases h1 : k / N + 1 < M
    · left
      obtain ⟨g0, g1, g2, -⟩ := part_place hN k
      have hi := part_sector hk
      constructor <;> intro r
      · exact h.datAt_eq hi r (Or.inl h1)
      · rw [partDat_next hN _ hk, partDat_next hN _ hk]; exact h.datAt_eq hi r (Or.inl h1)
      · exact h.lt_zero hi r (Or.inl h1) g0 g1.le
      · rw [partDat_next hN _ hk, partDat_next hN _ hk]
        exact h.lt_zero hi r (Or.inl h1) (t0 k) g2
    · right
      refine ⟨houter k hk h1, ?_⟩
      have hi := hpart k hk h1
      have hk2 : N * (M - 1) + k % N = k := by rw [← hi]; exact Nat.div_add_mod k N
      have hj' : k % N ≠ j := fun e => hne (by rw [← hk2, e])
      unfold AngRead.Swaps
      rw [partDat_next hN _ hk, partDat_next hN _ hk, hst, hst, hi]
      have h3 : ∀ t, δ t = (datAt M σ' D' 0 (M - 1) t).1 - (datAt M σ' D' s.succ (M - 1) t).1 :=
        fun t => rfl
      rcases lt_or_gt_of_ne hj' with hlt | hlt
      · have h4 : (((k % N : ℕ) : ℝ) + 1) / N ≤ j / N :=
          div_le_div_of_nonneg_right (by exact_mod_cast hlt) hN'.le
        have h5 := hj1.trans_le (hanti h4)
        have h6 := h5.trans_le (hanti (t := ((k % N : ℕ) : ℝ) / N)
          (div_le_div_of_nonneg_right (by linarith) hN'.le))
        rw [h3] at h5 h6
        exact ⟨fun h7 => by linarith [h7.2], fun h7 => by linarith [h7.1]⟩
      · have h4 : ((j : ℝ) + 1) / N ≤ ((k % N : ℕ) : ℝ) / N :=
          div_le_div_of_nonneg_right (by exact_mod_cast hlt) hN'.le
        have h5 := (hanti h4).trans_lt hj2
        have h6 := (hanti (t := ((k % N : ℕ) : ℝ) / N) (t' := (((k % N : ℕ) : ℝ) + 1) / N)
          (div_le_div_of_nonneg_right (by linarith) hN'.le)).trans_lt h5
        rw [h3] at h5 h6
        exact ⟨fun h7 => by linarith [h7.1], fun h7 => by linarith [h7.2]⟩
  · rw [hst, hst, e1, e2]; exact sub_pos.1 hj1
  · rw [partDat_next hN _ hk₁, partDat_next hN _ hk₁, e1, e2]; exact sub_neg.1 hj2
  · intro k hk p q e
    obtain ⟨g0, g1, g2, -⟩ := part_place hN k
    have hi := part_sector hk
    by_cases h1 : k / N + 1 < M ∨ (p ≠ s ∧ q ≠ s)
    · refine Fin.succ_injective _ (hG'.inj k hk p.succ q.succ ?_)
      rw [hst, hst, h.datAt_eq hi p (h1.imp_right And.left), h.datAt_eq hi q (h1.imp_right And.right)]
      exact e
    · push_neg at h1
      have hi' : k / N + 1 = M := by omega
      by_contra hne
      by_cases hp : p = s
      · subst hp
        exact (h.lt_spec hi' q (Ne.symm hne) g0 g1.le).1.ne' e
      · have := h1.2 hp
        subst this
        exact (h.lt_spec hi' p hp g0 g1.le).1.ne e

end NewStrand

/-- **A stabilisation next to the axis stabilises the word.** -/
theorem stab_data (h : AngData M σ d D) (h' : AngData M σ' d D') (hn : NewStrand M σ D σ' D' s) :
    ∃ (K K' : PolygonalLink ℝ (Fin 3 → ℝ)) (u v : List (Fin m × Bool)) (e : Bool),
      GoodEquiv h.link K ∧ GoodEquiv h'.link K' ∧ Reads K (u ++ v) ∧
      Reads K' (u.map up ++ (0, e) :: v.map up) := by
  -- forgetting the new strand
  let φ : (Coord (m + 1) M → ℝ) → Coord m M → ℝ := fun x v => x ((v.1.1.succ, v.1.2), v.2)
  have hφ : Continuous φ := by unfold φ; fun_prop
  have hφ0 : φ (AngData.coords M D') = AngData.coords M D := by
    funext v
    simp only [φ, AngData.coords, hn.dat v.1.1 v.1.2 v.1.2.2]
  have hφ1 : ∀ x p k, dataOf (φ x) p k = dataOf x p.succ k := fun x p k => rfl
  have e1 := h'.eventually_good
  have e2 : ∀ᶠ x in nhds (AngData.coords M D'),
      (∀ p k, k < M → 0 < (dataOf (φ x) p k).1) ∧
        ∀ h' : AngData M σ d (dataOf (φ x)), GoodEquiv h.link h'.link :=
    hφ.continuousAt.eventually (by rw [hφ0]; exact h.eventually_good)
  have lt : ∀ p q k l, k < M → l < M → (D' p k).1 < (D' q l).1 →
      ∀ᶠ x in nhds (AngData.coords M D'), (dataOf x p k).1 < (dataOf x q l).1 := by
    intro p q k l hk hl hlt
    refine (AngData.continuous_dataOf p k).fst.continuousAt.eventually_lt
      (AngData.continuous_dataOf q l).fst.continuousAt ?_
    rw [AngData.dataOf_coords D' p hk, AngData.dataOf_coords D' q hl]; exact hlt
  have hM := h.three
  have e3 : ∀ᶠ x in nhds (AngData.coords M D'), ∀ r (k : Fin M),
      (dataOf x (Fin.succ r) k).1 < (dataOf x 0 k).1 :=
    Filter.eventually_all.2 fun r => Filter.eventually_all.2 fun k => lt _ _ _ _ k.2 k.2 (by
      rw [hn.dat r k k.2]; exact hn.inner r k k.2)
  have e4 : ∀ᶠ x in nhds (AngData.coords M D'), ∀ r, r ≠ s →
      (dataOf x (Fin.succ r) (M - 1)).1 < (dataOf x s.succ (M - 1)).1 := by
    refine Filter.eventually_all.2 fun r => ?_
    by_cases hr : r = s
    · exact Filter.Eventually.of_forall fun _ h => absurd hr h
    · filter_upwards [lt r.succ s.succ (M - 1) (M - 1) (by omega) (by omega) (by
        rw [hn.dat _ _ (by omega), hn.dat _ _ (by omega)]; exact hn.last r hr)] with x hx _ using hx
  have e5 : ∀ᶠ x in nhds (AngData.coords M D'), ∀ r, r ≠ s →
      (dataOf x (Fin.succ (σ r)) 0).1 < (dataOf x (σ s).succ 0).1 := by
    refine Filter.eventually_all.2 fun r => ?_
    by_cases hr : r = s
    · exact Filter.Eventually.of_forall fun _ h => absurd hr h
    · filter_upwards [lt (σ r).succ (σ s).succ 0 0 (by omega) (by omega) (by
        rw [hn.dat _ _ (by omega), hn.dat _ _ (by omega)]; exact hn.first r hr)] with x hx _ using hx
  obtain ⟨δ, hδ, Hδ⟩ := Metric.eventually_nhds_iff.1
    (e1.and (e2.and (e3.and (e4.and e5))))
  obtain ⟨x, hx, hg⟩ := exists_general (σ := σ') hM (AngData.coords M D') hδ
  obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩, c3, c4, c5⟩ :=
    Hδ (y := x) ((dist_pi_lt_iff hδ).2 fun i => by rw [Real.dist_eq]; exact hx i)
  have hn₁ : NewStrand M σ (dataOf (φ x)) σ' (dataOf x) s :=
    ⟨hn.zero, hn.spec, hn.perm, fun r k _ => rfl, fun r k hk => c3 r ⟨k, hk⟩, c4, c5⟩
  have h₁' : AngData M σ' d (dataOf x) := ⟨hM, a1, h.det, h.sec, hg.slabDistinct⟩
  have h₁ : AngData M σ d (dataOf (φ x)) := ⟨hM, b1, h.det, h.sec, hn₁.slab hg.slabDistinct⟩
  obtain ⟨N, hN, hG'⟩ := exists_part_generic hg
  obtain ⟨hG, u, v, e, w, w'⟩ := hn₁.word hM hN hG'
  obtain ⟨h₂, g⟩ := h₁.parts hN
  obtain ⟨h₂', g'⟩ := h₁'.parts hN
  exact ⟨h₂.link, h₂'.link, u, v, e, (b2 h₁).trans g, (a2 h₁').trans g', w ▸ h₂.reads hG,
    w' ▸ h₂'.reads hG'⟩

end QOU.MathlibExt.PL
