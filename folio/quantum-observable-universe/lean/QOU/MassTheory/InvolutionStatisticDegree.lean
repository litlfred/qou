import QOU.MassTheory.InvolutionStatisticGeneral
import QOU.MassTheory.HookMinimumCount

/-!
# `QOU.MassTheory.InvolutionStatisticDegree` — degree and symmetry of the involution statistic

For an involution `w` of `Sₙ` put `st(w) = 2 maj(w) + content(λ(w))`. `InvolutionStatisticGeneral`
proves `S(n) · q^{n(n−1)/2} = ∑_w q^{st(w)}`. This file proves, for every `n`, what is said about
that sum in `rem:binding-period-involution-statistic-degree`, and more. Let `H_min(n)` be the least
total hook length of a partition of `n`, and write `n = T_k + r` with `r ≤ k + 1`.

* `st_bounds`: `H_min(n) − n ≤ st(w) ≤ n² − H_min(n)`. In particular `st(w) ≥ 0`.
* `card_st_top`, `card_st_bot`: each bound is attained by exactly `(k + 1).choose r` involutions.
* `card_st_symm`: as many involutions have `st = d` as have `st = n(n − 1) − d`.
* `statPoly n = ∑_w X^{st(w)}`, with coefficients in `ℕ`: its degree is `n² − H_min(n)`, its order
  at `0` is `H_min(n) − n`, both extreme coefficients are `(k + 1).choose r`, and it is palindromic
  (`involution_statistic_degree`).
* `Sbal_mul_pow_eq_eval`: `S(n) · q^{n(n−1)/2} = statPoly n (q)` for every unit `q` of every
  commutative ring.
* `natDegree_map_statPoly`: over a semiring in which `(k + 1).choose r` is not zero the degree is
  still `n² − H_min(n)`.

## Method

`f_λ(X) · ∏_c [h(c)]_X = X^{n(λ)} [n]_X!` (`MajFormula.fmaj_mul_qHook`, proved there). All the
`[m]_X` are monic and palindromic. So `f_λ` is monic, its degree is read off, and
`X^{n(λ)} · reverse f_λ = f_λ` after cancelling the hooks (`fmaj_reverse`). The coefficients of
`f_λ` count standard tableaux by `maj`, which gives the range of `st` on each shape, with both ends
attained once, and its symmetry. `HookMinimumCount` counts the shapes that reach the two ends.
-/

namespace QOU.MassTheory.InvolutionStatisticDegree

open Finset Polynomial
open QOU.MassTheory.InvolutionStatisticHookMinimum QOU.MassTheory.HookMinimumCount
open QOU.Mass.InvolutionStatisticGeneral
open QOU.Mathlib QOU.Mathlib.MajFormula
open MajStandardization (SYTe)
open QOU.SchurWeyl.HookDivisibility (qIntPoly)
open QOU.QBeta.WenzlWeight (hook nPart)

/-! ## The `q`-integers are monic and palindromic -/

theorem coeff_qIntPoly (m i : ℕ) : (qIntPoly ℤ m).coeff i = if i < m then 1 else 0 := by
  simp [qIntPoly, coeff_X_pow]

theorem natDegree_qIntPoly_succ (m : ℕ) : (qIntPoly ℤ (m + 1)).natDegree = m := by
  refine le_antisymm (natDegree_le_iff_coeff_eq_zero.2 fun i hi => ?_)
    (le_natDegree_of_ne_zero ?_)
  · rw [coeff_qIntPoly, if_neg (by omega)]
  · rw [coeff_qIntPoly, if_pos (by omega)]; exact one_ne_zero

theorem monic_qIntPoly_succ (m : ℕ) : (qIntPoly ℤ (m + 1)).Monic := by
  rw [Monic, leadingCoeff, natDegree_qIntPoly_succ, coeff_qIntPoly, if_pos (by omega)]

theorem reverse_qIntPoly_succ (m : ℕ) : (qIntPoly ℤ (m + 1)).reverse = qIntPoly ℤ (m + 1) := by
  ext i
  rw [coeff_reverse, natDegree_qIntPoly_succ, coeff_qIntPoly, coeff_qIntPoly]
  rcases le_or_gt i m with h | h
  · rw [revAt_le h, if_pos (by omega), if_pos (by omega)]
  · rw [revAt_eq_self_of_lt h]

