/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathSame

set_option autoImplicit false

/-!
# The word is locally constant near generic data

Part of the path half of the hard direction of Markov's theorem. Near the data of a generic angular
closed braid every data are generic and read the same word (`AngData.eventually_word`).

The word is read from three things: which pairs of strands swap in a sector, the rank of the inner
strand, and the sign of the swap. On every half-plane the heights `Y` of the strands are distinct,
so the order of the strands at both ends of a sector, hence the swaps and the ranks, do not change
under a small change of the data. At a swap the sign is the sign of a `det2` that is not zero: if
it were, the two strands would meet inside the sector, which slab-distinctness forbids
(`det2_ne_zero_of_swaps`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AngRead

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ}

/-- **At a swap the sign is not degenerate**: the two strands of a swap do not meet, so the
`det2` of their differences at the two ends of the sector is not zero. -/
lemma det2_ne_zero_of_swaps (hs : SlabDistinct M σ D) {k : ℕ} (hk : k < M) {p q : Fin (m + 1)}
    (h : Swaps M σ D k p q) :
    det2 ((D p k).1 - (D q k).1, (D p k).2 - (D q k).2)
      ((angDataNext M σ D p k).1 - (angDataNext M σ D q k).1,
        (angDataNext M σ D p k).2 - (angDataNext M σ D q k).2) ≠ 0 := by
  intro e
  set a : ℝ × ℝ := ((D p k).1 - (D q k).1, (D p k).2 - (D q k).2)
  set b : ℝ × ℝ := ((angDataNext M σ D p k).1 - (angDataNext M σ D q k).1,
    (angDataNext M σ D p k).2 - (angDataNext M σ D q k).2)
  have ha : 0 < a.1 := sub_pos.2 h.1
  have hb : b.1 < 0 := sub_neg.2 h.2
  set δ := a.1 - b.1 with hδd
  have hden : 0 < δ := by linarith
  set τ := a.1 / δ with hτ
  have hτ0 : 0 ≤ τ := div_nonneg ha.le hden.le
  have hτ1 : τ ≤ 1 := (div_le_one hden).2 (by linarith)
  have e1 : δ * τ = a.1 := mul_div_cancel₀ _ hden.ne'
  refine h.ne (hs k hk τ ⟨hτ0, hτ1⟩ p q ?_)
  have e' : a.1 * b.2 - a.2 * b.1 = 0 := e
  have z1 : (1 - τ) * a.1 + τ * b.1 = 0 := by
    have : δ * ((1 - τ) * a.1 + τ * b.1) = 0 := by linear_combination (b.1 - a.1) * e1 + a.1 * hδd
    exact (mul_eq_zero.1 this).resolve_left hden.ne'
  have z2 : (1 - τ) * a.2 + τ * b.2 = 0 := by
    have : δ * ((1 - τ) * a.2 + τ * b.2) = 0 := by
      linear_combination (b.2 - a.2) * e1 + a.2 * hδd + e'
    exact (mul_eq_zero.1 this).resolve_left hden.ne'
  ext
  · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    simp only [a, b] at z1; linarith
  · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    simp only [a, b] at z2; linarith

/-- The strict order of two values is kept by every point near enough. -/
lemma eventually_lt_iff {X : Type*} [TopologicalSpace X] {f g : X → ℝ} (hf : Continuous f)
    (hg : Continuous g) {x₀ : X} (hne : f x₀ ≠ g x₀) :
    ∀ᶠ x in nhds x₀, (f x < g x ↔ f x₀ < g x₀) := by
  rcases lt_or_gt_of_ne hne with h | h
  · filter_upwards [hf.continuousAt.eventually_lt hg.continuousAt h] with x hx
    exact ⟨fun _ => h, fun _ => hx⟩
  · filter_upwards [hg.continuousAt.eventually_lt hf.continuousAt h] with x hx
    exact ⟨fun h' => absurd (h'.trans hx) (lt_irrefl _), fun h' => absurd (h'.trans h) (lt_irrefl _)⟩

