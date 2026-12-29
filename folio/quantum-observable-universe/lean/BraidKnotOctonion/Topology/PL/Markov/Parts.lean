/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Generic

set_option autoImplicit false

/-!
# Every closed braid is isotopic to one whose braid word can be read

**Every closed braid with a component is joined, by isotopy steps through closed braids, to a link
that reads a braid word** (`PolygonalLink.IsBraided.exists_reads`).

1. Cut the closed braid by half-planes through the axis (`exists_angular_good`).
2. Move its data into general position (`exists_general_good`).
3. Cut every sector into `N` equal parts. When `N` is large, two places in which strands have equal
   `Y` are not in the same part, and for infinitely many `N` none of them is on one of the new
   half-planes (`exists_parts`). Then every new sector has at most one swapping pair.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {m : ℕ}

/-! ## The number of parts -/

/-- **A number of parts** for finitely many places: no place that is not an integer is a multiple of
`1 / N`, and two different places are more than `1 / N` apart. -/
theorem exists_parts (C : Finset ℝ) : ∃ N : ℕ, 1 ≤ N ∧
    (∀ c ∈ C, (∀ z : ℤ, c ≠ z) → ∀ j : ℕ, (N : ℝ) * c ≠ j) ∧
    ∀ c ∈ C, ∀ c' ∈ C, c ≠ c' → 1 < (N : ℝ) * |c - c'| := by
  -- a common denominator of the rational places
  have h1 : ∃ K : ℕ, 1 ≤ K ∧ ∀ c ∈ C, (∃ n : ℕ, 1 ≤ n ∧ ∃ z : ℤ, (n : ℝ) * c = z) →
      ∃ z : ℤ, (K : ℝ) * c = z := by
    induction C using Finset.induction_on with
    | empty => exact ⟨1, le_rfl, by simp⟩
    | insert c C _ ih =>
      obtain ⟨K, hK, h⟩ := ih
      by_cases hc : ∃ n : ℕ, 1 ≤ n ∧ ∃ z : ℤ, (n : ℝ) * c = z
      · obtain ⟨n, hn, z, hz⟩ := hc
        refine ⟨K * n, Nat.mul_pos hK hn, fun c' hc' hr => ?_⟩
        rcases Finset.mem_insert.1 hc' with rfl | hc'
        · exact ⟨K * z, by push_cast; rw [mul_assoc, hz]⟩
        · obtain ⟨z', hz'⟩ := h c' hc' hr
          exact ⟨n * z', by push_cast; rw [← hz']; ring⟩
      · refine ⟨K, hK, fun c' hc' hr => ?_⟩
        rcases Finset.mem_insert.1 hc' with rfl | hc'
        · exact absurd hr hc
        · exact h c' hc' hr
  obtain ⟨K, hK, h1⟩ := h1
  -- a bound for the distances
  have h2 : ∀ S : Finset (ℝ × ℝ), ∃ B : ℕ, ∀ c ∈ S, c.1 ≠ c.2 → 1 < (B : ℝ) * |c.1 - c.2| := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert c S _ ih =>
      obtain ⟨B, hB⟩ := ih
      obtain ⟨B', hB'⟩ := exists_nat_gt (1 / |c.1 - c.2|)
      refine ⟨B + B', fun c' hc' hne => ?_⟩
      have hp : 0 < |c'.1 - c'.2| := abs_pos.2 (sub_ne_zero.2 hne)
      push_cast
      rcases Finset.mem_insert.1 hc' with rfl | hc'
      · rw [div_lt_iff₀ hp] at hB'
        nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) B) hp.le]
      · nlinarith [hB c' hc' hne, mul_nonneg (Nat.cast_nonneg (α := ℝ) B') hp.le]
  obtain ⟨B, hB⟩ := h2 (C ×ˢ C)
  refine ⟨1 + K * B, by omega, fun c hc hz j hj => ?_, fun c hc c' hc' hne => ?_⟩
  · obtain ⟨z, hz'⟩ := h1 c hc ⟨1 + K * B, by omega, j, by exact_mod_cast hj⟩
    refine hz (j - B * z) ?_
    push_cast at hj ⊢
    linear_combination hj - (B : ℝ) * hz'
  · have h3 := hB (c, c') (Finset.mk_mem_product hc hc') hne
    have hp : 0 ≤ |c - c'| := abs_nonneg _
    have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
    have hB' : (0 : ℝ) ≤ B := Nat.cast_nonneg _
    push_cast
    have : (B : ℝ) * |c - c'| ≤ K * (B * |c - c'|) := le_mul_of_one_le_left (by positivity) hK'
    nlinarith

/-! ## Cutting the sectors -/

section
variable (M N : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ) (D : Fin (m + 1) → ℕ → ℝ × ℝ)

/-- The directions of the new half-planes. -/
noncomputable def partDir (k : ℕ) : ℝ × ℝ := dirAt M d (k / N) ((k % N : ℕ) / N)

/-- The data on the new half-planes. -/
noncomputable def partDat (p : Fin (m + 1)) (k : ℕ) : ℝ × ℝ :=
  datAt M σ D p (k / N) ((k % N : ℕ) / N)

variable {M N σ d D}

/-- The end of a part is the start of the next one. -/
lemma part_next {A : Type*} (hN : 1 ≤ N) (s : ℕ → ℝ → A) (z : A)
    (h1 : ∀ i, i + 1 < M → s i 1 = s (i + 1) 0) (h2 : ∀ i, i + 1 = M → s i 1 = z) {k : ℕ}
    (hk : k < M * N) :
    (if k + 1 < M * N then s ((k + 1) / N) (((k + 1) % N : ℕ) / N) else z) =
      s (k / N) (((k % N : ℕ) + 1) / N) := by
  have hN' : (N : ℝ) ≠ 0 := by positivity
  have hi : k / N < M := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm] at hk)
  have hj : k % N < N := Nat.mod_lt _ (by omega)
  have hkk : N * (k / N) + k % N = k := Nat.div_add_mod k N
  set i := k / N
  set j := k % N
  by_cases hj1 : j + 1 < N
  · have e : k + 1 = N * i + (j + 1) := by omega
    have h3 : k + 1 < M * N := by
      have : N * (i + 1) ≤ N * M := Nat.mul_le_mul_left _ hi
      rw [Nat.mul_comm M N]; rw [Nat.mul_add] at this; omega
    rw [if_pos h3, e, Nat.mul_add_div (by omega), Nat.div_eq_of_lt hj1, Nat.mul_add_mod,
      Nat.mod_eq_of_lt hj1, Nat.add_zero]
    push_cast; rfl
  · have hj2 : j + 1 = N := by omega
    have e : k + 1 = N * (i + 1) := by rw [Nat.mul_add]; omega
    have e1 : ((j : ℝ) + 1) / N = 1 := by
      rw [div_eq_one_iff_eq hN']; exact_mod_cast hj2
    rw [e1]
    split_ifs with h3
    · have : i + 1 < M := by
        rw [e, Nat.mul_comm M N] at h3; exact lt_of_mul_lt_mul_left h3 (Nat.zero_le _)
      rw [e, Nat.mul_div_cancel_left _ (by omega), Nat.mul_mod_right, h1 i this]
      simp
    · refine (h2 i ?_).symm
      by_contra hne
      refine h3 ?_
      rw [e, Nat.mul_comm M N]
      exact Nat.mul_lt_mul_of_pos_left (by omega) (by omega)

lemma dirAt_zero (i : ℕ) : dirAt M d i 0 = d i := by simp [dirAt]
lemma dirAt_one (i : ℕ) : dirAt M d i 1 = angDirNext M d i := by simp [dirAt]
lemma datAt_zero (p : Fin (m + 1)) (i : ℕ) : datAt M σ D p i 0 = D p i := by simp [datAt]
lemma datAt_one (p : Fin (m + 1)) (i : ℕ) : datAt M σ D p i 1 = angDataNext M σ D p i := by
  simp [datAt]

lemma partDir_next (hN : 1 ≤ N) {k : ℕ} (hk : k < M * N) :
    angDirNext (M * N) (partDir M N d) k = dirAt M d (k / N) (((k % N : ℕ) + 1) / N) := by
  refine part_next (z := partDir M N d 0) hN (dirAt M d) (fun i hi => ?_) (fun i hi => ?_) hk
  · rw [dirAt_one, dirAt_zero, angDirNext, if_pos hi]
  · rw [dirAt_one, angDirNext, if_neg (by omega)]
    simp [partDir, dirAt_zero]

lemma partDat_next (hN : 1 ≤ N) (p : Fin (m + 1)) {k : ℕ} (hk : k < M * N) :
    angDataNext (M * N) σ (partDat M N σ D) p k =
      datAt M σ D p (k / N) (((k % N : ℕ) + 1) / N) := by
  refine part_next (z := partDat M N σ D (σ p) 0) hN (datAt M σ D p) (fun i hi => ?_)
    (fun i hi => ?_) hk
  · rw [datAt_one, datAt_zero, angDataNext, if_pos hi]
  · rw [datAt_one, angDataNext, if_neg (by omega)]
    simp [partDat, datAt_zero]

/-- The place of a new half-plane. -/
lemma part_place (hN : 1 ≤ N) (k : ℕ) : 0 ≤ ((k % N : ℕ) : ℝ) / N ∧ ((k % N : ℕ) : ℝ) / N < 1 ∧
    (((k % N : ℕ) : ℝ) + 1) / N ≤ 1 ∧
    (((k % N : ℕ) : ℝ) + 1) / N = ((k % N : ℕ) : ℝ) / N + 1 / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hj : k % N < N := Nat.mod_lt _ (by omega)
  have hj' : ((k % N : ℕ) : ℝ) + 1 ≤ N := by exact_mod_cast hj
  exact ⟨by positivity, by rw [div_lt_one hN']; linarith, by rw [div_le_one hN']; exact hj',
    add_div _ _ _⟩

lemma part_sector {k : ℕ} (hk : k < M * N) : k / N < M :=
  Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm] at hk)

