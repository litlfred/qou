import QOU.FluidDynamics.AetherTLCellMarkov

/-!
# The Jones–Wenzl projectors have indicator cell characters

`tl_weights_unique` (`QOU.FluidDynamics.AetherTLCellTower`) proves that the weights of an
inclusion-compatible trace on the Temperley–Lieb tower are forced to be `c 0 · [j+1]`, under the
hypothesis `hind`: at every level `j` some element has the indicator vector of `j` as its cell
character. Here that hypothesis is discharged when the quantum integers are units.

`jw_cellChar`: with `δ = q + t`, `q t = 1` and `[1], …, [n+1]` units
(`IsUnit (qd q t i)` for `i ≤ n`), the Jones–Wenzl projector `p_{n+1} = jw δ n` of the corpus
(`QOU.MathlibExt.TemperleyLiebMarkov.jw`, on `n + 1` strands) has cell character

  `χ_{n+1, j}(p_{n+1}) = 1` if `j = n + 1`, and `0` otherwise.

* On the cell module with `n + 1` through strands (one basis vector, every point a defect), every
  generator acts by `0`, so every element acts by its augmentation (`rep_col_allDefect`), and
  `aug(p) = 1` because `1 − p` lies in the ideal spanned by the generators.
* On a cell module with fewer through strands, every link state has an arc between adjacent
  points `i, i + 1` (`exists_adjacent_arc`), so `e_i w = δ w`. Since `p e_i = 0`,
  `δ · (p w)_w = 0`, and `δ = [2]` is a unit, so the diagonal entry vanishes. This is where
  invertibility is genuinely needed: over `ℤ[q, t]/(q t − 1)` at a root of unity `[2]` can vanish
  and the projector does not exist.
* With more than `n + 1` through strands there is no link state (`cellChar_eq_zero`).

The units `[1], …, [n+1]` are exactly the hypotheses of the corpus's `jw_spec_of_isUnit`
(the Wenzl recursion divides by `[k+1]` for `k ≤ n`), restated through `qint_succ_eq_qd`.

`tlTower_indicator` packages this as the hypothesis of `tl_weights_unique`, and
`tl_weights_unique'` is `tl_weights_unique` with `hind` replaced by `∀ i, IsUnit (qd q t i)`.

-- Ref: [jones1983]; [wenzl1988]
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.FluidDynamics.AetherFusionCited (qd qd_zero qd_one qd_rec)

/-! ## The Chebyshev numbers of the corpus are the quantum dimensions -/

section Qint

variable {K : Type*} [CommRing K]

theorem qint_succ_eq_qd {q t δ : K} (hqt : q * t = 1) (hδ : δ = q + t) (k : ℕ) :
    qint δ (k + 1) = qd q t k := by
  subst hδ
  have key : ∀ k, qint (q + t) (k + 1) = qd q t k ∧ qint (q + t) (k + 2) = qd q t (k + 1) := by
    intro k
    induction k with
    | zero => exact ⟨by rw [qint_one, qd_zero], by rw [qint_two, qd_one]⟩
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      rw [show k + 1 + 2 = (k + 1) + 2 from rfl, qint_add_two, ih.2, ih.1,
        show k + 1 + 1 = k + 2 from rfl, qd_rec hqt]
  exact (key k).1

end Qint

/-! ## Link states with a defect at every point -/

section AllDefect

variable {L : ℕ}

/-- The link state with every point a defect. -/
def allDefect (L : ℕ) : LS L :=
  Subtype.mk (fun _ => none) ⟨fun _ _ h => (by cases h), fun _ h => (by cases h),
    fun _ _ _ h => (by cases h)⟩

theorem nd_allDefect (L : ℕ) : nd (allDefect L).1 = L := by
  unfold nd; simp [allDefect]

