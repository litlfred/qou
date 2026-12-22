import MathlibExt.Electrical.Kirchhoff

/-!
# Reactance functions: poles, slope and gaps, over an ordered field

A reactance is a function `X(ω) = A ω - B/ω + ∑_{p ∈ P} ρ_p ω / (p² - ω²)` with `A, B ≥ 0`, a finite
set `P` of positive poles, `ρ_p > 0`, and not all terms absent. This is Foster's canonical form. The
field is any ordered field; nothing here uses completeness.

* `X_neg`: `X` is odd.
* `X_sub`: the exact difference quotient. `X(ω') - X(ω) = (ω' - ω) · S(ω, ω')`, with `S` explicit.
* `slope_pos`: `S(ω, ω) > 0` at every regular point. On the real line it is the derivative.
* `X_lt`: `X` is strictly increasing on every interval without poles.
* `num`, `num_eq`: the numerator of `X` for the denominator `ω ∏ (p² - ω²)`.
* `num_mul_num_neg`: the numerator has opposite signs at two consecutive poles.
* `exists_reactance`: a sum `∑ g_j ω / ((1 - t_j) - t_j ω²)` with `g_j ≥ 0` and `0 ≤ t_j ≤ 1` is a
  reactance function, if nonnegative elements have square roots.

The existence of a zero between consecutive poles needs the intermediate value theorem; it is in
`QOU/Transcendental/FosterReactance.lean`.

## References

* R. M. Foster, *A reactance theorem*, Bell System Tech. J. 3 (1924) 259–267. [foster1924]
-/

set_option autoImplicit false

namespace MathlibExt.Electrical

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The data of a reactance function. -/
structure Reactance (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- the inductive term, the pole at infinity -/
  A : K
  /-- the capacitive term, the pole at `0` -/
  B : K
  /-- the finite positive poles -/
  P : Finset K
  /-- the weights of the finite positive poles -/
  ρ : K → K
  A_nonneg : 0 ≤ A
  B_nonneg : 0 ≤ B
  P_pos : ∀ p ∈ P, 0 < p
  ρ_pos : ∀ p ∈ P, 0 < ρ p
  nontrivial : 0 < A ∨ 0 < B ∨ P.Nonempty

namespace Reactance

variable (D : Reactance K)

/-- The reactance at the frequency `ω`. -/
def X (ω : K) : K := D.A * ω - D.B / ω + ∑ p ∈ D.P, D.ρ p * ω / (p ^ 2 - ω ^ 2)

/-- `ω` is a pole. -/
def IsPole (ω : K) : Prop := |ω| ∈ D.P ∨ (ω = 0 ∧ D.B ≠ 0)

/-- The difference quotient of `X`. -/
def S (ω ω' : K) : K := D.A + D.B / (ω * ω')
  + ∑ p ∈ D.P, D.ρ p * (p ^ 2 + ω * ω') / ((p ^ 2 - ω ^ 2) * (p ^ 2 - ω' ^ 2))

theorem X_neg (ω : K) : D.X (-ω) = - D.X ω := by
  simp only [X, neg_sq, mul_neg, neg_div, div_neg, sum_neg_distrib]; ring

variable {D}

theorem sq_sub_ne {ω : K} (h : ¬ D.IsPole ω) {p : K} (hp : p ∈ D.P) : p ^ 2 - ω ^ 2 ≠ 0 := by
  intro h0
  refine h (.inl ?_)
  have : |ω| = p := by
    rw [← abs_of_pos (D.P_pos p hp)]
    exact (sq_eq_sq_iff_abs_eq_abs _ _).1 (sub_eq_zero.1 h0).symm
  rwa [this]

/-- `0` is a zero of `X` when it is not a pole. -/
theorem X_zero : D.X 0 = 0 := by simp [X]

