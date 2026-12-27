import HeckeTemperleyLieb.PlancherelFirstMoment.ThreeCycle
import BraidKnotOctonion.YoungLatticeCornerCount
import HeckeTemperleyLieb.StandardYoungTableauBot

/-!
# From alternating functions to Young diagrams

`beta μ` is the increasing tuple of beta-numbers of a Young diagram `μ` with fewer than `N` rows.
Along `beta`, the operator `power 1` adds the values over the diagrams with one box removed and
`lower` adds the values over the diagrams with one box added. Hence

* `dimFun_beta`: `dimFun n` takes the value `f^μ` (the number of standard Young tableaux);
* `corr_eq_sum`: `corr n g = Σ_{μ ⊢ n} f^μ · g (beta μ)`;
* `sum_beta`: one-body sums over the beta-numbers are sums over the boxes.
-/

namespace QOU.PlancherelFirstMoment

open Finset Function QOU.Mathlib YoungDiagram

variable {R : Type*} [CommRing R] {N : ℕ}

/-- The increasing tuple of beta-numbers. -/
def beta (μ : YoungDiagram) : Fin N → ℕ := fun i => μ.rowLen (N - 1 - i) + i

theorem rowLen_eq_zero {μ : YoungDiagram} {r : ℕ} (h : μ.cells.card ≤ r) : μ.rowLen r = 0 := by
  by_contra h0
  have hsub : (range (r + 1)).image (fun k => (k, 0)) ⊆ μ.cells := by
    intro x hx
    obtain ⟨k, hk, rfl⟩ := mem_image.1 hx
    have h1 : (r, 0) ∈ μ := mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h0)
    exact μ.up_left_mem (by have := mem_range.1 hk; omega) le_rfl h1
  have := card_le_card hsub
  rw [card_image_of_injective _ fun a b e => (Prod.ext_iff.1 e).1, card_range] at this
  omega

theorem rowLen_le {μ : YoungDiagram} {a b : ℕ} (h : a ≤ b) : μ.rowLen b ≤ μ.rowLen a :=
  μ.rowLen_anti a b h

/-- The coordinate that holds row `r`. -/
def coord (r : ℕ) (h : r < N) : Fin N := ⟨N - 1 - r, by omega⟩

theorem beta_coord (μ : YoungDiagram) (r : ℕ) (h : r < N) :
    beta μ (coord r h) = μ.rowLen r + (N - 1 - r) := by
  simp only [beta, coord]
  rw [show N - 1 - (N - 1 - r) = r by omega]

theorem beta_addCell (μ : YoungDiagram) (s : ℕ × ℕ) (hs : IsAddableCell μ s) (h : s.1 < N) :
    beta (addCell μ s hs) = update (beta μ) (coord s.1 h) (beta μ (coord s.1 h) + 1) := by
  obtain ⟨a, b⟩ := s
  funext i
  by_cases hi : i = coord a h
  · subst hi
    rw [update_self, beta_coord, beta_coord, rowLen_addCell, if_pos rfl]; ring
  · rw [update_of_ne hi]
    simp only [beta]
    rw [rowLen_addCell, if_neg]
    rintro e
    exact hi (Fin.ext (by simp only [coord]; have := i.2; omega))

theorem beta_eraseCorner (μ : YoungDiagram) (s : ℕ × ℕ) (hs : IsCornerCell μ s) (h : s.1 < N) :
    beta (eraseCorner μ s hs) = update (beta μ) (coord s.1 h) (beta μ (coord s.1 h) - 1) := by
  obtain ⟨a, b⟩ := s
  have h1 := ((corner_iff μ a b).1 hs).1
  funext i
  by_cases hi : i = coord a h
  · subst hi
    rw [update_self, beta_coord, beta_coord, rowLen_eraseCorner, if_pos rfl]
    show μ.rowLen a - 1 + (N - 1 - a) = μ.rowLen a + (N - 1 - a) - 1
    omega
  · rw [update_of_ne hi]
    simp only [beta]
    rw [rowLen_eraseCorner, if_neg]
    rintro e
    exact hi (Fin.ext (by simp only [coord]; have := i.2; omega))

theorem coord_injective {a b : ℕ} (ha : a < N) (hb : b < N) (h : coord a ha = coord b hb) :
    a = b := by
  have := congrArg Fin.val h
  simp only [coord] at this
  omega