theorem eq_allDefect_of_nd {w : LS L} (h : nd w.1 = L) : w = allDefect L := by
  refine LS.ext (funext fun k => ?_)
  have hc : (univ.filter fun k => w.1 k = none).card = (univ : Finset (Fin L)).card := by
    rw [← nd_eq_card, h, card_univ, Fintype.card_fin]
  have := Finset.eq_univ_of_card _ (hc.trans (card_univ))
  have hk : k ∈ univ.filter fun k => w.1 k = none := by rw [this]; exact mem_univ k
  exact (mem_filter.mp hk).2

end AllDefect

/-! ## An arc between adjacent points -/

section Adjacent

variable {L : ℕ}

theorem exists_adjacent_arc_aux {p : Conf L} (hp : IsLS p) :
    ∀ d (a c : Fin L), p a = some c → a < c → c.val - a.val ≤ d →
      ∃ i : Fin L, ∃ h : i.val + 1 < L, p i = some ⟨i.val + 1, h⟩ := by
  intro d
  induction d with
  | zero => intro a c _ hac hd; exact absurd hac (by rw [Fin.lt_iff_val_lt_val]; omega)
  | succ d ih =>
    intro a c hpa hac hd
    rw [Fin.lt_iff_val_lt_val] at hac
    by_cases h1 : c.val = a.val + 1
    · refine ⟨a, by omega, ?_⟩
      rw [hpa]; congr 1; exact Fin.ext h1
    · let k : Fin L := ⟨a.val + 1, by omega⟩
      obtain ⟨m, hm, ham, hmc⟩ := hp.2.2 a c k hpa
        (by rw [Fin.lt_iff_val_lt_val]; show a.val < a.val + 1; omega)
        (by rw [Fin.lt_iff_val_lt_val]; show a.val + 1 < c.val; omega)
      rw [Fin.lt_iff_val_lt_val] at ham hmc
      have hkm : k.val < m.val := by
        show a.val + 1 < m.val
        have hmk : m ≠ k := fun e => hp.2.1 k (e ▸ hm)
        have : m.val ≠ a.val + 1 := fun e => hmk (Fin.ext e)
        omega
      exact ih k m hm (Fin.lt_iff_val_lt_val.mpr hkm) (by show m.val - (a.val + 1) ≤ d; omega)

/-- **Every link state with an arc has an arc between adjacent points.** -/
theorem exists_adjacent_arc {p : Conf L} (hp : IsLS p) {a : Fin L} (ha : p a ≠ none) :
    ∃ i : Fin L, ∃ h : i.val + 1 < L, p i = some ⟨i.val + 1, h⟩ := by
  obtain ⟨c, hc⟩ := Option.ne_none_iff_exists'.mp ha
  rcases lt_trichotomy a c with h | h | h
  · exact exists_adjacent_arc_aux hp _ a c hc h le_rfl
  · subst h; exact absurd hc (hp.2.1 a)
  · exact exists_adjacent_arc_aux hp _ c a (hp.1 _ _ hc) h le_rfl

/-- A link state with fewer than `L` defects has a paired point. -/
theorem exists_paired_of_nd_lt {w : LS L} (h : nd w.1 < L) : ∃ a, w.1 a ≠ none := by
  by_cases hex : ∃ a, w.1 a ≠ none
  · exact hex
  · have hall : ∀ a, w.1 a = none := fun a => by
      rcases hwa : w.1 a with _ | m
      · rfl
      · exact absurd ⟨a, by rw [hwa]; exact fun e => by cases e⟩ hex
    have hnd : nd w.1 = L := by
      rw [nd_eq_card]
      have : (univ.filter fun k => w.1 k = none) = univ := filter_true_of_mem fun k _ => hall k
      rw [this, card_univ, Fintype.card_fin]
    exact absurd h (by omega)

end Adjacent

/-! ## The column of the all-defect state -/

section Column

variable {K : Type*} [CommRing K] (δ : K)

