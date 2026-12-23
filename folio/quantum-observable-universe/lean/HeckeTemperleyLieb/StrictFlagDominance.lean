import HeckeTemperleyLieb.NilpotentJordanType
import HeckeTemperleyLieb.SpechtSignCharacterisation

/-!
# Which strict flags exist

* `dom_of_strictFlag`: a strict flag with codimensions `m₀, m₁, …` for an `N` of type `μ`
  forces `m₀ + … + m_{j−1} ≤ μ'_0 + … + μ'_{j−1}` for all `j`;
* `eq_of_strictFlag`: if the codimensions are the columns of `ν` and `n(μ) ≤ n(ν)`, then `ν = μ`;
* `eq_of_dom_of_nStat`: if `μ ⊵ ν` and `n(ν) ≤ n(μ)`, then `ν = μ`.
-/

open scoped BigOperators

namespace QOU.Springer

open Module Submodule QOU.Mathlib QOU.BraidKnot.SpechtClassification

section

variable {F V : Type} [Field F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]

theorem dom_of_strictFlag {N : End F V} (c : ℕ → ℕ) : ∀ (r j₀ : ℕ) (W : Submodule F V)
    (l : List (Submodule F V)), IsStrictFlag N W ((List.range' j₀ r).map c) l →
    ∀ j ≤ r, finrank F (W.map (N ^ j)) + ∑ i ∈ Finset.range j, c (j₀ + i) ≤ finrank F W := by
  intro r
  induction r with
  | zero =>
    intro j₀ W l _ j hj
    obtain rfl : j = 0 := by omega
    rw [map_pow_zero, Finset.sum_range_zero, add_zero]
  | succ r ih =>
    intro j₀ W l hl j hj
    rw [List.range'_succ, List.map_cons] at hl
    cases l with
    | nil => exact hl.elim
    | cons U l =>
      obtain ⟨⟨h1, h2, h3⟩, h4⟩ := hl
      cases j with
      | zero => rw [map_pow_zero, Finset.sum_range_zero, add_zero]
      | succ j =>
        have := ih (j₀ + 1) U l h4 j (by omega)
        have hle : finrank F (W.map (N ^ (j + 1))) ≤ finrank F (U.map (N ^ j)) := by
          rw [map_pow_succ']
          exact Submodule.finrank_mono (Submodule.map_mono h1)
        rw [Finset.sum_range_succ']
        rw [Finset.sum_congr rfl fun i _ =>
          congrArg c (show j₀ + (i + 1) = j₀ + 1 + i by ring), add_zero]
        omega

end

/-! ### `n(λ)` and dominance -/

/-- `n(λ) = ∑_j C(λ'_j, 2)`. -/
lemma nStat_eq_choose (μ : YoungDiagram) {r : ℕ} (hr : μ.cells.card ≤ r) :
    nStat μ = ∑ j ∈ Finset.range r, (μ.colLen j).choose 2 := by
  unfold nStat
  rw [← Finset.sum_fiberwise_of_maps_to (s := μ.cells) (t := Finset.range r) (g := fun x => x.2)
    fun x hx => Finset.mem_range.2 ((snd_lt_of_mem ((YoungDiagram.mem_cells _).1 hx)).trans_le hr)]
  refine Finset.sum_congr rfl fun j _ => ?_
  have : μ.cells.filter (fun x => x.2 = j) = μ.col j := by
    ext x; rw [YoungDiagram.mem_col_iff, Finset.mem_filter, YoungDiagram.mem_cells]
  rw [this, YoungDiagram.col_eq_prod, Finset.sum_product]
  simp only [Finset.sum_singleton]
  rw [Finset.sum_range_id, Nat.choose_two_right]

/-- Abel summation against a decreasing weight. -/
lemma abel_nonneg (b : ℕ → ℤ) (d : ℕ → ℤ) (hb : Antitone b)
    (hd : ∀ j, 0 ≤ ∑ i ∈ Finset.range j, d i) (r : ℕ) :
    b r * ∑ i ∈ Finset.range r, d i ≤ ∑ i ∈ Finset.range r, b i * d i := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Finset.sum_range_succ _ r, Finset.sum_range_succ (fun i => b i * d i)]
    have h1 := hd (r + 1)
    rw [Finset.sum_range_succ] at h1
    have h2 : b (r + 1) ≤ b r := hb (Nat.le_succ r)
    nlinarith [mul_le_mul_of_nonneg_right h2 h1]

/-- If the column sums of `μ` are at least those of `ν` and `n(μ) ≤ n(ν)`, then `ν = μ`. -/
theorem eq_of_cols_dom {μ ν : YoungDiagram} (hc : μ.cells.card = ν.cells.card)
    (hdom : ∀ j, ∑ i ∈ Finset.range j, ν.colLen i ≤ ∑ i ∈ Finset.range j, μ.colLen i)
    (hn : nStat μ ≤ nStat ν) : ν = μ := by
  set r := μ.cells.card with hr
  let a : ℕ → ℤ := fun j => μ.colLen j
  let b : ℕ → ℤ := fun j => ν.colLen j
  have hA := abel_nonneg b (fun j => a j - b j)
    (fun i j h => Nat.cast_le.2 (ν.colLen_anti i j h))
    (fun j => by
      rw [Finset.sum_sub_distrib, sub_nonneg]
      simp only [a, b]
      exact_mod_cast hdom j) r
  have hab : ∑ i ∈ Finset.range r, (a i - b i) = 0 := by
    have h1 := sum_colLen_all μ (r := r) le_rfl
    have h2 := sum_colLen_all ν (r := r) hc.ge
    rw [Finset.sum_sub_distrib, sub_eq_zero]
    simp only [a, b]
    exact_mod_cast h1.trans (hc.trans h2.symm)
  rw [hab, mul_zero] at hA
  have hch : ∀ m : ℕ, 2 * ((m.choose 2 : ℕ) : ℤ) = (m : ℤ) * m - m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [Nat.choose_succ_succ' m 1, Nat.choose_one_right]; push_cast; linarith
  have hn' : ∑ i ∈ Finset.range r, ((a i * a i - a i) - (b i * b i - b i)) ≤ 0 := by
    rw [nStat_eq_choose μ (r := r) le_rfl, nStat_eq_choose ν (r := r) hc.ge] at hn
    have hn2 : 2 * ∑ i ∈ Finset.range r, (((μ.colLen i).choose 2 : ℕ) : ℤ) ≤
        2 * ∑ i ∈ Finset.range r, (((ν.colLen i).choose 2 : ℕ) : ℤ) := by
      exact_mod_cast Nat.mul_le_mul_left 2 hn
    rw [Finset.mul_sum, Finset.mul_sum, ← sub_nonpos, ← Finset.sum_sub_distrib] at hn2
    simpa only [hch] using hn2
  have hsq : ∑ i ∈ Finset.range r, (a i - b i) ^ 2 ≤ 0 := by
    have : ∑ i ∈ Finset.range r, (a i - b i) ^ 2 =
        ∑ i ∈ Finset.range r, ((a i * a i - a i) - (b i * b i - b i)) +
        ∑ i ∈ Finset.range r, (a i - b i) - 2 * ∑ i ∈ Finset.range r, b i * (a i - b i) := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
    rw [this, hab]; linarith
  have hz := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (a i - b i)).1
    (le_antisymm hsq (Finset.sum_nonneg fun i _ => sq_nonneg _))
  apply YoungDiagram.ext
  ext ⟨i, j⟩
  have hj : ν.colLen j = μ.colLen j := by
    by_cases hjr : j < r
    · have := pow_eq_zero_iff two_ne_zero |>.1 (hz j (Finset.mem_range.2 hjr))
      have : (μ.colLen j : ℤ) = ν.colLen j := sub_eq_zero.1 this
      exact_mod_cast this.symm
    · rw [colLen_eq_zero μ (not_lt.1 hjr), colLen_eq_zero ν (hc ▸ not_lt.1 hjr)]
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
    YoungDiagram.mem_iff_lt_colLen, hj]

/-- `n(μ)` through partial row sums. -/
lemma nStat_add_rows (μ : YoungDiagram) (r : ℕ) (hr : μ.cells.card ≤ r) :
    nStat μ + ∑ j ∈ Finset.range r, ∑ i ∈ Finset.range (j + 1), μ.rowLen i =
      r * μ.cells.card := by
  have h1 : ∀ j, ∑ i ∈ Finset.range (j + 1), μ.rowLen i =
      ∑ x ∈ μ.cells, if x.1 < j + 1 then 1 else 0 := by
    intro j
    have := sum_colLen μ.transpose (j + 1)
    simp only [YoungDiagram.colLen_transpose] at this
    rw [this, ← Finset.sum_filter, ← Finset.card_eq_sum_ones]
    refine Finset.card_bij (fun x _ => x.swap) (fun x hx => ?_)
      (fun _ _ _ _ h => Prod.swap_injective h) fun x hx => ⟨x.swap, ?_, Prod.swap_swap x⟩
    · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
      exact Finset.mem_filter.2 ⟨(YoungDiagram.mem_cells _).2
        (YoungDiagram.mem_transpose.1 ((YoungDiagram.mem_cells _).1 h1)), h2⟩
    · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
      exact Finset.mem_filter.2 ⟨(YoungDiagram.mem_cells _).2
        (YoungDiagram.mem_transpose.2 (by rw [Prod.swap_swap]; exact (YoungDiagram.mem_cells _).1 h1)), h2⟩
  simp only [h1]
  rw [Finset.sum_comm, nStat, ← Finset.sum_add_distrib, mul_comm, ← smul_eq_mul,
    ← Finset.sum_const]
  refine Finset.sum_congr rfl fun x hx => ?_
  have hx1 : x.1 < r := by
    have := snd_lt_of_mem (μ := μ.transpose) (x := x.swap) (YoungDiagram.mem_transpose.2
      (by rw [Prod.swap_swap]; exact (YoungDiagram.mem_cells _).1 hx))
    have hct : μ.transpose.cells.card = μ.cells.card := Finset.card_map _
    rw [hct] at this
    exact this.trans_le hr
  rw [← Finset.sum_filter, ← Finset.card_eq_sum_ones]
  have : (Finset.range r).filter (fun j => x.1 < j + 1) = Finset.Ico x.1 r := by
    ext j; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]; omega
  rw [this, Nat.card_Ico]
  omega

lemma sum_rowLen_all (μ : YoungDiagram) {r : ℕ} (hr : μ.cells.card ≤ r) :
    ∑ i ∈ Finset.range r, μ.rowLen i = μ.cells.card := by
  have hct : μ.transpose.cells.card = μ.cells.card := Finset.card_map _
  have := sum_colLen_all μ.transpose (r := r) (hct ▸ hr)
  simpa only [YoungDiagram.colLen_transpose, hct] using this

/-- If `μ ⊵ ν` and `n(ν) ≤ n(μ)`, then `ν = μ`. -/
theorem eq_of_dom_of_nStat {μ ν : YoungDiagram} (hc : μ.cells.card = ν.cells.card)
    (hdom : partitionDom μ ν) (hn : nStat ν ≤ nStat μ) : ν = μ := by
  refine partitionDom_antisymm ν μ (fun i => ?_) hdom
  have a := nStat_add_rows μ μ.cells.card le_rfl
  have b := nStat_add_rows ν μ.cells.card hc.ge
  rw [← hc] at b
  have hle : ∀ j ∈ Finset.range μ.cells.card,
      ∑ i ∈ Finset.range (j + 1), ν.rowLen i ≤ ∑ i ∈ Finset.range (j + 1), μ.rowLen i :=
    fun j _ => hdom (j + 1)
  have heq := (Finset.sum_eq_sum_iff_of_le hle).1
    (le_antisymm (Finset.sum_le_sum hle) (by omega))
  rcases i with _ | i
  · simp
  · by_cases hi : i < μ.cells.card
    · exact (heq i (Finset.mem_range.2 hi)).ge
    · rw [sum_rowLen_all μ (by omega), sum_rowLen_all ν (by omega), hc]

/-- **A strict flag with the columns of `ν`, for `N` of type `μ` with `n(μ) ≤ n(ν)`, forces
`ν = μ`.** -/
theorem eq_of_strictFlag {F V : Type} [Field F] [AddCommGroup V] [Module F V]
    [FiniteDimensional F V] {N : End F V} {μ ν : YoungDiagram} (hJ : JType N ⊤ μ.colLen)
    (hν : ν.cells.card = finrank F V) (hn : nStat μ ≤ nStat ν) {m : ℕ} (hm : ν.cells.card = m)
    {l : List (Submodule F V)} (hl : IsStrictFlag N ⊤ ((List.range m).map ν.colLen) l) :
    ν = μ := by
  subst hm
  have hμ := jType_card hJ
  refine eq_of_cols_dom (hμ.trans hν.symm) (fun j => ?_) hn
  by_cases hj : j ≤ ν.cells.card
  · rw [List.range_eq_range'] at hl
    have a := dom_of_strictFlag ν.colLen _ 0 ⊤ l hl j hj
    have b := jType_finrank hJ j
    simp only [zero_add] at a
    omega
  · rw [sum_colLen_all μ (by omega), sum_colLen_all ν (by omega)]
    omega

end QOU.Springer