theorem addable_row_le {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    s.1 ≤ μ.cells.card := by
  obtain ⟨a, b⟩ := s
  have h := (addable_iff μ a b).1 hs
  by_contra hlt
  push_neg at hlt
  have h0 := rowLen_eq_zero (μ := μ) (r := a - 1) (by simp at hlt; omega)
  have h1 := h.2
  simp at hlt
  omega

theorem corner_row_lt {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsCornerCell μ s) :
    s.1 < μ.cells.card := by
  obtain ⟨a, b⟩ := s
  have h := (corner_iff μ a b).1 hs
  by_contra hlt
  push_neg at hlt
  have h0 := rowLen_eq_zero (μ := μ) (r := a) hlt
  omega

/-- `lower` along `beta` is the sum over the diagrams with one box added. -/
theorem lower_beta {g : (Fin N → ℕ) → R} (hg : Alt g) (μ : YoungDiagram) (hN : μ.cells.card < N) :
    lower g (beta μ) = ∑ s : {s : ℕ × ℕ // IsAddableCell μ s}, g (beta (addCell μ s.1 s.2)) := by
  rw [lower_apply]
  refine (sum_of_injOn (fun s : {s : ℕ × ℕ // IsAddableCell μ s} =>
    coord s.1.1 (lt_of_le_of_lt (addable_row_le s.2) hN)) ?_ (fun _ _ => mem_univ _) ?_ ?_).symm
  · rintro ⟨⟨a, b⟩, hs⟩ - ⟨⟨a', b'⟩, hs'⟩ - e
    have h := coord_injective _ _ e
    simp only at h
    subst h
    have h1 := ((addable_iff μ a b).1 hs).1
    have h2 := ((addable_iff μ a b').1 hs').1
    simp [h1, h2]
  · intro i _ hi
    have hr : N - 1 - (i : ℕ) < N := by have := i.2; omega
    have hc : coord (N - 1 - (i : ℕ)) hr = i := Fin.ext (by simp only [coord]; have := i.2; omega)
    have hna : ¬IsAddableCell μ (N - 1 - (i : ℕ), μ.rowLen (N - 1 - (i : ℕ))) := fun h =>
      hi ⟨⟨_, h⟩, by simp, hc⟩
    rw [addable_iff] at hna
    have hpos : N - 1 - (i : ℕ) ≠ 0 := fun h0 => hna ⟨rfl, Or.inl h0⟩
    have hle := rowLen_le (μ := μ) (show N - 1 - (i : ℕ) - 1 ≤ N - 1 - (i : ℕ) by omega)
    have heq : μ.rowLen (N - 1 - (i : ℕ) - 1) = μ.rowLen (N - 1 - (i : ℕ)) := by
      by_contra hne
      exact hna ⟨rfl, Or.inr (by omega)⟩
    have hj : (i : ℕ) + 1 < N := by omega
    have hij : i ≠ ⟨i + 1, hj⟩ := fun e => by have := congrArg Fin.val e; simp at this
    refine hg.tie _ i ⟨i + 1, hj⟩ hij ?_
    rw [update_self, update_of_ne hij.symm]
    simp only [beta]
    rw [show N - 1 - ((i : ℕ) + 1) = N - 1 - (i : ℕ) - 1 by omega, heq]
    ring
  · rintro ⟨s, hs⟩ -
    rw [beta_addCell μ s hs (lt_of_le_of_lt (addable_row_le hs) hN)]

/-- `power 1` along `beta` is the sum over the diagrams with one box removed. -/
theorem power_one_beta {g : (Fin N → ℕ) → R} (hg : Alt g) (μ : YoungDiagram)
    (hN : μ.cells.card < N) :
    power 1 g (beta μ) =
      ∑ s : {s : ℕ × ℕ // IsCornerCell μ s}, g (beta (eraseCorner μ s.1 s.2)) := by
  rw [power, raise_apply]
  refine (sum_of_injOn (fun s : {s : ℕ × ℕ // IsCornerCell μ s} =>
    coord s.1.1 ((corner_row_lt s.2).trans hN)) ?_ (fun _ _ => mem_univ _) ?_ ?_).symm
  · rintro ⟨⟨a, b⟩, hs⟩ - ⟨⟨a', b'⟩, hs'⟩ - e
    have h := coord_injective _ _ e
    simp only at h
    subst h
    have h1 := ((corner_iff μ a b).1 hs).1
    have h2 := ((corner_iff μ a b').1 hs').1
    have : b = b' := by omega
    simp [this]
  · intro i _ hi
    have hr : N - 1 - (i : ℕ) < N := by have := i.2; omega
    have hc : coord (N - 1 - (i : ℕ)) hr = i := Fin.ext (by simp only [coord]; have := i.2; omega)
    have hle := rowLen_le (μ := μ) (show N - 1 - (i : ℕ) ≤ N - 1 - (i : ℕ) + 1 by omega)
    have heq : μ.rowLen (N - 1 - (i : ℕ) + 1) = μ.rowLen (N - 1 - (i : ℕ)) := by
      by_contra hne
      refine hi ⟨⟨(N - 1 - (i : ℕ), μ.rowLen (N - 1 - (i : ℕ)) - 1), ?_⟩, by simp, hc⟩
      rw [corner_iff]
      omega
    split_ifs with h1
    swap; · rfl
    by_cases hi0 : (i : ℕ) = 0
    · have h0 := rowLen_eq_zero (μ := μ) (r := N - 1 - (i : ℕ)) (by omega)
      simp only [beta] at h1
      omega
    · have hj : (i : ℕ) - 1 < N := by have := i.2; omega
      have hij : i ≠ ⟨i - 1, hj⟩ := fun e => by have := congrArg Fin.val e; simp at this; omega
      rw [hg.tie _ i ⟨i - 1, hj⟩ hij ?_, mul_zero]
      rw [update_self, update_of_ne hij.symm]
      simp only [beta]
      have := i.2
      rw [show N - 1 - ((i : ℕ) - 1) = N - 1 - (i : ℕ) + 1 by omega, heq]
      omega
  · rintro ⟨⟨a, b⟩, hs⟩ -
    have h1 := ((corner_iff μ a b).1 hs).1
    have ha := (corner_row_lt hs).trans hN
    simp only
    rw [if_pos (by rw [beta_coord]; omega), one_mul, beta_eraseCorner μ (a, b) hs ha]

/-- **The dimension function is the number of standard Young tableaux.** -/
theorem dimFun_beta (n : ℕ) (hN : n < N) (μ : YoungDiagram) (hμ : μ.cells.card = n) :
    dimFun n (beta μ : Fin N → ℕ) = (numStandardYoungTableaux μ : R) := by
  induction n generalizing μ with
  | zero =>
    have : μ = ⊥ := by ext x; simp [card_eq_zero.1 hμ]
    subst this
    have hb : (beta (⊥ : YoungDiagram) : Fin N → ℕ) = fun i : Fin N => (i : ℕ) := by
      funext i
      rw [beta, rowLen_eq_zero (by simp), zero_add]
    rw [hb]
    show ground (vac : (Fin N → ℕ) → R) = _
    rw [ground_vac, numStandardYoungTableaux_bot, Nat.cast_one]
  | succ n ih =>
    rw [dimFun_succ, power_one_beta (dimFun_homog n).alt μ (by omega),
      numStandardYoungTableaux_branching (by omega), Nat.cast_sum]
    refine sum_congr rfl fun s _ => ih (by omega) _ ?_
    have := card_eraseCorner μ s.1 s.2
    omega

/-- **Correlations are sums over diagrams, weighted by the dimensions.** -/
theorem corr_eq_sum (n : ℕ) (hN : n < N) (g : (Fin N → ℕ) → R) (hg : Alt g) :
    corr n g = ∑ μ : {μ : YoungDiagram // μ.cells.card = n},
      (numStandardYoungTableaux μ.1 : R) * g (beta μ.1) := by
  induction n generalizing g with
  | zero =>
    have key : ∀ μ : {μ : YoungDiagram // μ.cells.card = 0},
        (numStandardYoungTableaux μ.1 : R) * g (beta μ.1) = ground g := by
      rintro ⟨μ, hμ⟩
      rw [← dimFun_beta 0 hN μ hμ]
      have hb : (beta μ : Fin N → ℕ) = fun i : Fin N => (i : ℕ) := by
        funext i
        rw [beta, rowLen_eq_zero (by omega), zero_add]
      rw [hb]
      show ground vac * _ = _
      rw [ground_vac, one_mul, ground]
    haveI : Unique {μ : YoungDiagram // μ.cells.card = 0} :=
      ⟨⟨⟨⊥, by simp⟩⟩, fun ⟨μ, hμ⟩ => Subtype.ext (by ext x; simp [card_eq_zero.1 hμ])⟩
    rw [Fintype.sum_unique, key, corr_zero]
  | succ n ih =>
    rw [corr_succ, ih (by omega) (lower g) (hg.op _ _)]
    calc _ = ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
          ∑ s : {s : ℕ × ℕ // IsAddableCell ν.1 s},
            (numStandardYoungTableaux ν.1 : R) * g (beta (addCell ν.1 s.1 s.2)) := by
          refine sum_congr rfl fun ν _ => ?_
          rw [← mul_sum, ← lower_beta hg ν.1 (by rw [ν.2]; omega)]
      _ = ∑ y : (Σ ν : {ν : YoungDiagram // ν.cells.card = n},
            {s : ℕ × ℕ // IsAddableCell ν.1 s}),
            (numStandardYoungTableaux y.1.1 : R) * g (beta (addCell y.1.1 y.2.1 y.2.2)) :=
          (Fintype.sum_sigma fun y : (Σ ν : {ν : YoungDiagram // ν.cells.card = n},
            {s : ℕ × ℕ // IsAddableCell ν.1 s}) =>
            (numStandardYoungTableaux y.1.1 : R) * g (beta (addCell y.1.1 y.2.1 y.2.2))).symm
      _ = ∑ x : (Σ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
            {c : ℕ × ℕ // IsCornerCell μ.1 c}),
            (numStandardYoungTableaux (eraseCorner x.1.1 x.2.1 x.2.2) : R) * g (beta x.1.1) := by
          refine (Fintype.sum_equiv (rankExchange n) _ _ ?_).symm
          rintro ⟨⟨μ, hμ⟩, ⟨c, hc⟩⟩
          have e := addCell_eraseCorner' c hc (isAddableCell_eraseCorner' c hc)
          show (numStandardYoungTableaux (eraseCorner μ c hc) : R) * g (beta μ) =
            (numStandardYoungTableaux (eraseCorner μ c hc) : R) *
              g (beta (addCell (eraseCorner μ c hc) c (isAddableCell_eraseCorner' c hc)))
          rw [e]
      _ = _ := by
          rw [Fintype.sum_sigma fun x : (Σ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
            {c : ℕ × ℕ // IsCornerCell μ.1 c}) =>
            (numStandardYoungTableaux (eraseCorner x.1.1 x.2.1 x.2.2) : R) * g (beta x.1.1)]
          refine sum_congr rfl fun μ _ => ?_
          rw [numStandardYoungTableaux_branching (μ := μ.1) (by rw [μ.2]; omega), Nat.cast_sum,
            sum_mul]

/-- **One-body sums over beta-numbers are sums over boxes.** The box `(r, c)` sits at position
`c + N - r`. -/
theorem sum_beta (g : ℕ → R) (μ : YoungDiagram) (hN : μ.cells.card ≤ N) :
    ∑ i : Fin N, ∑ y ∈ range (beta μ i), g (y + 1) - ∑ r ∈ range N, ∑ y ∈ range r, g (y + 1) =
      ∑ x ∈ μ.cells, g (x.2 + N - x.1) := by
  rw [← Fin.sum_univ_eq_sum_range (fun r => ∑ y ∈ range r, g (y + 1)), ← sum_sub_distrib,
    sum_finset_product μ.cells (range N) (fun r => range (μ.rowLen r)) fun p => ?_,
    ← Fin.sum_univ_eq_sum_range (fun r => ∑ c ∈ range (μ.rowLen r), g (c + N - r))]
  · refine Fintype.sum_equiv Fin.revPerm _ _ fun i => ?_
    have hi := i.2
    rw [beta, add_comm (μ.rowLen _), sum_range_add, add_sub_cancel_left]
    have e : ((Fin.revPerm i : Fin N) : ℕ) = N - 1 - i := by simp [Fin.val_rev]; omega
    rw [e]
    refine sum_congr rfl fun c _ => ?_
    congr 1; omega
  · obtain ⟨r, c⟩ := p
    simp only [mem_cells, mem_iff_lt_rowLen, mem_range]
    refine ⟨fun h => ⟨?_, h⟩, fun h => h.2⟩
    by_contra hr
    have := rowLen_eq_zero (μ := μ) (r := r) (by omega)
    omega

end QOU.PlancherelFirstMoment