theorem reverse_prod_eq {ι : Type*} (s : Finset ι) (f : ι → ℤ[X])
    (h : ∀ i ∈ s, (f i).reverse = f i) : (∏ i ∈ s, f i).reverse = ∏ i ∈ s, f i := by
  induction s using Finset.cons_induction with
  | empty => simpa using reverse_C (1 : ℤ)
  | cons a s ha ih =>
    rw [prod_cons, reverse_mul_of_domain, h a (mem_cons_self a s),
      ih fun i hi => h i (mem_cons_of_mem hi)]

/-! ## One shape -/

theorem hook_pos {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ μ.cells) : 1 ≤ hook μ c := by
  rw [hook_eq_hookLength μ hc]; simp [hookLength]

/-- The product of the hook integers. -/
noncomputable def hookPoly (μ : YoungDiagram) : ℤ[X] := ∏ c ∈ μ.cells, qIntPoly ℤ (hook μ c)

theorem monic_hookPoly (μ : YoungDiagram) : (hookPoly μ).Monic :=
  monic_prod_of_monic _ _ fun c hc => by
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (hook_pos hc)
    rw [hm]; exact monic_qIntPoly_succ m

theorem natDegree_hookPoly (μ : YoungDiagram) :
    (hookPoly μ).natDegree = nPart μ + colSum μ := by
  rw [← sum_hook_sub_one, hookPoly, natDegree_prod_of_monic]
  · refine sum_congr rfl fun c hc => ?_
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (hook_pos hc)
    rw [hm, natDegree_qIntPoly_succ, Nat.add_sub_cancel]
  · intro c hc
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (hook_pos hc)
    rw [hm]; exact monic_qIntPoly_succ m

theorem reverse_hookPoly (μ : YoungDiagram) : (hookPoly μ).reverse = hookPoly μ :=
  reverse_prod_eq _ _ fun c hc => by
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (hook_pos hc)
    rw [hm]; exact reverse_qIntPoly_succ m

/-- The `q`-factorial `[n]_X!`. -/
noncomputable def factPoly (n : ℕ) : ℤ[X] := ∏ m ∈ range n, qIntPoly ℤ (m + 1)

theorem monic_factPoly (n : ℕ) : (factPoly n).Monic :=
  monic_prod_of_monic _ _ fun m _ => monic_qIntPoly_succ m

theorem natDegree_factPoly (n : ℕ) : (factPoly n).natDegree = ∑ m ∈ range n, m := by
  rw [factPoly, natDegree_prod_of_monic _ _ fun m _ => monic_qIntPoly_succ m]
  exact sum_congr rfl fun m _ => natDegree_qIntPoly_succ m

theorem hookPoly_mul_fmaj (μ : YoungDiagram) :
    hookPoly μ * fmaj μ = X ^ nPart μ * factPoly μ.cells.card :=
  fmaj_mul_qHook μ

theorem monic_fmaj (μ : YoungDiagram) : (fmaj μ).Monic :=
  (monic_hookPoly μ).of_mul_monic_left
    (hookPoly_mul_fmaj μ ▸ (monic_X_pow _).mul (monic_factPoly _))

/-- `deg f_λ = n(n−1)/2 − n(λ')`. -/
theorem natDegree_fmaj (μ : YoungDiagram) :
    (fmaj μ).natDegree + colSum μ = ∑ m ∈ range μ.cells.card, m := by
  have h := congrArg natDegree (hookPoly_mul_fmaj μ)
  rw [(monic_hookPoly μ).natDegree_mul (monic_fmaj μ),
    (monic_X_pow _).natDegree_mul (monic_factPoly _), natDegree_X_pow, natDegree_hookPoly,
    natDegree_factPoly] at h
  omega

/-- **`f_λ` is palindromic**, up to the power `X^{n(λ)}`. -/
theorem fmaj_reverse (μ : YoungDiagram) : X ^ nPart μ * (fmaj μ).reverse = fmaj μ := by
  have h := congrArg reverse (hookPoly_mul_fmaj μ)
  rw [reverse_mul_of_domain, reverse_X_pow_mul, reverse_hookPoly, factPoly,
    reverse_prod_eq _ _ fun m _ => reverse_qIntPoly_succ m, ← factPoly] at h
  refine mul_left_cancel₀ (monic_hookPoly μ).ne_zero ?_
  rw [hookPoly_mul_fmaj, ← h]
  ring