/-- **Near generic data the word does not change.** -/
theorem AngData.eventually_word (h : AngData M σ d D) (hG : AngRead.Generic M σ D) :
    ∀ᶠ x in nhds (AngData.coords M D),
      AngRead.Generic M σ (dataOf x) ∧ AngRead.word M σ (dataOf x) = AngRead.word M σ D := by
  have hM0 : 0 < M := by have := h.three; omega
  have hd : ∀ (p : Fin (m + 1)) (k : Fin M), dataOf (AngData.coords M D) p k = D p k :=
    fun p k => AngData.dataOf_coords D p k.2
  have hn : ∀ (p : Fin (m + 1)) (k : Fin M),
      angDataNext M σ (dataOf (AngData.coords M D)) p k = angDataNext M σ D p k :=
    fun p k => angDataNext_dataOf_coords hM0 D p k
  -- the next half-plane is a half-plane, so the heights there are distinct too
  have hinjn : ∀ (k : Fin M) (p q : Fin (m + 1)), p ≠ q →
      (angDataNext M σ D p k).1 ≠ (angDataNext M σ D q k).1 := by
    intro k p q hpq e
    unfold angDataNext at e
    split_ifs at e with h1
    · exact hpq (hG.inj _ h1 p q e)
    · exact hpq (σ.injective (hG.inj 0 hM0 _ _ e))
  -- the order at the start, the order at the end, and the sign at a swap are kept
  have hS : ∀ (k : Fin M) (p q : Fin (m + 1)), ∀ᶠ x in nhds (AngData.coords M D),
      ((dataOf x q k).1 < (dataOf x p k).1 ↔ (D q k).1 < (D p k).1) ∧
      ((angDataNext M σ (dataOf x) p k).1 < (angDataNext M σ (dataOf x) q k).1 ↔
        (angDataNext M σ D p k).1 < (angDataNext M σ D q k).1) ∧
      (Swaps M σ D k p q → innerOver M σ (dataOf x) k p q = innerOver M σ D k p q) := by
    intro k p q
    by_cases hpq : p = q
    · subst hpq
      refine Filter.Eventually.of_forall fun x => ⟨by simp, by simp, fun hs => (hs.ne rfl).elim⟩
    have c1 := eventually_lt_iff (x₀ := AngData.coords M D)
      ((AngData.continuous_dataOf q k).fst) ((AngData.continuous_dataOf p k).fst)
      (by rw [hd, hd]; exact fun e => hpq (hG.inj k k.2 p q e.symm))
    have c2 := eventually_lt_iff (x₀ := AngData.coords M D)
      ((continuous_angDataNext_dataOf (σ := σ) p k).fst)
      ((continuous_angDataNext_dataOf (σ := σ) q k).fst)
      (by rw [hn, hn]; exact hinjn k p q hpq)
    have hdet : Continuous fun x : Coord m M → ℝ =>
        det2 ((dataOf x p k).1 - (dataOf x q k).1, (dataOf x p k).2 - (dataOf x q k).2)
          ((angDataNext M σ (dataOf x) p k).1 - (angDataNext M σ (dataOf x) q k).1,
            (angDataNext M σ (dataOf x) p k).2 - (angDataNext M σ (dataOf x) q k).2) := by
      unfold det2
      have a := AngData.continuous_dataOf (M := M) p k
      have b := AngData.continuous_dataOf (M := M) q k
      have c := continuous_angDataNext_dataOf (M := M) (σ := σ) p k
      have e := continuous_angDataNext_dataOf (M := M) (σ := σ) q k
      exact ((a.fst.sub b.fst).mul (c.snd.sub e.snd)).sub ((a.snd.sub b.snd).mul (c.fst.sub e.fst))
    by_cases hsw : Swaps M σ D k p q
    · have hne := det2_ne_zero_of_swaps h.slab k.2 hsw
      have c3 := eventually_lt_iff (x₀ := AngData.coords M D) continuous_const hdet
        (by simp only [hd, hn]; exact hne.symm)
      filter_upwards [c1, c2, c3] with x h1 h2 h3
      refine ⟨by rw [hd, hd] at h1; exact h1, by rw [hn, hn] at h2; exact h2, fun _ => ?_⟩
      unfold innerOver
      simp only [hd, hn] at h3
      exact decide_eq_decide.2 h3
    · filter_upwards [c1, c2] with x h1 h2
      exact ⟨by rw [hd, hd] at h1; exact h1, by rw [hn, hn] at h2; exact h2, fun hs => (hsw hs).elim⟩
  have hall := Filter.eventually_all.2 fun k => Filter.eventually_all.2 fun p =>
    Filter.eventually_all.2 fun q => hS k p q
  filter_upwards [hall] with x hx
  have hsw : ∀ k, k < M → ∀ p q, Swaps M σ (dataOf x) k p q ↔ Swaps M σ D k p q := fun k hk p q => by
    unfold Swaps
    rw [(hx ⟨k, hk⟩ p q).1, (hx ⟨k, hk⟩ p q).2.1]
  have hrank : ∀ k, k < M → ∀ p, rank (dataOf x) k p = rank D k p := fun k hk p => by
    unfold rank
    congr 1
    ext r
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact (hx ⟨k, hk⟩ r p).1
  have hG' : AngRead.Generic M σ (dataOf x) := by
    refine ⟨fun k hk p q e => ?_, fun k hk p q p' q' h1 h2 =>
      hG.one k hk p q p' q' ((hsw k hk p q).1 h1) ((hsw k hk p' q').1 h2)⟩
    by_contra hpq
    rcases lt_or_gt_of_ne (fun e' => hpq (hG.inj k hk p q e')) with h' | h'
    · have := (hx ⟨k, hk⟩ q p).1.2 h'; rw [e] at this; exact lt_irrefl _ this
    · have := (hx ⟨k, hk⟩ p q).1.2 h'; rw [e] at this; exact lt_irrefl _ this
  refine ⟨hG', ?_⟩
  unfold word
  refine List.filterMap_congr fun k hk => ?_
  have hk' : k < M := List.mem_range.1 hk
  by_cases hs : ∃ p q, Swaps M σ D k p q
  · obtain ⟨p, q, hpq⟩ := hs
    rw [letter_of_swaps hG' hk' ((hsw k hk' p q).2 hpq), letter_of_swaps hG hk' hpq,
      (hx ⟨k, hk'⟩ p q).2.2 hpq]
    congr 3
    exact hrank k hk' p
  · rw [letter_of_not k fun p q h' => hs ⟨p, q, (hsw k hk' p q).1 h'⟩,
      letter_of_not k fun p q h' => hs ⟨p, q, h'⟩]

end QOU.MathlibExt.PL
