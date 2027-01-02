/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.StabData
import BraidKnotOctonion.Topology.PL.ReverseComponents
import BraidKnotOctonion.Topology.PL.ConnectedSum.AffineIsotopy

set_option autoImplicit false

/-!
# Reversing all components of a closed braid reads the word backwards

Turn a closed braid by a half turn about a line that meets the axis at a right angle, and reverse the direction of all strands. The result
turns positively about the axis again. It runs through the half-planes in the opposite order, and each crossing keeps its place among the
strands and its sign. So it reads the word backwards.

* `revDat`, `revDir` : the data of the turned braid,
* `word_reverse` : it reads the word backwards,
* `Reads.exists_reverse` : **a link that reads `l` becomes, with all components reversed, isotopic to a link that reads `l.reverse`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Module

section data

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ}

/-- Change the sign of the second coordinate. -/
def flip₂ (x : ℝ × ℝ) : ℝ × ℝ := (x.1, -x.2)

lemma flip₂_injective : Function.Injective flip₂ := fun x y h => by
  obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
  exact Prod.ext h1 (neg_injective h2)

lemma flip₂_comb (α β : ℝ) (x y : ℝ × ℝ) : α • flip₂ x + β • flip₂ y = flip₂ (α • x + β • y) := by
  ext <;> simp [flip₂]; ring

lemma det2_flip₂ (x y : ℝ × ℝ) : det2 (flip₂ x) (flip₂ y) = det2 y x := by simp [det2, flip₂]; ring

variable (M σ d D) in
/-- The directions of the turned braid. -/
def revDir (k : ℕ) : ℝ × ℝ := flip₂ (if k = 0 then d 0 else d (M - k))

variable (M σ D) in
/-- The data of the turned braid. -/
def revDat (p : Fin (m + 1)) (k : ℕ) : ℝ × ℝ := flip₂ (if k = 0 then D p 0 else D (σ⁻¹ p) (M - k))

lemma revDir_eq {k : ℕ} (hk : k < M) : revDir M d k = flip₂ (angDirNext M d (M - 1 - k)) := by
  unfold revDir angDirNext
  by_cases h : k = 0
  · rw [if_pos h, if_neg (by omega)]
  · rw [if_neg h, if_pos (by omega), show M - 1 - k + 1 = M - k by omega]

lemma revDir_next {k : ℕ} (hk : k < M) : angDirNext M (revDir M d) k = flip₂ (d (M - 1 - k)) := by
  unfold angDirNext revDir
  by_cases h : k + 1 < M
  · rw [if_pos h, if_neg (by omega), show M - (k + 1) = M - 1 - k by omega]
  · rw [if_neg h, if_pos rfl, show M - 1 - k = 0 by omega]

lemma revDat_eq (p : Fin (m + 1)) {k : ℕ} (hk : k < M) : revDat M σ D p k = flip₂ (angDataNext M σ D (σ⁻¹ p) (M - 1 - k)) := by
  unfold revDat angDataNext
  by_cases h : k = 0
  · rw [if_pos h, if_neg (by omega), Equiv.Perm.inv_def, Equiv.apply_symm_apply]
  · rw [if_neg h, if_pos (by omega), show M - 1 - k + 1 = M - k by omega]

lemma revDat_next (p : Fin (m + 1)) {k : ℕ} (hk : k < M) : angDataNext M σ⁻¹ (revDat M σ D) p k = flip₂ (D (σ⁻¹ p) (M - 1 - k)) := by
  unfold angDataNext revDat
  by_cases h : k + 1 < M
  · rw [if_pos h, if_neg (by omega), show M - (k + 1) = M - 1 - k by omega]
  · rw [if_neg h, if_pos rfl, show M - 1 - k = 0 by omega]

