import MathlibExt.Electrical.Groves

/-!
# Noncrossing partitions are separated by minors, over the integers

`sgn τ α β` is the sign with which the node partition `τ` enters the minor of `α` and `β`
(`Groves.lean`). For a noncrossing partition `σ` take `α = mins σ`, the least element of every block,
and `β = blockMax σ`, the map to the greatest element of the block.

* `ext_of_min_max`: a noncrossing partition is determined by its set of block minima and its set of
  block maxima.
* `width_lt`: if `τ` is noncrossing, `τ ≠ σ`, and `τ` enters the minor of `σ`, then the blocks of `τ`
  are wider than those of `σ`, in total.
* `exists_separating`: so the matrix of signs is unitriangular on the noncrossing partitions, and an
  integer combination of minors picks out any one of them.
-/

set_option autoImplicit false

namespace MathlibExt.Electrical.AllMinors

open Finset

variable {n : ℕ}

/-- No two blocks cross. -/
def Noncrossing (σ : Setoid (Fin n)) : Prop :=
  ∀ a b c d, a < b → b < c → c < d → σ a c → σ b d → σ a b

instance [h : DecidablePartitions (Fin n)] (σ : Setoid (Fin n)) : Decidable (Noncrossing σ) := by
  haveI := h.rel σ
  unfold Noncrossing; infer_instance

/-- The number of blocks. -/
noncomputable def parts (σ : Setoid (Fin n)) : ℕ := Nat.card (Quotient σ)

section

variable [DecidablePartitions (Fin n)]

/-- The block of `i`. -/
noncomputable def block (σ : Setoid (Fin n)) (i : Fin n) : Finset (Fin n) := univ.filter (σ i ·)

theorem mem_block {σ : Setoid (Fin n)} {i j : Fin n} : j ∈ block σ i ↔ σ i j := by simp [block]

theorem block_nonempty (σ : Setoid (Fin n)) (i : Fin n) : (block σ i).Nonempty :=
  ⟨i, mem_block.2 (σ.refl i)⟩

theorem block_congr {σ : Setoid (Fin n)} {i j : Fin n} (h : σ i j) : block σ i = block σ j := by
  ext k; rw [mem_block, mem_block]; exact ⟨σ.trans (σ.symm h), σ.trans h⟩

/-- The least element of the block of `i`. -/
noncomputable def blockMin (σ : Setoid (Fin n)) (i : Fin n) : Fin n :=
  (block σ i).min' (block_nonempty σ i)

/-- The greatest element of the block of `i`. -/
noncomputable def blockMax (σ : Setoid (Fin n)) (i : Fin n) : Fin n :=
  (block σ i).max' (block_nonempty σ i)

variable {σ τ : Setoid (Fin n)}