/-- `maj` of a standard tableau of shape `λ` is between `n(λ)` and `n(n−1)/2 − n(λ')`. -/
theorem maj_bounds (μ : YoungDiagram) (S : SYTe μ) :
    nPart μ ≤ S.maj ∧ S.maj ≤ (fmaj μ).natDegree := by
  have h : (fmaj μ).coeff S.maj ≠ 0 := by
    rw [coeff_fmaj]
    exact Nat.cast_ne_zero.2 (card_ne_zero_of_mem (mem_filter.2 ⟨mem_univ S, rfl⟩))
  refine ⟨?_, le_natDegree_of_ne_zero h⟩
  by_contra hn
  rw [← fmaj_reverse, coeff_X_pow_mul', if_neg hn] at h
  exact h rfl

/-- The tableaux of shape `λ` with a given `maj`. -/
noncomputable def cnt (μ : YoungDiagram) (d : ℕ) : ℕ := (univ.filter fun S : SYTe μ => d = S.maj).card

theorem coeff_fmaj_eq_cnt (μ : YoungDiagram) (d : ℕ) : (fmaj μ).coeff d = cnt μ d := coeff_fmaj μ d

theorem cnt_top (μ : YoungDiagram) : cnt μ (fmaj μ).natDegree = 1 := by
  have h := (monic_fmaj μ).coeff_natDegree
  rw [coeff_fmaj_eq_cnt] at h
  exact_mod_cast h

/-- **Symmetry on one shape.** -/
theorem cnt_symm (μ : YoungDiagram) (d e : ℕ) (h : d + e = nPart μ + (fmaj μ).natDegree) :
    cnt μ d = cnt μ e := by
  have key : ∀ d e : ℕ, d + e = nPart μ + (fmaj μ).natDegree → nPart μ ≤ d →
      d ≤ (fmaj μ).natDegree → cnt μ d = cnt μ e := by
    intro d e h h1 h2
    have hc : (fmaj μ).coeff d = (fmaj μ).coeff e := by
      conv_lhs => rw [← fmaj_reverse μ]
      rw [coeff_X_pow_mul', if_pos h1, coeff_reverse, revAt_le (by omega)]
      congr 1; omega
    rw [coeff_fmaj_eq_cnt, coeff_fmaj_eq_cnt] at hc
    exact_mod_cast hc
  have zero : ∀ d, ¬ (nPart μ ≤ d ∧ d ≤ (fmaj μ).natDegree) → cnt μ d = 0 := by
    intro d hd
    refine card_eq_zero.2 (filter_eq_empty_iff.2 fun S _ hS => hd ?_)
    rw [hS]; exact maj_bounds μ S
  by_cases hd : nPart μ ≤ d ∧ d ≤ (fmaj μ).natDegree
  · exact key d e h hd.1 hd.2
  · rw [zero d hd, zero e (by omega)]

/-! ## All involutions -/

/-- The involutions of `Fin n`. -/
abbrev Inv (n : ℕ) : Type := {σ : Equiv.Perm (Fin n) // σ * σ = 1}

/-- The statistic `st(w) = 2 maj(w) + content(λ(w))`. -/
noncomputable def st {n : ℕ} (σ : Inv n) : ℤ :=
  2 * (Schensted.majPerm σ.1 : ℤ) + content (Schensted.rskPair σ.1).1

theorem two_sum_range (n : ℕ) : 2 * ((∑ m ∈ range n, m : ℕ) : ℤ) = n * n - n := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ]; push_cast at ih ⊢; linarith

/-- The total hook length is `n(λ) + n(λ') + n`. -/
theorem sum_hookLength_eq (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, hookLength μ c = nPart μ + colSum μ + μ.cells.card := by
  rw [sum_hookLength, card_eq_sum_ones]
  simp only [level, sum_add_distrib, nPart, colSum]

/-- The number of tableaux of shape `λ` with `2 maj + content = d`. -/
noncomputable def cntSt (μ : YoungDiagram) (d : ℤ) : ℕ :=
  ∑ S : SYTe μ, if 2 * (S.maj : ℤ) + content μ = d then 1 else 0

theorem cntSt_eq_cnt (μ : YoungDiagram) (d : ℤ) (m : ℕ) (h : 2 * (m : ℤ) + content μ = d) :
    cntSt μ d = cnt μ m := by
  rw [cntSt, cnt, card_filter]
  refine sum_congr rfl fun S _ => ?_
  congr 1
  apply propext
  omega

/-- The bounds on one shape, in terms of the total hook length `H(λ)`. -/
theorem shape_bounds (μ : YoungDiagram) (S : SYTe μ) :
    ((∑ c ∈ μ.cells, hookLength μ c : ℕ) : ℤ) - μ.cells.card ≤ 2 * (S.maj : ℤ) + content μ ∧
      2 * (S.maj : ℤ) + content μ ≤
        (μ.cells.card : ℤ) * μ.cells.card - (∑ c ∈ μ.cells, hookLength μ c : ℕ) := by
  have h1 := maj_bounds μ S
  have h2 := natDegree_fmaj μ
  have h3 := two_sum_range μ.cells.card
  rw [content_eq, sum_hookLength_eq]
  push_cast
  constructor <;> omega

theorem cntSt_top (μ : YoungDiagram) : cntSt μ
    ((μ.cells.card : ℤ) * μ.cells.card - (∑ c ∈ μ.cells, hookLength μ c : ℕ)) = 1 := by
  rw [cntSt_eq_cnt μ _ (fmaj μ).natDegree, cnt_top]
  have h2 := natDegree_fmaj μ
  have h3 := two_sum_range μ.cells.card
  rw [content_eq, sum_hookLength_eq]
  push_cast
  omega

theorem cntSt_symm (μ : YoungDiagram) (d : ℤ) :
    cntSt μ d = cntSt μ ((μ.cells.card : ℤ) * μ.cells.card - μ.cells.card - d) := by
  have h2 := natDegree_fmaj μ
  have h3 := two_sum_range μ.cells.card
  have hc := content_eq μ
  have key : ∀ d e : ℤ, d + e = (μ.cells.card : ℤ) * μ.cells.card - μ.cells.card →
      ∀ S : SYTe μ, 2 * (S.maj : ℤ) + content μ = d → cntSt μ d = cntSt μ e := by
    intro d e hde S hS
    have hb := maj_bounds μ S
    rw [cntSt_eq_cnt μ d S.maj hS,
      cntSt_eq_cnt μ e (nPart μ + (fmaj μ).natDegree - S.maj) (by omega)]
    exact cnt_symm μ _ _ (by omega)
  have zero : ∀ d : ℤ, (∀ S : SYTe μ, 2 * (S.maj : ℤ) + content μ ≠ d) → cntSt μ d = 0 :=
    fun d hd => sum_eq_zero fun S _ => if_neg (hd S)
  set e : ℤ := (μ.cells.card : ℤ) * μ.cells.card - μ.cells.card - d with he
  by_cases h : ∃ S : SYTe μ, 2 * (S.maj : ℤ) + content μ = d
  · obtain ⟨S, hS⟩ := h
    exact key d e (by omega) S hS
  · by_cases h' : ∃ S : SYTe μ, 2 * (S.maj : ℤ) + content μ = e
    · obtain ⟨S, hS⟩ := h'
      exact (key e d (by omega) S hS).symm
    · rw [zero d fun S hS => h ⟨S, hS⟩, zero e fun S hS => h' ⟨S, hS⟩]

/-- The number of involutions with `st = d` is a sum over the shapes. -/
theorem card_st_eq (n : ℕ) (d : ℤ) :
    (univ.filter fun σ : Inv n => st σ = d).card =
      ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, cntSt μ.1 d := by
  rw [card_filter]
  exact Schensted.sum_involutions_eq_sum_SYTe n
    fun μ m => if 2 * (m : ℤ) + content μ = d then 1 else 0

/-- **Symmetry.** As many involutions have `st = d` as have `st = n(n − 1) − d`. -/
theorem card_st_symm (n : ℕ) (d : ℤ) :
    (univ.filter fun σ : Inv n => st σ = d).card =
      (univ.filter fun σ : Inv n => st σ = (n : ℤ) * n - n - d).card := by
  rw [card_st_eq, card_st_eq]
  refine sum_congr rfl fun μ _ => ?_
  have h := cntSt_symm μ.1 d
  rwa [μ.2] at h

/-- **The largest value** of `st` is attained by exactly `(k + 1).choose r` involutions. -/
theorem card_st_top (n k r : ℕ) (hn : n = tri k + r) (hr : r ≤ k + 1) :
    (univ.filter fun σ : Inv n => st σ = (n : ℤ) * n - hMinClosed n).card = (k + 1).choose r := by
  rw [card_st_eq, ← card_minimisers n k r hn hr, card_filter]
  refine sum_congr rfl fun μ _ => ?_
  obtain ⟨μ, hμ⟩ := μ
  have ht := cntSt_top μ
  rw [hμ] at ht
  by_cases h : ∑ c ∈ μ.cells, hookLength μ c = hMinClosed n
  · rw [if_pos h, ← h]; exact ht
  · rw [if_neg h]
    refine sum_eq_zero fun S _ => if_neg fun hS => h ?_
    have h1 := (shape_bounds μ S).2
    have h2 := (hMin_eq_closed n).1 μ hμ
    rw [hμ] at h1
    simp only at hS
    omega

/-- **The least value** of `st` is attained by exactly `(k + 1).choose r` involutions. -/
theorem card_st_bot (n k r : ℕ) (hn : n = tri k + r) (hr : r ≤ k + 1) :
    (univ.filter fun σ : Inv n => st σ = (hMinClosed n : ℤ) - n).card = (k + 1).choose r := by
  rw [card_st_symm, ← card_st_top n k r hn hr]
  congr 1
  ext σ
  simp only [mem_filter, mem_univ, true_and]
  omega

/-- **The range of `st`:** `H_min(n) − n ≤ st(w) ≤ n² − H_min(n)` for every involution. -/
theorem st_bounds {n : ℕ} (σ : Inv n) :
    (hMinClosed n : ℤ) - n ≤ st σ ∧ st σ ≤ (n : ℤ) * n - hMinClosed n := by
  have hp : 0 < (univ.filter fun τ : Inv n => st τ = st σ).card :=
    card_pos.2 ⟨σ, mem_filter.2 ⟨mem_univ σ, rfl⟩⟩
  rw [card_st_eq] at hp
  obtain ⟨⟨μ, hμ⟩, _, hc⟩ := exists_ne_zero_of_sum_ne_zero hp.ne'
  obtain ⟨S, _, hS⟩ := exists_ne_zero_of_sum_ne_zero hc
  have hS' : 2 * (S.maj : ℤ) + content μ = st σ := by
    by_contra h
    exact hS (if_neg h)
  have h1 := shape_bounds μ S
  have h2 := (hMin_eq_closed n).1 μ hμ
  rw [hμ, hS'] at h1
  omega

theorem le_hMinClosed (n : ℕ) : n ≤ hMinClosed n := by
  obtain ⟨μ, hμ, h⟩ := (hMin_eq_closed n).2
  rw [← h, sum_hookLength_eq, hμ]
  omega

theorem st_nonneg {n : ℕ} (σ : Inv n) : 0 ≤ st σ := by
  have h1 := (st_bounds σ).1
  have h2 := le_hMinClosed n
  omega

/-! ## The polynomial -/

/-- **The involution statistic polynomial** `∑_w X^{st(w)}`, with coefficients in `ℕ`. -/
noncomputable def statPoly (n : ℕ) : ℕ[X] := ∑ σ : Inv n, X ^ (st σ).toNat

/-- `S(n) · q^{n(n−1)/2}` is the value of `statPoly n` at `q`, for every unit `q` of every
commutative ring. -/
theorem Sbal_mul_pow_eq_eval {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) :
    Sbal q n * (q : R) ^ (∑ m ∈ range n, m) = (statPoly n).eval₂ (Nat.castRingHom R) (q : R) := by
  rw [Sbal_mul_pow, statPoly, eval₂_finset_sum]
  refine sum_congr rfl fun σ _ => ?_
  rw [eval₂_X_pow, ← Units.val_pow_eq_pow_val, ← zpow_natCast, Int.toNat_of_nonneg (st_nonneg σ)]
  rfl

theorem coeff_statPoly (n d : ℕ) :
    (statPoly n).coeff d = (univ.filter fun σ : Inv n => st σ = d).card := by
  rw [statPoly, finset_sum_coeff, card_filter]
  refine sum_congr rfl fun σ _ => ?_
  have h := st_nonneg σ
  rw [coeff_X_pow]
  congr 1
  apply propext
  omega

theorem hMinClosed_le_sq (n : ℕ) : hMinClosed n ≤ n * n := by
  have h := st_bounds (⟨1, one_mul 1⟩ : Inv n)
  have h2 := le_hMinClosed n
  zify
  omega

/-- **The degree of the involution statistic, for every `n`.** Write `n = T_k + r`, `r ≤ k + 1`.
The polynomial `∑_w X^{2 maj(w) + content(λ(w))}` has degree `n² − H_min(n)` and order
`H_min(n) − n` at `0`; its first and last coefficients are both `(k + 1).choose r`; and it is
palindromic: the coefficients at `d` and `e` agree when `d + e = n(n − 1)`. -/
theorem involution_statistic_degree (n k r : ℕ) (hn : n = tri k + r) (hr : r ≤ k + 1) :
    (statPoly n).natDegree = n * n - hMinClosed n ∧
    (statPoly n).natTrailingDegree = hMinClosed n - n ∧
    (statPoly n).leadingCoeff = (k + 1).choose r ∧
    (statPoly n).trailingCoeff = (k + 1).choose r ∧
    ∀ d e : ℕ, d + e + n = n * n → (statPoly n).coeff d = (statPoly n).coeff e := by
  have hs := hMinClosed_le_sq n
  have hl := le_hMinClosed n
  have hpos : (k + 1).choose r ≠ 0 := (Nat.choose_pos hr).ne'
  have ctop : (statPoly n).coeff (n * n - hMinClosed n) = (k + 1).choose r := by
    rw [coeff_statPoly, ← card_st_top n k r hn hr, Nat.cast_sub hs, Nat.cast_mul]
  have cbot : (statPoly n).coeff (hMinClosed n - n) = (k + 1).choose r := by
    rw [coeff_statPoly, ← card_st_bot n k r hn hr, Nat.cast_sub hl]
  have hz : ∀ d : ℕ, (statPoly n).coeff d ≠ 0 → hMinClosed n - n ≤ d ∧ d ≤ n * n - hMinClosed n := by
    intro d hd
    rw [coeff_statPoly] at hd
    obtain ⟨σ, hσ⟩ := card_ne_zero.1 hd
    have h1 := (mem_filter.1 hσ).2
    have h2 := st_bounds σ
    rw [h1] at h2
    zify [hs, hl]
    omega
  have d1 : (statPoly n).natDegree = n * n - hMinClosed n := by
    refine le_antisymm (natDegree_le_iff_coeff_eq_zero.2 fun d hd => ?_)
      (le_natDegree_of_ne_zero (ctop ▸ hpos))
    by_contra h
    exact absurd (hz d h).2 (by omega)
  have d2 : (statPoly n).natTrailingDegree = hMinClosed n - n := by
    refine le_antisymm (natTrailingDegree_le_of_ne_zero (cbot ▸ hpos)) ?_
    refine le_natTrailingDegree (fun h => hpos (by rw [← ctop, h, coeff_zero])) fun d hd => ?_
    by_contra h
    exact absurd (hz d h).1 (by omega)
  refine ⟨d1, d2, by rw [leadingCoeff, d1, ctop], by rw [trailingCoeff, d2, cbot], ?_⟩
  intro d e hde
  rw [coeff_statPoly, coeff_statPoly, card_st_symm]
  zify at hde
  rw [show (n : ℤ) * n - n - d = e by omega]

/-- The degree over any semiring in which the leading coefficient is not zero. -/
theorem natDegree_map_statPoly {R : Type*} [Semiring R] (n k r : ℕ) (hn : n = tri k + r)
    (hr : r ≤ k + 1) (h : ((k + 1).choose r : R) ≠ 0) :
    ((statPoly n).map (Nat.castRingHom R)).natDegree = n * n - hMinClosed n := by
  obtain ⟨h1, _, h3, _⟩ := involution_statistic_degree n k r hn hr
  rw [natDegree_map_of_leadingCoeff_ne_zero _ (by rw [h3]; simpa using h), h1]

end QOU.MassTheory.InvolutionStatisticDegree