/-- **On the all-defect state every element acts by its augmentation.** Every generator caps
two defects, which scores `0`. -/
theorem rep_col_allDefect (n : ℕ) (y : TLFin K δ n) (w' : LS (n + 1)) :
    rep δ n y w' (allDefect (n + 1))
      = if w' = allDefect (n + 1) then augmentation K δ adjFin y else 0 := by
  refine tl_induction δ (P := fun y => ∀ w' : LS (n + 1), rep δ n y w' (allDefect (n + 1))
      = if w' = allDefect (n + 1) then augmentation K δ adjFin y else 0) ?_ ?_ ?_ ?_ y w'
  · intro r w'
    rw [AlgHom.commutes, AlgHom.commutes, Matrix.algebraMap_matrix_apply]
  · intro i w'
    rw [rep_e, gen_apply, augmentation_e, coef_of_none δ rfl rfl]
    split_ifs <;> rfl
  · intro a b ha hb w'
    rw [map_add, Matrix.add_apply, ha, hb, map_add]
    split_ifs <;> simp
  · intro a b ha hb w'
    rw [map_mul, Matrix.mul_apply, Finset.sum_eq_single (allDefect (n + 1))]
    · rw [hb, if_pos rfl, ha, map_mul]
      split_ifs <;> simp
    · intro v _ hv
      rw [hb, if_neg hv, mul_zero]
    · intro h; exact absurd (mem_univ _) h

/-- On the top cell module (`n + 1` through strands) the character is the augmentation. -/
theorem cellChar_top (n : ℕ) (y : TLFin K δ n) :
    cellChar δ n y (n + 1) = augmentation K δ adjFin y := by
  rw [cellChar_eq_sum, Finset.sum_eq_single (allDefect (n + 1))]
  · rw [rep_col_allDefect, if_pos rfl]
  · intro w hw hne
    exact absurd (eq_allDefect_of_nd (mem_filter.mp hw).2) hne
  · intro h
    exact absurd (mem_filter.mpr ⟨mem_univ _, nd_allDefect (n + 1)⟩ :
      allDefect (n + 1) ∈ univ.filter (fun w : LS (n + 1) => nd w.1 = n + 1)) h

end Column

/-! ## The Jones–Wenzl projector -/

section JW

variable {K : Type*} [CommRing K] (δ : K)

/-- An element killed on the right by every generator has zero diagonal entries on every link
state with an arc, provided `δ` is a unit. -/
theorem rep_diag_eq_zero_of_mul_e {n : ℕ} (hδ : IsUnit δ) {p : TLFin K δ n}
    (hp : ∀ i, p * e K δ adjFin i = 0) {w : LS (n + 1)} {a : Fin (n + 1)} (ha : w.1 a ≠ none) :
    rep δ n p w w = 0 := by
  obtain ⟨i, hi, hwi⟩ := exists_adjacent_arc w.2 ha
  let g : Fin n := ⟨i.val, by omega⟩
  have hgc : g.castSucc = i := Fin.ext rfl
  have hgs : (g.succ : Fin (n + 1)) = ⟨i.val + 1, hi⟩ := Fin.ext rfl
  have hval : (g.succ : Fin (n + 1)).val = g.castSucc.val + 1 := succ_val_eq g
  have hj : w.1 g.castSucc = some g.succ := by rw [hgc, hgs]; exact hwi
  have h0 : (rep δ n p * gen δ g.castSucc g.succ) w w = 0 := by
    rw [← rep_e, ← map_mul, hp, map_zero, Matrix.zero_apply]
  rw [mul_gen_apply δ _ hval, coef_of_joined δ hj] at h0
  have he : (⟨act g.castSucc g.succ w.1, act_isLS hval w.2⟩ : LS (n + 1)) = w :=
    LS.ext (act_self w.2.1 hj)
  rw [he] at h0
  exact (hδ.mul_left_eq_zero).mp h0

/-- **The cell character of the Jones–Wenzl projector is an indicator.** With `δ = q + t`,
`q t = 1` and `[1], …, [n+1]` units, `χ_{n+1, j}(p_{n+1}) = δ_{j, n+1}`. -/
theorem jw_cellChar {q t : K} (hqt : q * t = 1) (hδ : δ = q + t) (n : ℕ)
    (hu : ∀ i ≤ n, IsUnit (qd q t i)) :
    cellChar δ n (jw δ n) = Pi.single (n + 1) 1 := by
  have hS : JWSpec δ n := jw_spec_of_isUnit δ n fun k hk => by
    rw [qint_succ_eq_qd hqt hδ]; exact hu k hk
  obtain ⟨hr, -, -, hJ, -⟩ := hS
  funext j
  rw [Pi.single_apply]
  rcases lt_trichotomy j (n + 1) with h | h | h
  · rw [if_neg (by omega), cellChar_eq_sum]
    refine sum_eq_zero fun w hw => ?_
    have hnd : nd w.1 < n + 1 := by rw [(mem_filter.mp hw).2]; exact h
    obtain ⟨a, ha⟩ := exists_paired_of_nd_lt hnd
    -- an arc exists, so there are at least two points and `δ = [2]` is among the units
    have hn : 1 ≤ n := by
      obtain ⟨c, hc⟩ := Option.ne_none_iff_exists'.mp ha
      have hca : c ≠ a := fun e => w.2.2.1 a (e ▸ hc)
      have := Fin.val_ne_of_ne hca
      omega
    have hδu : IsUnit δ := by rw [hδ, ← qd_one]; exact hu 1 hn
    exact rep_diag_eq_zero_of_mul_e δ hδu hr ha
  · subst h
    rw [if_pos rfl, cellChar_top]
    have h1 := aug_eq_zero_of_mem_genIdeal hJ
    rw [map_sub, map_one, sub_eq_zero] at h1
    exact h1.symm
  · rw [if_neg (by omega)]
    exact cellChar_eq_zero δ n _ j h

/-- **The tower realises every indicator up to level `j`.** At level `0` the unit has character
the indicator of `0`; at level `n + 1` the Jones–Wenzl projector `jw δ n` does. -/
theorem tlTower_indicator {q t : K} (hqt : q * t = 1) (hδ : δ = q + t) (j : ℕ)
    (hu : ∀ i < j, IsUnit (qd q t i)) :
    ∃ x : (tlTower δ).A j, (tlTower δ).χ j x = Pi.single j 1 := by
  cases j with
  | zero =>
    refine ⟨(1 : TLFin K δ 0), funext fun i => ?_⟩
    show cellChar δ 0 (1 : TLFin K δ 0) (i + 1) = _
    rw [Pi.single_apply]
    cases i with
    | zero => rw [if_pos rfl, cellChar_zero_one_one]
    | succ i => rw [if_neg (by omega), cellChar_eq_zero δ 0 _ _ (by omega)]
  | succ n =>
    exact ⟨jw δ n, jw_cellChar δ hqt hδ n fun i hi => hu i (by omega)⟩

/-- **`tl_weights_unique` without `hind`.** If every quantum integer `[i+1]` is a unit, then the
weights of any trace on the Temperley–Lieb tower that is inclusion-compatible with factor `q + t`
are `c 0 · [j+1]_q`. -/
theorem tl_weights_unique' {q t : K} (hqt : q * t = 1) (hδ : δ = q + t) (c : ℕ → K)
    (hu : ∀ i, IsUnit (qd q t i))
    (hcompat : ∀ M (x : (tlTower δ).A M),
      (tlTower δ).traceW c (M + 1) ((tlTower δ).incl M x) = (q + t) * (tlTower δ).traceW c M x) :
    ∀ j, c j = c 0 * qd q t j :=
  tl_weights_unique δ hqt c (fun j => tlTower_indicator δ hqt hδ j fun i _ => hu i) hcompat

end JW

/-! ## Non-vacuity -/

/-- At `q = t = 1` over `ℚ` every `[i+1] = i + 1` is a unit, so the hypothesis of
`tl_weights_unique'` (and of `jw_cellChar` at every level) can hold. -/
theorem qd_one_one_isUnit (i : ℕ) : IsUnit (qd (1 : ℚ) 1 i) := by
  have : qd (1 : ℚ) 1 i = ((i + 1 : ℕ) : ℚ) := by simp [qd]
  rw [this]
  exact isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero i))

end QOU.FluidDynamics.AetherTLCell