theorem rel_blockMin (σ : Setoid (Fin n)) (i : Fin n) : σ i (blockMin σ i) :=
  mem_block.1 (min'_mem _ _)

theorem rel_blockMax (σ : Setoid (Fin n)) (i : Fin n) : σ i (blockMax σ i) :=
  mem_block.1 (max'_mem _ _)

theorem blockMin_le {i j : Fin n} (h : σ i j) : blockMin σ i ≤ j := min'_le _ _ (mem_block.2 h)

theorem le_blockMax {i j : Fin n} (h : σ i j) : j ≤ blockMax σ i := le_max' _ _ (mem_block.2 h)

theorem blockMin_congr {i j : Fin n} (h : σ i j) : blockMin σ i = blockMin σ j := by
  simp only [blockMin, block_congr h]

theorem blockMax_congr {i j : Fin n} (h : σ i j) : blockMax σ i = blockMax σ j := by
  simp only [blockMax, block_congr h]

/-- The least elements of the blocks. -/
noncomputable def mins (σ : Setoid (Fin n)) : Finset (Fin n) := univ.filter fun i => blockMin σ i = i

theorem mem_mins {i : Fin n} : i ∈ mins σ ↔ blockMin σ i = i := by simp [mins]

theorem transversal_mins (σ : Setoid (Fin n)) : Transversal σ (mins σ) := by
  intro i
  refine ⟨blockMin σ i, ⟨mem_mins.2 (blockMin_congr (rel_blockMin σ i)).symm, rel_blockMin σ i⟩, ?_⟩
  rintro a ⟨ha, hia⟩
  rw [blockMin_congr hia, mem_mins.1 ha]

theorem sgn_self (σ : Setoid (Fin n)) : sgn σ (mins σ) (blockMax σ) = 1 := by
  rw [sgn, if_pos (transversal_mins σ), ← D_e (V := Fin n) (R := ℤ)]
  refine congrArg D ?_
  funext i j
  by_cases hi : i ∈ mins σ
  · simp only [sgnRow, if_pos hi, e]
    refine if_congr ⟨?_, ?_⟩ rfl rfl
    · rintro ⟨hj, h⟩
      rw [← mem_mins.1 hi, ← mem_mins.1 hj, blockMin_congr (rel_blockMax σ i), blockMin_congr h]
    · rintro rfl
      exact ⟨hi, σ.symm (rel_blockMax σ i)⟩
  · simp only [sgnRow, if_neg hi]

/-- **A noncrossing partition is determined by its block minima and block maxima.** -/
theorem ext_of_min_max (hσ : Noncrossing σ) (hτ : Noncrossing τ)
    (hmin : ∀ i, blockMin σ i = i ↔ blockMin τ i = i)
    (hmax : ∀ i, blockMax σ i = i ↔ blockMax τ i = i) : σ = τ := by
  -- the previous element of a block
  have prev : ∀ (ρ : Setoid (Fin n)) (i : Fin n), blockMin ρ i ≠ i →
      ∃ p, p < i ∧ ρ p i ∧ ∀ j, j < i → ρ j i → j ≤ p := by
    intro ρ i hi
    have hne : (univ.filter fun j => j < i ∧ ρ j i).Nonempty :=
      ⟨blockMin ρ i, by simpa using ⟨lt_of_le_of_ne (blockMin_le (ρ.refl i)) hi,
        ρ.symm (rel_blockMin ρ i)⟩⟩
    have hm := max'_mem _ hne
    simp only [mem_filter, mem_univ, true_and] at hm
    exact ⟨_, hm.1, hm.2, fun j h1 h2 => le_max' _ _ (by simp [h1, h2])⟩
  -- the previous elements agree
  have step : ∀ {σ τ : Setoid (Fin n)}, Noncrossing σ →
      (∀ i, blockMax σ i = i → blockMax τ i = i) → ∀ i p p',
      (∀ j k, j < i → k < i → (σ j k ↔ τ j k)) → p < i → σ p i → (∀ j, j < i → σ j i → j ≤ p) →
      p' < i → τ p' i → (∀ j, j < i → τ j i → j ≤ p') → p' ≤ p := by
    intro σ τ hσ hmax i p p' hag hp hpi hpm hp' hpi' hpm'
    by_contra hlt
    rw [not_le] at hlt
    have hnot : ¬ σ p' i := fun h => absurd (hpm p' hp' h) (not_le.2 hlt)
    -- `p'` is not a maximum of `σ`
    have hn : blockMax σ p' ≠ p' := fun h =>
      absurd (hmax p' h ▸ le_blockMax hpi') (not_le.2 hp')
    set q := blockMax σ p' with hq
    have hq1 : σ p' q := rel_blockMax σ p'
    have hq2 : p' < q := lt_of_le_of_ne (le_blockMax (σ.refl _)) (Ne.symm hn)
    rcases lt_trichotomy q i with h | h | h
    · have : τ p' q := (hag _ _ hp' h).1 hq1
      exact absurd (hpm' q h (τ.trans (τ.symm this) hpi')) (not_le.2 hq2)
    · exact hnot (h ▸ hq1)
    · exact hnot (σ.trans (σ.symm (hσ p p' i q hlt hp' h hpi hq1)) hpi)
  have main : ∀ (m : ℕ) (i j : Fin n), (i : ℕ) < m → (j : ℕ) < m → (σ i j ↔ τ i j) := by
    intro m
    induction m with
    | zero => intro i _ h; omega
    | succ m ih =>
      -- the case of the last element
      have last : ∀ i j : Fin n, (i : ℕ) = m → (j : ℕ) < m → (σ j i ↔ τ j i) := by
        intro i j hi hj
        have hag : ∀ j k, j < i → k < i → (σ j k ↔ τ j k) := fun j k h1 h2 =>
          ih j k (by rw [← hi]; exact h1) (by rw [← hi]; exact h2)
        have hji : j < i := by rw [Fin.lt_def, hi]; exact hj
        by_cases hm : blockMin σ i = i
        · have hm' := (hmin i).1 hm
          constructor
          · intro h; exact absurd (hm ▸ blockMin_le (σ.symm h)) (not_le.2 hji)
          · intro h; exact absurd (hm' ▸ blockMin_le (τ.symm h)) (not_le.2 hji)
        · have hm' : blockMin τ i ≠ i := fun h => hm ((hmin i).2 h)
          obtain ⟨p, hp, hpi, hpm⟩ := prev σ i hm
          obtain ⟨p', hp', hpi', hpm'⟩ := prev τ i hm'
          have hpp : p = p' := le_antisymm
            (step hτ (fun i h => (hmax i).2 h) i p' p (fun j k h1 h2 => (hag j k h1 h2).symm)
              hp' hpi' hpm' hp hpi hpm)
            (step hσ (fun i h => (hmax i).1 h) i p p' hag hp hpi hpm hp' hpi' hpm')
          subst hpp
          constructor
          · intro h
            exact τ.trans ((hag j p hji hp).1 (σ.trans h (σ.symm hpi))) hpi'
          · intro h
            exact σ.trans ((hag j p hji hp).2 (τ.trans h (τ.symm hpi'))) hpi
      intro i j hi hj
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | hi <;>
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | hj
      · exact ih i j hi hj
      · exact last j i hj hi
      · exact ⟨fun h => τ.symm ((last i j hi hj).1 (σ.symm h)),
          fun h => σ.symm ((last i j hi hj).2 (τ.symm h))⟩
      · have : i = j := Fin.ext (hi.trans hj.symm)
        subst this; exact ⟨fun _ => τ.refl _, fun _ => σ.refl _⟩
  exact Setoid.ext fun i j => main n i j i.2 j.2

/-- The total width of the blocks. -/
noncomputable def width (τ : Setoid (Fin n)) : ℤ :=
  ∑ q : Quotient τ, ((blockMax τ q.out : ℤ) - (blockMin τ q.out : ℤ))

omit [DecidablePartitions (Fin n)] in
theorem transversal_bijective {α : Finset (Fin n)} (h : Transversal τ α) :
    Function.Bijective fun a : α => (Quotient.mk τ a : Quotient τ) := by
  constructor
  · intro a b hab
    obtain ⟨c, -, hc⟩ := h a
    have h1 := hc a ⟨a.2, τ.refl _⟩
    have h2 := hc b ⟨b.2, Quotient.exact hab⟩
    exact Subtype.ext (h1.trans h2.symm)
  · intro q
    obtain ⟨i, rfl⟩ := Quotient.exists_rep q
    obtain ⟨a, ⟨ha, hia⟩, -⟩ := h i
    exact ⟨⟨a, ha⟩, Quotient.sound (τ.symm hia)⟩

omit [DecidablePartitions (Fin n)] in
theorem card_transversal {α : Finset (Fin n)} (h : Transversal τ α) : #α = parts τ := by
  rw [parts, ← Nat.card_congr (Equiv.ofBijective _ (transversal_bijective h)),
    Nat.card_eq_fintype_card, Fintype.card_coe]

omit [DecidablePartitions (Fin n)] in
theorem out_rel (τ : Setoid (Fin n)) (i : Fin n) : τ (Quotient.mk τ i).out i :=
  Quotient.exact (Quotient.out_eq _)

/-- If a second noncrossing partition enters the minor of `σ`, its blocks are wider in total. -/
theorem width_lt (hσ : Noncrossing σ) (hτ : Noncrossing τ) (hne : τ ≠ σ)
    (hs : sgn τ (mins σ) (blockMax σ) ≠ 0) : width σ < width τ := by
  have hT : Transversal τ (mins σ) := by
    by_contra h; exact hs (by rw [sgn, if_neg h])
  rw [sgn, if_pos hT] at hs
  have b1 := transversal_bijective hT
  have b0 := transversal_bijective (transversal_mins σ)
  have b2 : Function.Bijective fun a : mins σ => (Quotient.mk τ (blockMax σ a) : Quotient τ) := by
    rw [Fintype.bijective_iff_injective_and_card]
    refine ⟨fun a b hab => ?_, Fintype.card_of_bijective b1⟩
    by_contra hab'
    refine hs (AlternatingMap.map_eq_zero_of_eq _ _ ?_ (fun h => hab' (Subtype.ext h) :
      (a : Fin n) ≠ b))
    have hr : τ (blockMax σ a) (blockMax σ b) := Quotient.exact hab
    funext j
    simp only [sgnRow, if_pos a.2, if_pos b.2]
    exact if_congr (and_congr_right fun _ => ⟨τ.trans (τ.symm hr), τ.trans hr⟩) rfl rfl
  have w0 : width σ = ∑ a : mins σ, ((blockMax σ a : ℤ) - (a : Fin n)) := by
    rw [width, ← b0.sum_comp]
    refine sum_congr rfl fun a _ => ?_
    rw [blockMax_congr (out_rel σ a), blockMin_congr (out_rel σ a), mem_mins.1 a.2]
  have w1 : width τ = ∑ a : mins σ, ((blockMax τ (blockMax σ a) : ℤ) - (blockMin τ a : ℤ)) := by
    rw [width, sum_sub_distrib, sum_sub_distrib]
    congr 1
    · rw [← b2.sum_comp]
      exact sum_congr rfl fun a _ => by rw [blockMax_congr (out_rel τ _)]
    · rw [← b1.sum_comp]
      exact sum_congr rfl fun a _ => by rw [blockMin_congr (out_rel τ _)]
  have hM : ∀ a, (blockMax σ a : ℤ) ≤ blockMax τ (blockMax σ a) := fun a => by
    exact_mod_cast le_blockMax (τ.refl (blockMax σ a))
  have hm : ∀ a : Fin n, (blockMin τ a : ℤ) ≤ a := fun a => by
    exact_mod_cast blockMin_le (τ.refl a)
  rw [w0, w1]
  refine lt_of_le_of_ne (sum_le_sum fun a _ => sub_le_sub (hM a) (hm a)) fun heq => hne ?_
  have hall := (sum_eq_sum_iff_of_le (s := univ)
    (fun (a : mins σ) _ => sub_le_sub (hM a) (hm a))).1 heq
  have e1 : ∀ a ∈ mins σ, blockMin τ a = a := fun a ha => by
    have h1 := hall ⟨a, ha⟩ (mem_univ _)
    have h2 := hM a
    have h3 := hm a
    simp only at h1
    exact Fin.ext (by omega)
  have e2 : ∀ a ∈ mins σ, blockMax τ (blockMax σ a) = blockMax σ a := fun a ha => by
    have h1 := hall ⟨a, ha⟩ (mem_univ _)
    have h2 := hM a
    have h3 := hm a
    simp only at h1
    exact Fin.ext (by omega)
  refine ext_of_min_max hτ hσ (fun i => ⟨fun h => ?_, fun h => e1 i (mem_mins.2 h)⟩)
    (fun i => ⟨fun h => ?_, fun h => ?_⟩)
  · obtain ⟨a, ⟨ha, hia⟩, -⟩ := hT i
    have : a = i := by rw [← e1 a ha, ← blockMin_congr hia, h]
    exact this ▸ mem_mins.1 ha
  · obtain ⟨a, ha⟩ := b2.2 (Quotient.mk τ i)
    have hr : τ (blockMax σ a) i := Quotient.exact ha
    have : blockMax σ a = i := by rw [← e2 a a.2, blockMax_congr hr, h]
    rw [← this]; exact (blockMax_congr (rel_blockMax σ a)).symm
  · have h1 := e2 (blockMin σ i) (mem_mins.2 (blockMin_congr (rel_blockMin σ i)).symm)
    rwa [← blockMax_congr (rel_blockMin σ i), h] at h1

/-- **Separation over the integers.** For a noncrossing `σ` there is an integer combination of minors
whose sign at a noncrossing `τ` is `1` when `τ = σ` and `0` otherwise. Only minors with as many
removed rows as `σ` has blocks occur. -/
theorem exists_separating (hσ : Noncrossing σ) :
    ∃ k : Finset (Fin n) × (Fin n → Fin n) → ℤ, (∀ p, k p ≠ 0 → #p.1 = parts σ) ∧
      ∀ τ, Noncrossing τ → ∑ p, k p * sgn τ p.1 p.2 = if τ = σ then 1 else 0 := by
  have wf : WellFounded fun τ σ : Setoid (Fin n) => width σ < width τ :=
    haveI : IsTrans (Setoid (Fin n)) fun τ σ => width σ < width τ := ⟨fun _ _ _ h1 h2 => h2.trans h1⟩
    haveI : Std.Irrefl (fun τ σ : Setoid (Fin n) => width σ < width τ) := ⟨fun _ => lt_irrefl _⟩
    Finite.wellFounded_of_trans_of_irrefl _
  revert hσ
  refine wf.induction (C := fun σ => Noncrossing σ → ∃ k : Finset (Fin n) × (Fin n → Fin n) → ℤ,
    (∀ p, k p ≠ 0 → #p.1 = parts σ) ∧
      ∀ τ, Noncrossing τ → ∑ p, k p * sgn τ p.1 p.2 = if τ = σ then 1 else 0) σ ?_
  intro σ ih hσ
  set s : Setoid (Fin n) → ℤ := fun τ => sgn τ (mins σ) (blockMax σ) with hs
  set T : Finset (Setoid (Fin n)) := univ.filter fun τ => Noncrossing τ ∧ τ ≠ σ ∧ s τ ≠ 0 with hTdef
  have hT : ∀ τ ∈ T, ∃ k : Finset (Fin n) × (Fin n → Fin n) → ℤ,
      (∀ p, k p ≠ 0 → #p.1 = parts σ) ∧
      ∀ ρ, Noncrossing ρ → ∑ p, k p * sgn ρ p.1 p.2 = if ρ = τ then 1 else 0 := by
    intro τ hτ
    obtain ⟨h1, h2, h3⟩ := (mem_filter.1 hτ).2
    obtain ⟨k, hk, hk'⟩ := ih τ (width_lt hσ h1 h2 h3) h1
    refine ⟨k, fun p hp => (hk p hp).trans ?_, hk'⟩
    have hTr : Transversal τ (mins σ) := by
      by_contra h; exact h3 (by simp only [hs]; rw [sgn, if_neg h])
    rw [← card_transversal hTr, card_transversal (transversal_mins σ)]
  choose! k hk hk' using hT
  refine ⟨fun p => (if p = (mins σ, blockMax σ) then 1 else 0) - ∑ τ ∈ T, s τ * k τ p, ?_, ?_⟩
  · intro p hp
    by_cases h : p = (mins σ, blockMax σ)
    · rw [h]; exact card_transversal (transversal_mins σ)
    · simp only [if_neg h, zero_sub, neg_ne_zero] at hp
      obtain ⟨τ, hτ, h⟩ := exists_ne_zero_of_sum_ne_zero hp
      exact hk τ hτ p (right_ne_zero_of_mul h)
  · intro ρ hρ
    have h1 : ∑ p, (if p = (mins σ, blockMax σ) then (1 : ℤ) else 0) * sgn ρ p.1 p.2 = s ρ := by
      simp [ite_mul, hs]
    have h2 : ∑ p, (∑ τ ∈ T, s τ * k τ p) * sgn ρ p.1 p.2 = ∑ τ ∈ T, s τ * if ρ = τ then 1 else 0 := by
      simp_rw [sum_mul]
      rw [sum_comm]
      refine sum_congr rfl fun τ hτ => ?_
      rw [← hk' τ hτ ρ hρ, mul_sum]
      exact sum_congr rfl fun p _ => mul_assoc _ _ _
    simp only [sub_mul, sum_sub_distrib, h1, h2, mul_ite, mul_one, mul_zero, sum_ite_eq]
    by_cases h : ρ = σ
    · subst h
      rw [if_neg (fun h => (mem_filter.1 h).2.2.1 rfl), if_pos rfl, sub_zero]
      exact sgn_self ρ
    · rw [if_neg h]
      by_cases h0 : s ρ = 0
      · simp [h0]
      · rw [if_pos (mem_filter.2 ⟨mem_univ _, hρ, h, h0⟩), sub_self]

end

end MathlibExt.Electrical.AllMinors