/-- **The exact difference quotient.** -/
theorem X_sub {ω ω' : K} (h : ¬ D.IsPole ω) (h' : ¬ D.IsPole ω') :
    D.X ω' - D.X ω = (ω' - ω) * D.S ω ω' := by
  have hB : D.B / ω - D.B / ω' = (ω' - ω) * (D.B / (ω * ω')) := by
    by_cases hB : D.B = 0
    · simp [hB]
    · have h0 : ω ≠ 0 := fun h0 => h (.inr ⟨h0, hB⟩)
      have h0' : ω' ≠ 0 := fun h0 => h' (.inr ⟨h0, hB⟩)
      rw [div_sub_div _ _ h0 h0', mul_div_assoc']; congr 1; ring
  have hP : ∀ p ∈ D.P, D.ρ p * ω' / (p ^ 2 - ω' ^ 2) - D.ρ p * ω / (p ^ 2 - ω ^ 2)
      = (ω' - ω) * (D.ρ p * (p ^ 2 + ω * ω') / ((p ^ 2 - ω ^ 2) * (p ^ 2 - ω' ^ 2))) := by
    intro p hp
    rw [div_sub_div _ _ (sq_sub_ne h' hp) (sq_sub_ne h hp), mul_div_assoc',
      mul_comm (p ^ 2 - ω ^ 2)]
    congr 1
    ring
  have hs := sum_congr rfl hP
  rw [sum_sub_distrib, ← mul_sum] at hs
  simp only [X, S]
  linear_combination hB + hs

/-- **The slope is positive at every regular point.** -/
theorem slope_pos {ω : K} (h : ¬ D.IsPole ω) : 0 < D.S ω ω := by
  have h1 : 0 ≤ D.B / (ω * ω) := div_nonneg D.B_nonneg (mul_self_nonneg ω)
  have h2 : ∀ p ∈ D.P, 0 < D.ρ p * (p ^ 2 + ω * ω) / ((p ^ 2 - ω ^ 2) * (p ^ 2 - ω ^ 2)) :=
    fun p hp => div_pos (mul_pos (D.ρ_pos p hp)
      (add_pos_of_pos_of_nonneg (pow_pos (D.P_pos p hp) 2) (mul_self_nonneg ω)))
      (mul_self_pos.2 (sq_sub_ne h hp))
  have h3 := sum_nonneg fun p hp => (h2 p hp).le
  have hA := D.A_nonneg
  unfold S
  rcases D.nontrivial with h0 | h0 | h0
  · linarith
  · have hω : ω ≠ 0 := fun h' => h (.inr ⟨h', h0.ne'⟩)
    have := div_pos h0 (mul_self_pos.2 hω)
    linarith
  · have := sum_pos h2 h0
    linarith

/-- **`X` increases strictly on every interval without poles.** -/
theorem X_lt {ω ω' : K} (hlt : ω < ω') (h : ∀ x, ω ≤ x → x ≤ ω' → ¬ D.IsPole x) :
    D.X ω < D.X ω' := by
  have hω := h ω le_rfl hlt.le
  have hω' := h ω' hlt.le le_rfl
  rw [← sub_pos, X_sub hω hω']
  refine mul_pos (sub_pos.2 hlt) ?_
  have h1 : 0 ≤ D.B / (ω * ω') ∧ (0 < D.B → 0 < D.B / (ω * ω')) := by
    by_cases hB : D.B = 0
    · simp [hB]
    · have hpos : 0 < ω * ω' := by
        rcases lt_or_ge 0 ω with h0 | h0
        · exact mul_pos h0 (h0.trans hlt)
        · rcases lt_or_ge ω' 0 with h1 | h1
          · exact mul_pos_of_neg_of_neg (hlt.trans h1) h1
          · exact absurd (.inr ⟨rfl, hB⟩) (h 0 h0 h1)
      have := div_pos (lt_of_le_of_ne D.B_nonneg (Ne.symm hB)) hpos
      exact ⟨this.le, fun _ => this⟩
  have h2 : ∀ p ∈ D.P, 0 < D.ρ p * (p ^ 2 + ω * ω') / ((p ^ 2 - ω ^ 2) * (p ^ 2 - ω' ^ 2)) := by
    intro p hp
    have hp0 := D.P_pos p hp
    have hnp : ¬ (ω ≤ p ∧ p ≤ ω') := fun hh => h p hh.1 hh.2 (.inl (by rwa [abs_of_pos hp0]))
    have hnm : ¬ (ω ≤ -p ∧ -p ≤ ω') := fun hh => h (-p) hh.1 hh.2
      (.inl (by rwa [abs_neg, abs_of_pos hp0]))
    have key : 0 < p ^ 2 + ω * ω' ∧ 0 < (p ^ 2 - ω ^ 2) * (p ^ 2 - ω' ^ 2) := by
      have e : ∀ x : K, p ^ 2 - x ^ 2 = (p - x) * (p + x) := fun x => by ring
      rw [e, e]
      rcases lt_or_ge p ω with h3 | h3
      · have h4 := h3.trans hlt
        have h5 : 0 < ω := hp0.trans h3
        have h6 : 0 < ω' := hp0.trans h4
        exact ⟨add_pos (pow_pos hp0 2) (mul_pos h5 h6), mul_pos_of_neg_of_neg
          (mul_neg_of_neg_of_pos (sub_neg.2 h3) (add_pos hp0 h5))
          (mul_neg_of_neg_of_pos (sub_neg.2 h4) (add_pos hp0 h6))⟩
      · have h4 : ω' < p := not_le.1 fun hh => hnp ⟨h3, hh⟩
        rcases lt_or_ge ω' (-p) with h5 | h5
        · have h6 := hlt.trans h5
          have h7 : ω' < 0 := h5.trans (neg_lt_zero.2 hp0)
          have h8 : ω < 0 := hlt.trans h7
          exact ⟨add_pos (pow_pos hp0 2) (mul_pos_of_neg_of_neg h8 h7), mul_pos_of_neg_of_neg
            (mul_neg_of_pos_of_neg (by linarith) (by linarith))
            (mul_neg_of_pos_of_neg (by linarith) (by linarith))⟩
        · have h6 : -p < ω := not_le.1 fun hh => hnm ⟨hh, h5⟩
          have a1 : 0 < p - ω := by linarith
          have a2 : 0 < p + ω := by linarith
          have a3 : 0 < p - ω' := by linarith
          have a4 : 0 < p + ω' := by linarith
          refine ⟨?_, mul_pos (mul_pos a1 a2) (mul_pos a3 a4)⟩
          have := add_pos (mul_pos a1 a3) (mul_pos a2 a4)
          nlinarith
    exact div_pos (mul_pos (D.ρ_pos p hp) key.1) key.2
  have h3 := sum_nonneg fun p hp => (h2 p hp).le
  have hA := D.A_nonneg
  unfold S
  rcases D.nontrivial with h0 | h0 | h0
  · linarith [h1.1]
  · linarith [h1.2 h0]
  · linarith [h1.1, sum_pos h2 h0]

variable (D) in
/-- The numerator of `X` for the denominator `ω ∏ (p² - ω²)`. -/
def num (ω : K) : K := (D.A * ω ^ 2 - D.B) * ∏ p ∈ D.P, (p ^ 2 - ω ^ 2)
  + ∑ p ∈ D.P, D.ρ p * ω ^ 2 * ∏ p' ∈ D.P.erase p, (p' ^ 2 - ω ^ 2)

theorem num_eq {ω : K} (h0 : ω ≠ 0) (h : ¬ D.IsPole ω) :
    D.num ω = D.X ω * (ω * ∏ p ∈ D.P, (p ^ 2 - ω ^ 2)) := by
  have hP : ∀ p ∈ D.P, D.ρ p * ω ^ 2 * ∏ p' ∈ D.P.erase p, (p' ^ 2 - ω ^ 2)
      = D.ρ p * ω / (p ^ 2 - ω ^ 2) * (ω * ∏ p ∈ D.P, (p ^ 2 - ω ^ 2)) := by
    intro p hp
    rw [← mul_prod_erase D.P _ hp, div_mul_eq_mul_div, eq_div_iff (sq_sub_ne h hp)]
    ring
  rw [num, sum_congr rfl hP, ← sum_mul, X]
  have hB : D.B / ω * ω = D.B := div_mul_cancel₀ _ h0
  linear_combination (∏ p ∈ D.P, (p ^ 2 - ω ^ 2)) * hB

theorem num_pole {q : K} (hq : q ∈ D.P) :
    D.num q = D.ρ q * q ^ 2 * ∏ p ∈ D.P.erase q, (p ^ 2 - q ^ 2) := by
  have h0 : ∏ p ∈ D.P, (p ^ 2 - q ^ 2) = 0 := prod_eq_zero hq (sub_self _)
  rw [num, h0, mul_zero, zero_add, sum_eq_single q]
  · intro p _ hpq
    have : ∏ p' ∈ D.P.erase p, (p' ^ 2 - q ^ 2) = 0 :=
      prod_eq_zero (mem_erase.2 ⟨hpq.symm, hq⟩) (sub_self _)
    rw [this, mul_zero]
  · exact fun h => absurd hq h

/-- **The numerator has opposite signs at two consecutive poles.** -/
theorem num_mul_num_neg {u v : K} (hu : 0 ≤ u) (huv : u < v) (hpu : D.IsPole u) (hpv : D.IsPole v)
    (hgap : ∀ x, u < x → x < v → ¬ D.IsPole x) : D.num u * D.num v < 0 := by
  have hv0 : 0 < v := hu.trans_lt huv
  have hv : v ∈ D.P := by
    rcases hpv with h | h
    · rwa [abs_of_pos hv0] at h
    · exact absurd h.1 hv0.ne'
  have hout : ∀ p ∈ D.P, p ≠ u → p ≠ v → 0 < (p ^ 2 - u ^ 2) * (p ^ 2 - v ^ 2) := by
    intro p hp hpu hpv
    have hp0 := D.P_pos p hp
    have e : ∀ x : K, p ^ 2 - x ^ 2 = (p - x) * (p + x) := fun x => by ring
    rw [e, e]
    rcases lt_or_gt_of_ne hpu with h | h
    · exact mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos (sub_neg.2 h) (by linarith))
        (mul_neg_of_neg_of_pos (sub_neg.2 (h.trans huv)) (by linarith))
    · have h' : v < p := lt_of_le_of_ne (not_lt.1 fun h' => hgap p h h'
        (.inl (by rwa [abs_of_pos hp0]))) (Ne.symm hpv)
      exact mul_pos (mul_pos (sub_pos.2 h) (by linarith)) (mul_pos (sub_pos.2 h') (by linarith))
  have hsq : u ^ 2 < v ^ 2 := pow_lt_pow_left₀ huv hu two_ne_zero
  by_cases huP : u ∈ D.P
  · have hu0 := D.P_pos u huP
    rw [num_pole huP, num_pole hv, ← mul_prod_erase (D.P.erase u) _ (mem_erase.2 ⟨huv.ne', hv⟩),
      ← mul_prod_erase (D.P.erase v) _ (mem_erase.2 ⟨huv.ne, huP⟩), erase_right_comm]
    set Q := (D.P.erase v).erase u
    have hQ : 0 < (∏ p ∈ Q, (p ^ 2 - u ^ 2)) * ∏ p ∈ Q, (p ^ 2 - v ^ 2) := by
      rw [← prod_mul_distrib]
      refine prod_pos fun p hp => ?_
      obtain ⟨h1, h2⟩ := mem_erase.1 hp
      exact hout p (mem_of_mem_erase h2) h1 (mem_erase.1 h2).1
    have hc : 0 < D.ρ u * u ^ 2 * (D.ρ v * v ^ 2) * ((v ^ 2 - u ^ 2) * (v ^ 2 - u ^ 2)) :=
      mul_pos (mul_pos (mul_pos (D.ρ_pos u huP) (pow_pos hu0 2))
        (mul_pos (D.ρ_pos v hv) (pow_pos hv0 2))) (mul_self_pos.2 (sub_pos.2 hsq).ne')
    have := mul_pos hc hQ
    linarith
  · obtain ⟨rfl, hB⟩ : u = 0 ∧ D.B ≠ 0 := by
      rcases hpu with h | h
      · rw [abs_of_nonneg hu] at h; exact absurd h huP
      · exact h
    have hB' := lt_of_le_of_ne D.B_nonneg (Ne.symm hB)
    have h0 : D.num 0 = - D.B * ∏ p ∈ D.P, p ^ 2 := by simp [num]
    rw [h0, num_pole hv]
    have h1 : 0 < ∏ p ∈ D.P, p ^ 2 := prod_pos fun p hp => pow_pos (D.P_pos p hp) 2
    have h2 : 0 < ∏ p ∈ D.P.erase v, (p ^ 2 - v ^ 2) := by
      refine prod_pos fun p hp => ?_
      obtain ⟨hpv, hp⟩ := mem_erase.1 hp
      have := hout p hp (D.P_pos p hp).ne' hpv
      have h3 : 0 < p ^ 2 - 0 ^ 2 := by simpa using pow_pos (D.P_pos p hp) 2
      exact (mul_pos_iff_of_pos_left h3).1 this
    have := mul_pos (mul_pos hB' h1) (mul_pos (mul_pos (D.ρ_pos v hv) (pow_pos hv0 2)) h2)
    linarith

/-- **Diagonal form gives a reactance function.** -/
theorem exists_reactance (hsqrt : ∀ x : K, 0 ≤ x → ∃ y, 0 ≤ y ∧ y ^ 2 = x) {κ : Type*} [Fintype κ]
    (g t : κ → K) (hg : ∀ j, 0 ≤ g j) (ht0 : ∀ j, 0 ≤ t j) (ht1 : ∀ j, t j ≤ 1)
    (hne : ∃ j, g j ≠ 0) :
    ∃ D : Reactance K, ∀ ω, ω ≠ 0 →
      (D.IsPole ω ↔ ∃ j, g j ≠ 0 ∧ (1 - t j) - t j * ω ^ 2 = 0) ∧
      D.X ω = ∑ j, g j * ω / ((1 - t j) - t j * ω ^ 2) := by
  classical
  have hex : ∀ j, ∃ y, 0 ≤ y ∧ y ^ 2 = (1 - t j) / t j := fun j =>
    hsqrt _ (div_nonneg (sub_nonneg.2 (ht1 j)) (ht0 j))
  choose p hp0 hp using hex
  set T : Finset κ := univ.filter fun j => g j ≠ 0 ∧ t j ≠ 0 ∧ t j ≠ 1
  have hT : ∀ j ∈ T, 0 < g j ∧ 0 < t j ∧ t j < 1 := fun j hj => by
    obtain ⟨h1, h2, h3⟩ := (mem_filter.1 hj).2
    exact ⟨lt_of_le_of_ne (hg j) (Ne.symm h1), lt_of_le_of_ne (ht0 j) (Ne.symm h2),
      lt_of_le_of_ne (ht1 j) h3⟩
  have hpp : ∀ j, t j ≠ 0 → t j * p j ^ 2 = 1 - t j := fun j h => by
    rw [hp, mul_div_cancel₀ _ h]
  have hppos : ∀ j ∈ T, 0 < p j := fun j hj => by
    refine lt_of_le_of_ne (hp0 j) fun h => ?_
    have := hpp j (hT j hj).2.1.ne'
    rw [← h] at this
    have h3 := (hT j hj).2.2
    simp at this; linarith
  have hden : ∀ j ω, t j ≠ 0 → (1 - t j) - t j * ω ^ 2 = t j * (p j ^ 2 - ω ^ 2) := fun j ω h => by
    rw [← hpp j h]; ring
  let D : Reactance K :=
    { A := ∑ j, if t j = 0 then g j else 0
      B := ∑ j, if t j = 1 then g j else 0
      P := T.image p
      ρ := fun q => ∑ j ∈ T with p j = q, g j / t j
      A_nonneg := sum_nonneg fun j _ => by split_ifs; exacts [hg j, le_rfl]
      B_nonneg := sum_nonneg fun j _ => by split_ifs; exacts [hg j, le_rfl]
      P_pos := fun q hq => by
        obtain ⟨j, hj, rfl⟩ := mem_image.1 hq; exact hppos j hj
      ρ_pos := fun q hq => by
        obtain ⟨j, hj, rfl⟩ := mem_image.1 hq
        exact sum_pos (fun i hi => div_pos (hT i (mem_filter.1 hi).1).1 (hT i (mem_filter.1 hi).1).2.1)
          ⟨j, mem_filter.2 ⟨hj, rfl⟩⟩
      nontrivial := by
        obtain ⟨j, hj⟩ := hne
        have hj' := lt_of_le_of_ne (hg j) (Ne.symm hj)
        by_cases h0 : t j = 0
        · exact .inl (sum_pos' (fun i _ => by split_ifs; exacts [hg i, le_rfl])
            ⟨j, mem_univ _, by rwa [if_pos h0]⟩)
        · by_cases h1 : t j = 1
          · exact .inr (.inl (sum_pos' (fun i _ => by split_ifs; exacts [hg i, le_rfl])
              ⟨j, mem_univ _, by rwa [if_pos h1]⟩))
          · exact .inr (.inr ⟨p j, mem_image_of_mem _ (mem_filter.2 ⟨mem_univ _, hj, h0, h1⟩)⟩) }
  refine ⟨D, fun ω hω => ⟨?_, ?_⟩⟩
  · constructor
    · rintro (h | h)
      · obtain ⟨j, hj, hjω⟩ := mem_image.1 h
        refine ⟨j, (hT j hj).1.ne', ?_⟩
        rw [hden j ω (hT j hj).2.1.ne', hjω, sq_abs, sub_self, mul_zero]
      · exact absurd h.1 hω
    · rintro ⟨j, hj, h⟩
      have h0 : t j ≠ 0 := fun h0 => by rw [h0] at h; simp at h
      have h1 : t j ≠ 1 := fun h1 => by rw [h1] at h; simp [hω] at h
      rw [hden j ω h0] at h
      have h' := (mul_eq_zero.1 h).resolve_left h0
      refine .inl (mem_image.2 ⟨j, mem_filter.2 ⟨mem_univ _, hj, h0, h1⟩, ?_⟩)
      rw [← abs_of_nonneg (hp0 j)]
      exact (sq_eq_sq_iff_abs_eq_abs _ _).1 (sub_eq_zero.1 h')
  · have hterm : ∀ j, g j * ω / ((1 - t j) - t j * ω ^ 2)
        = (if t j = 0 then g j else 0) * ω - (if t j = 1 then g j else 0) / ω
          + if j ∈ T then g j / t j * ω / (p j ^ 2 - ω ^ 2) else 0 := by
      intro j
      by_cases h0 : t j = 0
      · have hj : j ∉ T := fun h => (mem_filter.1 h).2.2.1 h0
        simp [h0, hj]
      · by_cases h1 : t j = 1
        · have hj : j ∉ T := fun h => (mem_filter.1 h).2.2.2 h1
          rw [if_neg h0, if_pos h1, if_neg hj, h1, sub_self, one_mul, zero_sub, div_neg, sq,
            mul_div_mul_right _ _ hω]
          ring
        · rw [if_neg h0, if_neg h1, zero_mul, zero_div, sub_zero, zero_add]
          by_cases hj : g j = 0
          · simp [hj]
          · rw [if_pos (mem_filter.2 ⟨mem_univ _, hj, h0, h1⟩), hden j ω h0, div_mul_eq_mul_div,
              div_div]
    simp_rw [hterm]
    rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_div, sum_ite_mem, univ_inter]
    change _ + ∑ q ∈ T.image p, (∑ j ∈ T with p j = q, g j / t j) * ω / (q ^ 2 - ω ^ 2) = _
    congr 1
    rw [← sum_fiberwise_of_maps_to (g := p) (t := T.image p) fun j hj => mem_image_of_mem p hj]
    refine sum_congr rfl fun q _ => ?_
    rw [sum_mul, sum_div]
    exact sum_congr rfl fun j hj => by rw [(mem_filter.1 hj).2]

end Reactance

end MathlibExt.Electrical