lemma det2_dirAt (i : ℕ) (t t' : ℝ) :
    det2 (dirAt M d i t) (dirAt M d i t') = (t' - t) * det2 (d i) (angDirNext M d i) := by
  simp only [det2, dirAt, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

/-- **The new sectors are disjoint.** -/
theorem part_sectorsDisjoint (hN : 1 ≤ N) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    (hsec : SectorsDisjoint M d) : SectorsDisjoint (M * N) (partDir M N d) := by
  intro k k' hk hk' α β α' β' hα hβ hα' hβ' h
  rw [partDir_next hN hk, partDir_next hN hk', partDir, partDir] at h
  obtain ⟨g0, g1, g2, g3⟩ := part_place hN k
  obtain ⟨g0', g1', g2', g3'⟩ := part_place hN k'
  have hi := part_sector hk
  have hi' := part_sector hk'
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hinv : (0 : ℝ) < 1 / N := by positivity
  have hkk := Nat.div_add_mod k N
  have hkk' := Nat.div_add_mod k' N
  set i := k / N
  set i' := k' / N
  set t : ℝ := ((k % N : ℕ) : ℝ) / N with ht
  set t' : ℝ := ((k' % N : ℕ) : ℝ) / N with ht'
  rw [g3] at h g2
  rw [g3'] at h g2'
  have e : ∀ (i : ℕ) (α β t s : ℝ), α • dirAt M d i t + β • dirAt M d i s =
      (α * (1 - t) + β * (1 - s)) • d i + (α * t + β * s) • angDirNext M d i := by
    intro i α β t s
    unfold dirAt; module
  rw [e, e] at h
  have hii : i = i' := hsec i i' hi hi' _ _ _ _
    (add_pos_of_pos_of_nonneg (mul_pos hα (by linarith)) (mul_nonneg hβ (by linarith)))
    (add_nonneg (mul_nonneg hα.le g0) (mul_nonneg hβ (by linarith)))
    (add_pos_of_pos_of_nonneg (mul_pos hα' (by linarith)) (mul_nonneg hβ' (by linarith)))
    (add_nonneg (mul_nonneg hα'.le g0') (mul_nonneg hβ' (by linarith))) h
  rw [← hii] at h hkk'
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h1 h2
  obtain ⟨e1, e2⟩ := eq_zero_of_det2 (hdet i hi).ne'
    (s := α * (1 - t) + β * (1 - (t + 1 / N)) - (α' * (1 - t') + β' * (1 - (t' + 1 / N))))
    (t := α * t + β * (t + 1 / N) - (α' * t' + β' * (t' + 1 / N)))
    (by linear_combination h1) (by linear_combination h2)
  have e3 : α + β = α' + β' := by linear_combination e1 + e2
  -- the two parts share a place
  have k1 : t < t' + 1 / N := by
    by_contra hc
    push_neg at hc
    nlinarith [mul_nonneg hβ hinv.le, mul_pos hα' hinv, mul_nonneg hα.le (sub_nonneg.2 hc),
      mul_nonneg hβ (sub_nonneg.2 hc)]
  have k2 : t' < t + 1 / N := by
    by_contra hc
    push_neg at hc
    nlinarith [mul_nonneg hβ' hinv.le, mul_pos hα hinv, mul_nonneg hα'.le (sub_nonneg.2 hc),
      mul_nonneg hβ' (sub_nonneg.2 hc)]
  rw [ht, ht', ← add_div, div_lt_div_iff_of_pos_right hN'] at k1 k2
  have k1' : k % N < k' % N + 1 := by exact_mod_cast k1
  have k2' : k' % N < k % N + 1 := by exact_mod_cast k2
  have : k % N = k' % N := by omega
  rw [← hkk, ← hkk', this]

/-- The strands stay slab-distinct. -/
theorem part_slabDistinct (hN : 1 ≤ N) (h : SlabDistinct M σ D) :
    SlabDistinct (M * N) σ (partDat M N σ D) := by
  intro k hk s hs p p' e
  rw [partDat_next hN p hk, partDat_next hN p' hk, partDat, partDat] at e
  obtain ⟨g0, g1, g2, g3⟩ := part_place hN k
  set t : ℝ := ((k % N : ℕ) : ℝ) / N
  set t' : ℝ := (((k % N : ℕ) : ℝ) + 1) / N
  have key : ∀ p, (1 - s) • datAt M σ D p (k / N) t + s • datAt M σ D p (k / N) t' =
      (1 - ((1 - s) * t + s * t')) • D p (k / N) +
        ((1 - s) * t + s * t') • angDataNext M σ D p (k / N) := fun p => by
    unfold datAt; module
  rw [key, key] at e
  refine h (k / N) (part_sector hk) _ ⟨?_, ?_⟩ p p' e
  · have h1 : 0 ≤ 1 - s := by linarith [hs.2]
    have h2 : 0 ≤ t' := by
      have : (0 : ℝ) ≤ 1 / N := by positivity
      linarith
    have := mul_nonneg h1 g0
    have := mul_nonneg hs.1 h2
    linarith
  · nlinarith [hs.1, hs.2, mul_nonneg (sub_nonneg.2 hs.2) (sub_nonneg.2 g1.le),
      mul_nonneg hs.1 (sub_nonneg.2 g2)]

/-- **A new vertex** is a point of an old edge. -/
lemma angVert_place (hY : ∀ p k, k < M → 0 < (D p k).1) (p : Fin (m + 1)) {i : ℕ} (hi : i < M)
    {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    angPt (dirAt M d i t) (datAt M σ D p i t) =
    pt (angVert d D p i) (passNext M σ (angVert d D) p i)
      (t * (angDataNext M σ D p i).1 / (datAt M σ D p i t).1) := by
  have a := (hY p i hi).ne'
  have b := (next_pos (σ := σ) hY p hi).ne'
  have c := (datAt_pos (σ := σ) hY p hi h0 h1).ne'
  have e : (datAt M σ D p i t).1 = (1 - t) * (D p i).1 + t * (angDataNext M σ D p i).1 := by
    simp [datAt]
  rw [angVert_passNext]
  have key : ∀ u v : ℝ, (datAt M σ D p i t).1⁻¹ * ((1 - t) * u + t * v) =
      (D p i).1⁻¹ * u + t * (angDataNext M σ D p i).1 / (datAt M σ D p i t).1 *
        ((angDataNext M σ D p i).1⁻¹ * v - (D p i).1⁻¹ * u) := by
    intro u v
    set Y := (datAt M σ D p i t).1
    set A := (D p i).1
    set B := (angDataNext M σ D p i).1
    have h2 : A * A⁻¹ = 1 := mul_inv_cancel₀ a
    have h3 : B * B⁻¹ = 1 := mul_inv_cancel₀ b
    have h4 : Y * Y⁻¹ = 1 := mul_inv_cancel₀ c
    rw [div_eq_mul_inv]
    linear_combination (A⁻¹ * u) * h4 - (Y⁻¹ * (1 - t) * u) * h2 - (t * Y⁻¹ * v) * h3 -
      (A⁻¹ * u * Y⁻¹) * e
  funext j
  fin_cases j
  · simpa [pt, angPt, angVert, dirAt] using key (d i).1 (angDirNext M d i).1
  · simpa [pt, angPt, angVert, dirAt] using key (d i).2 (angDirNext M d i).2
  · simpa [pt, angPt, angVert, datAt] using key (D p i).2 (angDataNext M σ D p i).2

/-- **Cutting the sectors subdivides the edges.** -/
theorem part_subdividedBy (hN : 1 ≤ N) (hM : 3 ≤ M) (hM' : 3 ≤ M * N)
    (hY : ∀ p k, k < M → 0 < (D p k).1) (h : PassInjective M σ (angVert d D))
    (h' : PassInjective (M * N) σ (angVert (partDir M N d) (partDat M N σ D))) :
    SubdividedBy (passClosure M σ (angVert d D) hM h)
      (passClosure (M * N) σ (angVert (partDir M N d) (partDat M N σ D)) hM' h') := by
  constructor
  · intro e he
    rw [passClosure_dedges] at he
    obtain ⟨p, i, hi, rfl⟩ := he
    refine ⟨passNext (M * N) σ (angVert (partDir M N d) (partDat M N σ D)) p (i * N), ?_⟩
    · rw [passClosure_dedges]
      refine ⟨p, i * N, Nat.mul_lt_mul_of_pos_right hi (by omega), Prod.ext ?_ rfl⟩
      simp only
      unfold angVert
      have e1 : partDir M N d (i * N) = d i := by
        rw [partDir, Nat.mul_div_cancel _ (by omega), Nat.mul_mod_left]; simp [dirAt_zero]
      have e2 : partDat M N σ D p (i * N) = D p i := by
        rw [partDat, Nat.mul_div_cancel _ (by omega), Nat.mul_mod_left]; simp [datAt_zero]
      rw [e1, e2]
  · intro e he
    rw [passClosure_dedges] at he
    obtain ⟨p, k, hk, rfl⟩ := he
    obtain ⟨g0, g1, g2, g3⟩ := part_place hN k
    have hi := part_sector hk
    have hinv : (0 : ℝ) < 1 / N := by have : (0 : ℝ) < N := by exact_mod_cast hN
                                      positivity
    refine ⟨angVert d D p (k / N), passNext M σ (angVert d D) p (k / N),
      by rw [passClosure_dedges]; exact ⟨p, _, hi, rfl⟩, _,
      (((k % N : ℕ) : ℝ) + 1) / N * (angDataNext M σ D p (k / N)).1 /
        (datAt M σ D p (k / N) ((((k % N : ℕ) : ℝ) + 1) / N)).1, ?_, ?_, ?_,
      angVert_place hY p hi g0 g1.le, ?_⟩
    · exact div_nonneg (mul_nonneg g0 (next_pos hY p hi).le) (datAt_pos hY p hi g0 g1.le).le
    · have a := hY p _ hi
      have b := next_pos (σ := σ) hY p hi
      have c := datAt_pos (σ := σ) hY p hi g0 g1.le
      have c' := datAt_pos (σ := σ) hY p hi (by linarith : 0 ≤ (((k % N : ℕ) : ℝ) + 1) / N) g2
      rw [div_lt_div_iff₀ c c']
      set t : ℝ := ((k % N : ℕ) : ℝ) / N
      rw [g3]
      simp only [datAt, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      have := mul_pos (mul_pos a b) hinv
      nlinarith
    · have a := hY p _ hi
      have c' := datAt_pos (σ := σ) hY p hi (by linarith : 0 ≤ (((k % N : ℕ) : ℝ) + 1) / N) g2
      rw [div_le_one c']
      simp only [datAt, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      have := mul_nonneg (sub_nonneg.2 g2) a.le
      linarith
    · simp only
      rw [angVert_passNext, partDir_next hN hk, partDat_next hN p hk]
      exact angVert_place hY p hi (by linarith) g2

/-! ## The word can be read -/

/-- The place of a sector in which the `Y` of two strands are equal. -/
noncomputable def meetAt (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → ℝ × ℝ)
    (i : ℕ) (p q : Fin (m + 1)) : ℝ :=
  ((D p i).1 - (D q i).1) /
    (((D p i).1 - (D q i).1) - ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1))

lemma datAt_sub (i : ℕ) (p q : Fin (m + 1)) (t : ℝ) :
    (datAt M σ D p i t).1 - (datAt M σ D q i t).1 =
      ((D p i).1 - (D q i).1) - t * (((D p i).1 - (D q i).1) -
        ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1)) := by
  simp only [datAt, Prod.fst_add, Prod.smul_fst, smul_eq_mul]; ring

/-- **The new data are generic** for a suitable number of parts. -/
theorem exists_part_generic (hG : InGeneral M σ D) :
    ∃ N : ℕ, 1 ≤ N ∧ AngRead.Generic (M * N) σ (partDat M N σ D) := by
  obtain ⟨N, hN, h1, h2⟩ := exists_parts (Finset.univ.image
    fun i : Fin M × Fin (m + 1) × Fin (m + 1) => meetAt M σ D i.1 i.2.1 i.2.2)
  have hC : ∀ i, i < M → ∀ p q, meetAt M σ D i p q ∈ (Finset.univ.image
      fun i : Fin M × Fin (m + 1) × Fin (m + 1) => meetAt M σ D i.1 i.2.1 i.2.2) :=
    fun i hi p q => Finset.mem_image.2 ⟨(⟨i, hi⟩, p, q), Finset.mem_univ _, rfl⟩
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hinv : (0 : ℝ) < 1 / N := by positivity
  refine ⟨N, hN, ?_, ?_⟩
  · intro k hk p q e
    by_contra hpq
    obtain ⟨g0, g1, g2, g3⟩ := part_place hN k
    have hi := part_sector hk
    have hA := hG.start _ hi p q hpq
    have e' := sub_eq_zero.2 e
    rw [partDat, partDat, datAt_sub] at e'
    set t : ℝ := ((k % N : ℕ) : ℝ) / N with ht
    set A := (D p (k / N)).1 - (D q (k / N)).1
    set B := (angDataNext M σ D p (k / N)).1 - (angDataNext M σ D q (k / N)).1
    have hAB : A - B ≠ 0 := fun h => hA (by rw [h, mul_zero, sub_zero] at e'; exact e')
    have hc : meetAt M σ D (k / N) p q = t := by
      show A / (A - B) = t
      rw [div_eq_iff hAB]; linarith
    have t0 : 0 < t := lt_of_le_of_ne g0 fun h => hA (by rw [← h, zero_mul, sub_zero] at e'; exact e')
    refine h1 _ (hC _ hi p q) (fun z hz => ?_) (k % N) ?_
    · rw [hc] at hz
      rw [hz] at t0 g1
      have a1 : (0 : ℤ) < z := by exact_mod_cast t0
      have a2 : z < (1 : ℤ) := by exact_mod_cast g1
      omega
    · rw [hc, ht, mul_div_cancel₀ _ hN'.ne']
  · intro k hk p q p' q' s s'
    obtain ⟨g0, g1, g2, g3⟩ := part_place hN k
    have hi := part_sector hk
    -- a swapping pair has equal `Y` inside the part
    have key : ∀ p q, AngRead.Swaps (M * N) σ (partDat M N σ D) k p q →
        ((k % N : ℕ) : ℝ) / N < meetAt M σ D (k / N) p q ∧
        meetAt M σ D (k / N) p q < ((k % N : ℕ) : ℝ) / N + 1 / N ∧
        0 < ((D p (k / N)).1 - (D q (k / N)).1) -
          ((angDataNext M σ D p (k / N)).1 - (angDataNext M σ D q (k / N)).1) := by
      rintro p q ⟨s1, s2⟩
      rw [partDat_next hN p hk, partDat_next hN q hk, g3] at s2
      rw [partDat, partDat] at s1
      have a1 := sub_pos.2 s1
      have a2 := sub_neg.2 s2
      rw [datAt_sub] at a1 a2
      set t : ℝ := ((k % N : ℕ) : ℝ) / N
      set A := (D p (k / N)).1 - (D q (k / N)).1
      set B := (angDataNext M σ D p (k / N)).1 - (angDataNext M σ D q (k / N)).1
      have hAB : 0 < A - B := by
        by_contra hc
        push_neg at hc
        nlinarith
      refine ⟨?_, ?_, hAB⟩
      · show t < A / (A - B)
        rw [lt_div_iff₀ hAB]; linarith
      · show A / (A - B) < t + 1 / N
        rw [div_lt_iff₀ hAB]; linarith
    obtain ⟨b1, b2, b3⟩ := key p q s
    obtain ⟨b1', b2', b3'⟩ := key p' q' s'
    have hpq := s.ne
    have hpq' := s'.ne
    have hc : meetAt M σ D (k / N) p q = meetAt M σ D (k / N) p' q' := by
      by_contra hne
      have h3 := h2 _ (hC _ hi p q) _ (hC _ hi p' q') hne
      have h4 : |meetAt M σ D (k / N) p q - meetAt M σ D (k / N) p' q'| < 1 / N := by
        rw [abs_lt]; constructor <;> linarith
      have h5 := mul_lt_mul_of_pos_left h4 hN'
      rw [mul_one_div_cancel hN'.ne'] at h5
      linarith
    unfold meetAt at hc
    rw [div_eq_div_iff b3.ne' b3'.ne'] at hc
    -- the two pairs have equal `Y` at the same place, so they are the same pair
    have hp : p = p' ∨ p = q' := by
      by_contra hn
      push_neg at hn
      exact hG.pairs _ hi p q p' q' hpq hpq' hn.1 hn.2 (by linear_combination -hc)
    have hq : q = p' ∨ q = q' := by
      by_contra hn
      push_neg at hn
      exact hG.pairs _ hi q p p' q' hpq.symm hpq' hn.1 hn.2 (by linear_combination hc)
    rcases hp with rfl | rfl
    · rcases hq with rfl | rfl
      · exact absurd rfl hpq
      · exact ⟨rfl, rfl⟩
    · rcases hq with rfl | rfl
      · exact absurd (s.1.trans s'.1) (lt_irrefl _)
      · exact absurd rfl hpq

end

/-- **The number of strands of the word is the number of strands of the data.** Insert points on the edges of `L`, which gives `L₁`, and move
every vertex by less than `ε`. -/
theorem PolygonalLink.IsBraided.exists_reads_of_angular {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.IsBraided) {m M : ℕ} (hM : 3 ≤ M)
    {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ} (h : PassInjective M σ (angVert d D))
    (hY : ∀ p k, k < M → 0 < (D p k).1) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) (hsec : SectorsDisjoint M d)
    (e1 : SubdividedBy L (passClosure M σ (angVert d D) hM h)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (L₁ L' : PolygonalLink ℝ (Fin 3 → ℝ)) (f : (Fin 3 → ℝ) → Fin 3 → ℝ)
      (l : List (Fin m × Bool)), SubdividedBy L L₁ ∧ (∀ v ∈ vset L₁, dist (f v) v < ε) ∧
      L'.dedges = Prod.map f f '' L₁.dedges ∧ GoodEquiv L L' ∧ Reads L' l := by
  obtain ⟨D₁, h₁, hY₁, hG, hD, e2⟩ := exists_general_good d hM h hY hdet hsec hε
  obtain ⟨N, hN, hR⟩ := exists_part_generic hG
  have hM' : 3 ≤ M * N := le_trans hM (Nat.le_mul_of_pos_right M hN)
  have pos : ∀ {D : Fin (m + 1) → ℕ → ℝ × ℝ}, (∀ p k, k < M → 0 < (D p k).1) →
      ∀ p k, k < M * N → 0 < (partDat M N σ D p k).1 := fun hY p k hk =>
    datAt_pos hY p (part_sector hk) (part_place hN k).1 (part_place hN k).2.1.le
  have hdet' : ∀ k, k < M * N → 0 < det2 (partDir M N d k) (angDirNext (M * N) (partDir M N d) k) := by
    intro k hk
    rw [partDir_next hN hk, partDir, det2_dirAt, (part_place hN k).2.2.2, add_sub_cancel_left]
    have : (0 : ℝ) < N := by exact_mod_cast hN
    exact mul_pos (by positivity) (hdet _ (part_sector hk))
  have hsec' := part_sectorsDisjoint hN hdet hsec
  have h₀ := angVert_passInjective (M * N) σ (partDir M N d) (partDat M N σ D) (pos hY) hdet' hsec'
    (part_slabDistinct hN (slabDistinct_of_passInjective _ _ _ _ hY h))
  have h' := angVert_passInjective (M * N) σ (partDir M N d) (partDat M N σ D₁) (pos hY₁) hdet' hsec'
    (part_slabDistinct hN hG.slabDistinct)
  obtain ⟨f, hf, hf'⟩ := exists_vertex_map hM' h₀ h'
  refine ⟨_, _, f, _, e1.trans (part_subdividedBy hN hM hM' hY h h₀), ?_, hf',
    ((e1.good hL).trans e2).trans ((part_subdividedBy hN hM hM' hY₁ h₁ h').good
      (passClosure_angVert_isBraided M σ d D₁ hM h₁ hY₁ hdet)),
    M * N, hM', σ, _, _, h', pos hY₁, hdet', hsec', hR, rfl, rfl⟩
  rintro _ ⟨e, he, rfl⟩
  rw [passClosure_dedges] at he
  obtain ⟨p, k, hk, rfl⟩ := he
  rw [hf p k hk]
  exact hD p (k / N) (part_sector hk) _ ⟨(part_place hN k).1, (part_place hN k).2.1.le⟩

/-- **Every closed braid with a component is close and isotopic to a link that reads a braid word.**
Insert points on the edges of `L`, which gives `L₁`, and move every vertex by less than `ε`. -/
theorem PolygonalLink.IsBraided.exists_reads_near {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.IsBraided) (hk : 0 < L.k) {ε : ℝ} (hε : 0 < ε) :
    ∃ (L₁ L' : PolygonalLink ℝ (Fin 3 → ℝ)) (f : (Fin 3 → ℝ) → Fin 3 → ℝ) (m : ℕ)
      (l : List (Fin m × Bool)), SubdividedBy L L₁ ∧ (∀ v ∈ vset L₁, dist (f v) v < ε) ∧
      L'.dedges = Prod.map f f '' L₁.dedges ∧ GoodEquiv L L' ∧ Reads L' l := by
  obtain ⟨m, M, hM, σ, d, D, h, hY, hdet, hsec, e1⟩ := hL.exists_angular_good hk
  obtain ⟨L₁, L', f, l, h'⟩ := hL.exists_reads_of_angular hM h hY hdet hsec e1 hε
  exact ⟨L₁, L', f, m, l, h'⟩

/-- **Every closed braid with a component is isotopic, through closed braids, to a link that reads a
braid word.** -/
theorem PolygonalLink.IsBraided.exists_reads {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.IsBraided)
    (hk : 0 < L.k) : ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (m : ℕ) (l : List (Fin m × Bool)),
      GoodEquiv L L' ∧ Reads L' l := by
  obtain ⟨-, L', -, m, l, -, -, -, h⟩ := hL.exists_reads_near hk one_pos
  exact ⟨L', m, l, h⟩

end QOU.MathlibExt.PL