/-- **The turned braid is a closed braid.** -/
theorem AngData.reverse (h : AngData M σ d D) : AngData M σ⁻¹ (revDir M d) (revDat M σ D) where
  three := h.three
  pos p k hk := by
    have : 0 < (angDataNext M σ D (σ⁻¹ p) (M - 1 - k)).1 := by
      have := h.three
      unfold angDataNext; split_ifs with h1
      exacts [h.pos _ _ h1, h.pos _ _ (by omega)]
    rw [revDat_eq p hk]; exact this
  det k hk := by rw [revDir_eq hk, revDir_next hk, det2_flip₂]; exact h.det _ (by omega)
  sec := by
    -- the end of a sector is the start of the next one
    let n : ℕ → ℕ := fun j => if j + 1 < M then j + 1 else 0
    have h3 := h.three
    have hn : ∀ j, angDirNext M d j = d (n j) := fun j => by simp only [angDirNext, n]; split_ifs <;> rfl
    have nlt : ∀ j, n j < M := fun j => by simp only [n]; split_ifs <;> omega
    have ninj : ∀ j < M, ∀ j' < M, n j = n j' → j = j' := fun j h1 j' h2 e => by
      simp only [n] at e; split_ifs at e <;> omega
    have mixed : ∀ j < M, ∀ j', ∀ α β α' : ℝ, 0 < α → 0 < β → 0 < α' → α • angDirNext M d j + β • d j = α' • angDirNext M d j' → False := by
      intro j hj j' α β α' ha hb ha' e
      have e1 : j = n j' := h.sec j (n j') hj (nlt _) β α α' 0 hb ha.le ha' le_rfl (by rw [zero_smul, add_zero, ← hn, ← e, add_comm])
      rw [hn j', ← e1] at e
      have h1 := h.det j hj
      obtain ⟨e2, e3⟩ := Prod.ext_iff.1 e
      simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e2 e3
      have : α * det2 (d j) (angDirNext M d j) = 0 := by unfold det2; linear_combination (d j).1 * e3 - (d j).2 * e2
      exact (mul_pos ha h1).ne' this
    intro k k' hk hk' α β α' β' ha hb ha' hb' e
    rw [revDir_eq hk, revDir_next hk, revDir_eq hk', revDir_next hk', flip₂_comb, flip₂_comb] at e
    have e := flip₂_injective e
    suffices h : M - 1 - k = M - 1 - k' by omega
    rcases hb.eq_or_lt with rfl | hb <;> rcases hb'.eq_or_lt with rfl | hb'
    · rw [zero_smul, add_zero, zero_smul, add_zero, hn, hn] at e
      exact ninj _ (by omega) _ (by omega) (h.sec _ _ (nlt _) (nlt _) α 0 α' 0 ha le_rfl ha' le_rfl (by simpa using e))
    · rw [zero_smul, add_zero] at e
      exact (mixed _ (by omega) _ _ _ _ ha' hb' ha e.symm).elim
    · rw [zero_smul, add_zero] at e
      exact (mixed _ (by omega) _ _ _ _ ha hb ha' e).elim
    · exact h.sec _ _ (by omega) (by omega) β α β' α' hb ha.le hb' ha'.le (by rw [add_comm, e, add_comm])
  slab := by
    intro k hk t ht p p' e
    rw [revDat_eq p hk, revDat_eq p' hk, revDat_next p hk, revDat_next p' hk, flip₂_comb, flip₂_comb] at e
    have e := flip₂_injective e
    refine σ⁻¹.injective (h.slab (M - 1 - k) (by omega) (1 - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩ _ _ ?_)
    rw [sub_sub_cancel, add_comm, e, add_comm]

end data

namespace AngRead

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → ℝ × ℝ}

lemma swaps_reverse {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    Swaps M σ⁻¹ (revDat M σ D) k p q ↔ Swaps M σ D (M - 1 - k) (σ⁻¹ q) (σ⁻¹ p) := by
  unfold Swaps
  rw [revDat_eq p hk, revDat_eq q hk, revDat_next p hk, revDat_next q hk]
  exact and_comm

theorem Generic.reverse (h : Generic M σ D) : Generic M σ⁻¹ (revDat M σ D) where
  inj k hk p q e := by
    rw [revDat_eq p hk, revDat_eq q hk] at e
    exact σ⁻¹.injective (h.next_inj (by omega) e)
  one k hk p q p' q' h1 h2 := by
    obtain ⟨e1, e2⟩ := h.one _ (by omega) _ _ _ _ ((swaps_reverse hk p q).1 h1) ((swaps_reverse hk p' q').1 h2)
    exact ⟨σ⁻¹.injective e2, σ⁻¹.injective e1⟩

/-- The strand that is inside after a swap has the rank of the one that was inside before. -/
lemma Swaps.rank_next (hG : Generic M σ D) {k : ℕ} (hk : k < M) {a b : Fin (m + 1)} (h : Swaps M σ D k a b) :
    (Finset.univ.filter fun r => (angDataNext M σ D b k).1 < (angDataNext M σ D r k).1).card = rank D k a := by
  unfold rank
  congr 1
  ext r
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro h1
    have hrb : r ≠ b := by rintro rfl; exact lt_irrefl _ h1
    have hra : r ≠ a := by rintro rfl; exact lt_asymm h1 h.2
    have h2 : (D b k).1 < (D r k).1 := by
      rcases lt_trichotomy (D b k).1 (D r k).1 with e | e | e
      · exact e
      · exact absurd (hG.inj k hk _ _ e).symm hrb
      · exact absurd (h.unique hG hk ⟨e, h1⟩).2 hrb.symm
    rcases lt_trichotomy (D a k).1 (D r k).1 with e | e | e
    · exact e
    · exact absurd (hG.inj k hk _ _ e).symm hra
    · exact (h.no_between hG hk h2 e).elim
  · intro h1
    have hra : r ≠ a := by rintro rfl; exact lt_irrefl _ h1
    have hrb : r ≠ b := by rintro rfl; exact lt_asymm h1 h.1
    rcases lt_trichotomy (angDataNext M σ D b k).1 (angDataNext M σ D r k).1 with e | e | e
    · exact e
    · exact absurd (hG.next_inj hk e).symm hrb
    · exact absurd (h.unique hG hk ⟨h.1.trans h1, e⟩).1 hra.symm

/-- **The crossing of a sector of the turned braid.** -/
theorem letter_reverse (h : Generic M σ D) {k : ℕ} (hk : k < M) :
    letter (M := M) (σ := σ⁻¹) (D := revDat M σ D) k = letter (M := M) (σ := σ) (D := D) (M - 1 - k) := by
  by_cases hs : ∃ a b, Swaps M σ D (M - 1 - k) a b
  · obtain ⟨a, b, hs⟩ := hs
    have hs' : Swaps M σ⁻¹ (revDat M σ D) k (σ b) (σ a) := (swaps_reverse hk _ _).2 (by simpa using hs)
    rw [letter_of_swaps h.reverse hk hs', letter_of_swaps h (by omega) hs]
    have e1 : rank (revDat M σ D) k (σ b) = rank D (M - 1 - k) a := by
      rw [← hs.rank_next h (by omega)]
      unfold rank
      refine Finset.card_equiv σ⁻¹ fun r => ?_
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rw [revDat_eq _ hk, revDat_eq _ hk, Equiv.Perm.inv_def, Equiv.symm_apply_apply]; rfl
    have e2 : innerOver M σ⁻¹ (revDat M σ D) k (σ b) (σ a) = innerOver M σ D (M - 1 - k) a b := by
      unfold innerOver
      rw [revDat_eq _ hk, revDat_eq _ hk, revDat_next _ hk, revDat_next _ hk, Equiv.Perm.inv_def, Equiv.symm_apply_apply, Equiv.symm_apply_apply]
      congr 2
      simp only [det2, flip₂]; ring
    rw [e2]; congr 2; exact Fin.ext e1
  · push_neg at hs
    rw [letter_of_not _ hs, letter_of_not _ fun p q h' => hs _ _ ((swaps_reverse hk p q).1 h')]

/-- **The turned braid reads the word backwards.** -/
theorem word_reverse (h : Generic M σ D) : word M σ⁻¹ (revDat M σ D) = (word M σ D).reverse := by
  unfold word
  have hr : (List.range M).reverse = (List.range M).map (M - 1 - ·) := by
    rw [List.range_eq_range', List.reverse_range']; simp [List.range_eq_range']
  rw [← List.filterMap_reverse, hr, List.filterMap_map]
  refine List.filterMap_congr fun k hk => ?_
  exact letter_reverse h (List.mem_range.1 hk)

end AngRead

/-- A half turn about the first axis. -/
noncomputable def halfTurn : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) := LinearMap.pi fun i => ((![1, -1, -1] : Fin 3 → ℝ) i • LinearMap.id) ∘ₗ LinearMap.proj i

lemma det_halfTurn : LinearMap.det halfTurn = 1 := by
  rw [halfTurn, LinearMap.det_pi, Fin.prod_univ_three]
  simp only [LinearMap.det_smul, LinearMap.det_id, finrank_self]
  simp

/-- **Reversing all components of a closed braid.** A link that reads `l` becomes, with all components reversed, isotopic to a link that
reads `l.reverse`. -/
theorem Reads.exists_reverse {m : ℕ} {L : PolygonalLink ℝ (Fin 3 → ℝ)} {l : List (Fin m × Bool)} (h : Reads L l) :
    ∃ N, DeltaEquiv (L.revComps fun _ => True) N ∧ Reads N l.reverse := by
  obtain ⟨M, hM, σ, d, D, hi, hpos, hdet, hsec, hG, hL, rfl⟩ := h
  have A : AngData M σ d D := ⟨hM, hpos, hdet, hsec, slabDistinct_of_passInjective _ _ _ _ hpos hi⟩
  have hR := A.reverse.reads hG.reverse
  rw [AngRead.word_reverse hG] at hR
  refine ⟨A.reverse.link, deltaEquiv_affine (g := halfTurn.toAffineMap) (by simp) (by
    rw [LinearMap.toAffineMap_linear, det_halfTurn]; exact one_pos) ?_, hR⟩
  have hv : ∀ p k, k < M → angVert (revDir M d) (revDat M σ D) p k = halfTurn (passNext M σ (angVert d D) (σ⁻¹ p) (M - 1 - k)) := by
    intro p k hk
    rw [angVert_passNext]
    unfold angVert
    rw [revDir_eq hk, revDat_eq p hk]
    ext i; fin_cases i <;> simp [halfTurn, flip₂]
  have hv' : ∀ p k, k < M → passNext M σ⁻¹ (angVert (revDir M d) (revDat M σ D)) p k = halfTurn (angVert d D (σ⁻¹ p) (M - 1 - k)) := by
    intro p k hk
    rw [angVert_passNext, revDir_next hk, revDat_next p hk]
    unfold angVert
    ext i; fin_cases i <;> simp [halfTurn, flip₂]
  have hL' : L.dedges = angEdges M σ d D := hL.trans A.link_dedges
  rw [A.reverse.link_dedges]
  ext ⟨x, y⟩
  constructor
  · rintro ⟨p, k, hk, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    obtain ⟨i, hi⟩ : (angVert d D (σ⁻¹ p) (M - 1 - k), passNext M σ (angVert d D) (σ⁻¹ p) (M - 1 - k)) ∈ L.dedges := by
      rw [hL']; exact ⟨_, _, by omega, rfl⟩
    exact ⟨(_, _), (mem_dedges_revComps _ _).2 ⟨i, .inl ⟨trivial, hi⟩⟩, Prod.ext (hv p k hk).symm (hv' p k hk).symm⟩
  · rintro ⟨⟨a, b⟩, h, e⟩
    obtain ⟨i, ⟨-, h⟩ | ⟨h, -⟩⟩ := (mem_dedges_revComps _ _).1 h
    swap; · exact (h trivial).elim
    have h : (b, a) ∈ L.dedges := ⟨i, h⟩
    rw [hL'] at h
    obtain ⟨p, k, hk, h⟩ := h
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    refine ⟨σ p, M - 1 - k, by omega, e.symm.trans ?_⟩
    rw [hv _ _ (by omega), hv' _ _ (by omega), Equiv.Perm.inv_def, Equiv.symm_apply_apply, show M - 1 - (M - 1 - k) = k by omega]; rfl

end QOU.MathlibExt.PL
