import BraidKnotOctonion.TableauBlockDominance
import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.AxialDistanceBound

/-!
# Vectors fixed by a parabolic vanish on the seminormal module unless `μ ⊵ λ`

Bean `qou-img9`, plan §7 step 2 brick 2c (issue #14857): the representation-theoretic half of
the vanishing of `x_λ` on the seminormal module `S(μ)`.

Let `σ_k` act on `K^{SYT(μ)}` by Hoefsmit's seminormal matrix `genMat q k` and let `v` be fixed
up to `q` by every `σ_k` with `k, k + 1` in one block of a composition: `σ_k v = q v`. Write
`a(d)` for the diagonal entry at axial distance `d`; it equals `q` only at `d = 1` (same row).
Assume `a(d) − q` cancels for `d ≠ 1` (true for every `q` that is not a root of unity over a
field).

* `row_sum`: the row of `σ_k v` at `T` is `a(d_T) v_T`, plus the partner term
  `σ_k[T, s_k T] v_{s_k T}` when the swap is admissible. No other tableau contributes.
* `eq_zero_of_sameCol`: if `k, k + 1` share a column of `T` (`d_T = −1`), then `v_T = 0`.
* `swap_ne_zero`: if the swap is admissible and `v_T ≠ 0`, then `v_{s_k T} ≠ 0`, since otherwise
  `(a(d_T) − q) v_T = 0` with `|d_T| ≥ 2`.

So the support of `v` is closed under the in-block swaps and has no in-block pair in one column.
By `TableauBlockDominance.exists_blocksMoveRight` it then holds a tableau whose blocks move right,
which puts the first `j` blocks in the first `j` rows. Hence (`eq_zero_of_not_dominates`): if
for some `j` the first `j` blocks hold more entries than the first `j` rows of `μ` hold cells,
that is if `μ` does not dominate `λ`, then `v = 0`.

Ring-first: any commutative ring, with the cancellation hypothesis in place of a field.

-- Ref: [james1978] James (1978), §13–14 (Kostka numbers and Young's rule); [ram1997] Ram,
-- Proc. LMS 75 (1997), §4 (the seminormal form); [mathas1999] Mathas (1999), §3.1
-/

namespace QOU.BraidKnot.SeminormalBlockFixed

open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.Seminormal
open QOU.BraidKnot.TableauBlockDominance

variable {μ : YoungDiagram} {K : Type*} [CommRing K] (q : K)

/-- **The row of `σ_k v` at `T`**: the diagonal term, plus the swap partner when admissible. -/
theorem row_sum (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (v : StandardYoungTableau μ → K) (T' : StandardYoungTableau μ) :
    ∑ T, genMat q k hk hkn T' T * v T
      = seminormalParam q (axialDist T' k) * v T'
        + if h : SwapAdmissible T' k then
            genMat q k hk hkn T' (swapTableau T' k hk hkn h)
              * v (swapTableau T' k hk hkn h) else 0 := by
  by_cases h : SwapAdmissible T' k
  · rw [dif_pos h]
    set S := swapTableau T' k hk hkn h with hS
    have hne : T' ≠ S := (swapTableau_ne T' hk hkn h).symm
    rw [Fintype.sum_eq_add T' S hne (fun T hT => ?_), genMat_diag]
    obtain ⟨h1, h2⟩ := hT
    by_cases hadm : SwapAdmissible T k
    · have hsw : T' ≠ swapTableau T k hk hkn hadm := by
        intro he
        apply h2
        rw [hS]
        have := swapTableau_involutive T hk hkn hadm
        simp only [← he] at this
        exact this.symm
      rw [genMat_apply_of_ne q k hk hkn (Ne.symm h1) hadm hsw, zero_mul]
    · rw [genMat_of_not_admissible q k hk hkn (Ne.symm h1) hadm, zero_mul]
  · rw [dif_neg h, add_zero, Finset.sum_eq_single T']
    · rw [genMat_diag]
    · intro T _ hT
      by_cases hadm : SwapAdmissible T k
      · have hsw : T' ≠ swapTableau T k hk hkn hadm := by
          intro he
          apply h
          rw [he]
          exact swapAdmissible_swapTableau T hk hkn hadm
        rw [genMat_apply_of_ne q k hk hkn (Ne.symm hT) hadm hsw, zero_mul]
      · rw [genMat_of_not_admissible q k hk hkn (Ne.symm hT) hadm, zero_mul]
    · intro hT; exact absurd (Finset.mem_univ _) hT

/-- The fixed-vector equation, read at one tableau. -/
theorem row_eq (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {v : StandardYoungTableau μ → K} (hfix : (genMat q k hk hkn).mulVec v = q • v)
    (T' : StandardYoungTableau μ) :
    ∑ T, genMat q k hk hkn T' T * v T = q * v T' := by
  have := congrFun hfix T'
  exact this

/-- **In-block pairs in one column carry no weight.** -/
theorem eq_zero_of_sameCol (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {v : StandardYoungTableau μ → K} (hfix : (genMat q k hk hkn).mulVec v = q • v)
    (hnzd : ∀ d : ℤ, d ≠ 1 → ∀ x : K, (seminormalParam q d - q) * x = 0 → x = 0)
    (T : StandardYoungTableau μ) (hcol : (cellOf T k).2 = (cellOf T (k + 1)).2) :
    v T = 0 := by
  have hin0 : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have hin1 : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  obtain ⟨hm0, he0⟩ := cellOf_spec T hin0
  obtain ⟨hm1, he1⟩ := cellOf_spec T hin1
  rw [YoungDiagram.mem_cells] at hm0 hm1
  have hm1' : ((cellOf T (k + 1)).1, (cellOf T k).2) ∈ μ := by rw [hcol]; exact hm1
  have he1' : T.entry (cellOf T (k + 1)).1 (cellOf T k).2 = k + 1 := by rw [hcol]; exact he1
  have hd : axialDist T k = -1 := axialDist_of_sameCol T hm0 hm1' he0 he1'
  have hadm : ¬ SwapAdmissible T k := fun h => h.2 hcol
  have h := row_eq q k hk hkn hfix T
  rw [row_sum, dif_neg hadm, add_zero, hd] at h
  exact hnzd (-1) (by decide) _ (by rw [sub_mul, h, sub_self])

/-- **The support is closed under admissible in-block swaps.** -/
theorem swap_ne_zero (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {v : StandardYoungTableau μ → K} (hfix : (genMat q k hk hkn).mulVec v = q • v)
    (hnzd : ∀ d : ℤ, d ≠ 1 → ∀ x : K, (seminormalParam q d - q) * x = 0 → x = 0)
    (T : StandardYoungTableau μ) (hadm : SwapAdmissible T k) (hv : v T ≠ 0) :
    v (swapTableau T k hk hkn hadm) ≠ 0 := by
  intro h0
  have h := row_eq q k hk hkn hfix T
  rw [row_sum, dif_pos hadm, h0, mul_zero, add_zero] at h
  have hd : axialDist T k ≠ 1 := by
    have := two_le_natAbs_axialDist T ⟨hk, by omega⟩ ⟨by omega, hkn⟩ hadm
    intro h1; rw [h1] at this; simp at this
  exact hv (hnzd _ hd _ (by rw [sub_mul, h, sub_self]))

/-- **Kostka vanishing in the seminormal module.** A vector fixed up to `q` by every in-block
`σ_k` is zero when, for some `j`, the first `j` blocks hold more entries than the first `j` rows
of `μ` hold cells. -/
theorem eq_zero_of_not_dominates [DecidableEq K] (blk : ℕ → ℕ) (hmono : Monotone blk)
    {v : StandardYoungTableau μ → K}
    (hfix : ∀ k (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card), blk k = blk (k + 1) →
      (genMat q k hk hkn).mulVec v = q • v)
    (hnzd : ∀ d : ℤ, d ≠ 1 → ∀ x : K, (seminormalParam q d - q) * x = 0 → x = 0)
    {j : ℕ} (hj : (μ.cells.filter fun c => c.1 < j).card
      < ((Finset.Icc 1 μ.cells.card).filter fun e => blk e < j).card) :
    v = 0 := by
  funext T0
  by_contra hT0
  let S : Finset (StandardYoungTableau μ) := Finset.univ.filter fun T => v T ≠ 0
  have hS : S.Nonempty := ⟨T0, by
    simp only [S, Finset.mem_filter, Finset.mem_univ, true_and]
    exact hT0⟩
  obtain ⟨T, hT, hmove⟩ := exists_blocksMoveRight blk S hS
    (fun T hT k hk hkn hb hadm => by
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hT ⊢
      exact swap_ne_zero q k hk hkn (hfix k hk hkn hb) hnzd T hadm hT)
    (fun T hT k hk hkn hb hcol => by
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hT
      exact hT (eq_zero_of_sameCol q k hk hkn (hfix k hk hkn hb) hnzd T hcol))
  have := card_blk_lt_le T hmono hmove j
  omega

/-! ### On the Hecke algebra: left-fixed elements act by zero -/

/-- **An element of `H_{n+1}(q)` fixed on the left by the in-block generators acts by zero on
the seminormal module `S(μ)` unless `μ ⊵ λ`.** Each column of its matrix is a vector fixed by
the in-block `σ_k`, so `eq_zero_of_not_dominates` applies column by column. With `y = x_λ`, the
`q`-symmetriser of the Young subgroup, this is the Kostka vanishing `x_λ · S(μ) = 0`. -/
theorem seminormalRepOf_eq_zero_of_fixed [DecidableEq K] (qi : K) (hqi : q * qi = 1)
    (hgu : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    (blk : ℕ → ℕ) (hmono : Monotone blk) (y : Hecke K q qi n)
    (hy : ∀ i : Fin n, blk ((i : ℕ) + 1) = blk ((i : ℕ) + 1 + 1) →
      Hecke.σ K q qi n i * y = q • y)
    (hnzd : ∀ d : ℤ, d ≠ 1 → ∀ x : K, (seminormalParam q d - q) * x = 0 → x = 0)
    {j : ℕ} (hj : (μ.cells.filter fun c => c.1 < j).card
      < ((Finset.Icc 1 μ.cells.card).filter fun e => blk e < j).card) :
    seminormalRepOf q qi hqi hgu n hN y = 0 := by
  ext T' T
  set ρ := seminormalRepOf q qi hqi hgu n hN with hρ
  let v : StandardYoungTableau μ → K := fun S => ρ y S T
  have hv : v = 0 := by
    refine eq_zero_of_not_dominates q blk hmono (fun k hk hkn hb => ?_) hnzd hj
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
    have hi : k' < n := by omega
    have hg : genMat q (k' + 1) hk hkn = ρ (Hecke.σ K q qi n ⟨k', hi⟩) := by
      rw [hρ, seminormalRepOf_σ]; rfl
    have h := congrArg ρ (hy ⟨k', hi⟩ hb)
    rw [map_mul, map_smul] at h
    funext S
    have hS := congrFun (congrFun h S) T
    rw [hg]
    exact hS
  exact congrFun hv T'

/-! ### The transposed form: vectors with in-block eigenvalue `c`, vanishing off `d = −1`

For the image of the Murphy symmetriser in the `σ`-presentation the in-block generators act by
`c = −q⁻¹`, the same-column eigenvalue. The argument is the one above with rows and columns
exchanged: same-row pairs carry no weight, the support is swap-closed, and a tableau whose
blocks move down puts the first `j` blocks in the first `j` columns. -/

theorem row_eq_c (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) (c : K)
    {v : StandardYoungTableau μ → K} (hfix : (genMat q k hk hkn).mulVec v = c • v)
    (T' : StandardYoungTableau μ) :
    ∑ T, genMat q k hk hkn T' T * v T = c * v T' :=
  congrFun hfix T'

/-- **In-block pairs in one row carry no weight** (eigenvalue `c`, `a(1) − c` cancelling). -/
theorem eq_zero_of_sameRow (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) (c : K)
    {v : StandardYoungTableau μ → K} (hfix : (genMat q k hk hkn).mulVec v = c • v)
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : K, (seminormalParam q d - c) * x = 0 → x = 0)
    (T : StandardYoungTableau μ) (hrow : (cellOf T k).1 = (cellOf T (k + 1)).1) :
    v T = 0 := by
  have hin0 : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have hin1 : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  obtain ⟨hm0, he0⟩ := cellOf_spec T hin0
  obtain ⟨hm1, he1⟩ := cellOf_spec T hin1
  rw [YoungDiagram.mem_cells] at hm0 hm1
  have hm1' : ((cellOf T k).1, (cellOf T (k + 1)).2) ∈ μ := by rw [hrow]; exact hm1
  have he1' : T.entry (cellOf T k).1 (cellOf T (k + 1)).2 = k + 1 := by rw [hrow]; exact he1
  have hd : axialDist T k = 1 := axialDist_of_sameRow T hm0 hm1' he0 he1'
  have hadm : ¬ SwapAdmissible T k := fun h => h.1 hrow
  have h := row_eq_c q k hk hkn c hfix T
  rw [row_sum, dif_neg hadm, add_zero, hd] at h
  exact hnzd 1 (by decide) _ (by rw [sub_mul, h, sub_self])

theorem swap_ne_zero_c (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) (c : K)
    {v : StandardYoungTableau μ → K} (hfix : (genMat q k hk hkn).mulVec v = c • v)
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : K, (seminormalParam q d - c) * x = 0 → x = 0)
    (T : StandardYoungTableau μ) (hadm : SwapAdmissible T k) (hv : v T ≠ 0) :
    v (swapTableau T k hk hkn hadm) ≠ 0 := by
  intro h0
  have h := row_eq_c q k hk hkn c hfix T
  rw [row_sum, dif_pos hadm, h0, mul_zero, add_zero] at h
  have hd : axialDist T k ≠ -1 := by
    have := two_le_natAbs_axialDist T ⟨hk, by omega⟩ ⟨by omega, hkn⟩ hadm
    intro h1; rw [h1] at this; simp at this
  exact hv (hnzd _ hd _ (by rw [sub_mul, h, sub_self]))

/-- **Kostka vanishing, transposed.** A vector with in-block eigenvalue `c` is zero when, for
some `j`, the first `j` blocks hold more entries than the first `j` columns of `μ` hold cells. -/
theorem eq_zero_of_not_dominates_col [DecidableEq K] (c : K) (blk : ℕ → ℕ)
    (hmono : Monotone blk) {v : StandardYoungTableau μ → K}
    (hfix : ∀ k (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card), blk k = blk (k + 1) →
      (genMat q k hk hkn).mulVec v = c • v)
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : K, (seminormalParam q d - c) * x = 0 → x = 0)
    {j : ℕ} (hj : (μ.cells.filter fun x => x.2 < j).card
      < ((Finset.Icc 1 μ.cells.card).filter fun e => blk e < j).card) :
    v = 0 := by
  funext T0
  by_contra hT0
  let S : Finset (StandardYoungTableau μ) := Finset.univ.filter fun T => v T ≠ 0
  have hS : S.Nonempty := ⟨T0, by
    simp only [S, Finset.mem_filter, Finset.mem_univ, true_and]
    exact hT0⟩
  obtain ⟨T, hT, hmove⟩ := exists_blocksMoveDown blk S hS
    (fun T hT k hk hkn hb hadm => by
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hT ⊢
      exact swap_ne_zero_c q k hk hkn c (hfix k hk hkn hb) hnzd T hadm hT)
    (fun T hT k hk hkn hb hrow => by
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hT
      exact hT (eq_zero_of_sameRow q k hk hkn c (hfix k hk hkn hb) hnzd T hrow))
  have := card_blk_lt_le_col T hmono hmove j
  omega

/-- **On the Hecke algebra, transposed**: an element with in-block left eigenvalue `c` acts by
zero on `S(μ)` when the first `j` blocks outnumber the first `j` columns of `μ`. -/
theorem seminormalRepOf_eq_zero_of_eigen_col [DecidableEq K] (qi : K) (hqi : q * qi = 1)
    (hgu : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) (c : K)
    (blk : ℕ → ℕ) (hmono : Monotone blk) (y : Hecke K q qi n)
    (hy : ∀ i : Fin n, blk ((i : ℕ) + 1) = blk ((i : ℕ) + 1 + 1) →
      Hecke.σ K q qi n i * y = c • y)
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : K, (seminormalParam q d - c) * x = 0 → x = 0)
    {j : ℕ} (hj : (μ.cells.filter fun x => x.2 < j).card
      < ((Finset.Icc 1 μ.cells.card).filter fun e => blk e < j).card) :
    seminormalRepOf q qi hqi hgu n hN y = 0 := by
  ext T' T
  set ρ := seminormalRepOf q qi hqi hgu n hN with hρ
  let v : StandardYoungTableau μ → K := fun S => ρ y S T
  have hv : v = 0 := by
    refine eq_zero_of_not_dominates_col q c blk hmono (fun k hk hkn hb => ?_) hnzd hj
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
    have hi : k' < n := by omega
    have hg : genMat q (k' + 1) hk hkn = ρ (Hecke.σ K q qi n ⟨k', hi⟩) := by
      rw [hρ, seminormalRepOf_σ]; rfl
    have h := congrArg ρ (hy ⟨k', hi⟩ hb)
    rw [map_mul, map_smul] at h
    funext S
    have hS := congrFun (congrFun h S) T
    rw [hg]
    exact hS
  exact congrFun hv T'

end QOU.BraidKnot.SeminormalBlockFixed
