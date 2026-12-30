import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.LeSumKashaevProdLeftOfSq

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `KashaevTailBound`, step 15 of 22: `sum_kashaevProd_le_split`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 sum_kashaevProd_le_split
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 9 — recombination

The window sums are indexed by DISTANCE from the saddle (which is what made the
Gaussian bounds apply with no reindexing); `⟨4₁⟩_N` is indexed by `k`.  Moving
between them is one order-reversing reindex, and then the three regions are an
exact three-way split of `Finset.range N`. -/

/-- **The three regions, recombined.**  An exact split of `Finset.range N` into
`[0, w)`, `[w, k*]` and `(k*, N)`, each bounded by the corresponding lemma.

Every piece here is sorry-free, but the first summand is `O(N)·max 1 g_w`, NOT
`O(√N)·g_{k*}` — collapsing it needs the numeric constant recorded in the bean
(`e^{−x} ≤ 1/x` against `D = k*−w ≈ N/6`, threshold `N ≥ 62`).  So this is a
bound on `⟨4₁⟩_N` in three named pieces, not the `C√N·g_{k*}` statement.

`hw2` is `2N + 3 ≤ 3w`, one step stricter than the secant window's `2N ≤ 3w`:
the middle region here is the CLOSED `[w, k*]`, so the distance-indexed sum runs
to `d = k*−w`, which lands at `w` — and the window has to hold there too. -/
theorem sum_kashaevProd_le_split {N w : ℕ} (hN : 6 ≤ N) (hw1 : 6 * w ≤ 5 * N)
    (hw2 : 2 * N + 3 ≤ 3 * w) (hwk : w ≤ 5 * N / 6) :
    ∑ k ∈ Finset.range N, kashaevProd N k
      ≤ (w : ℝ) * max 1 (kashaevProd N w)
        + kashaevProd N (5 * N / 6) * (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2)
        + kashaevProd N (5 * N / 6) * (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2) := by
  have hN0 : N ≠ 0 := by omega
  have hks : 5 * N / 6 < N := by
    rw [Nat.div_lt_iff_lt_mul (by norm_num)]; omega
  -- exact split `range N = [0,w) ⊎ [w,k*] ⊎ (k*,N)`
  have hsplit : ∑ k ∈ Finset.range N, kashaevProd N k
      = (∑ k ∈ Finset.range w, kashaevProd N k)
        + (∑ k ∈ Finset.Icc w (5 * N / 6), kashaevProd N k)
        + ∑ k ∈ Finset.Ico (5 * N / 6 + 1) N, kashaevProd N k := by
    have e2 : Finset.Icc w (5 * N / 6) = Finset.Ico w (5 * N / 6 + 1) :=
      (Finset.Ico_succ_right_eq_Icc w (5 * N / 6)).symm
    have s1 := Finset.sum_Ico_consecutive (fun k => kashaevProd N k)
      (Nat.zero_le w) (show w ≤ N by omega)
    have s2 := Finset.sum_Ico_consecutive (fun k => kashaevProd N k)
      (show w ≤ 5 * N / 6 + 1 by omega) (show 5 * N / 6 + 1 ≤ N by omega)
    rw [e2]
    simp only [Finset.range_eq_Ico]
    linarith [s1, s2]
  rw [hsplit]
  have hbelow : ∑ k ∈ Finset.range w, kashaevProd N k ≤ (w : ℝ) * max 1 (kashaevProd N w) :=
    QOU.Core.KashaevLevelProduct.sum_levelProd_below_le (n₁ := N / 6)
      (fun j => (kashaevFactor_signs hN0 j).1)
      (fun j _ hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).1 (by omega))
      (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.1 (by omega) (by omega))
  have hmid : ∑ k ∈ Finset.Icc w (5 * N / 6), kashaevProd N k
      ≤ kashaevProd N (5 * N / 6)
        * (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2) := by
    rw [QOU.Core.KashaevLevelProduct.sum_Icc_eq_sum_range_reflect (fun k => kashaevProd N k) hwk]
    exact sum_kashaevProd_left_window_le hN (5 * N / 6 - w + 1) (by omega) (by omega)
  have hright : ∑ k ∈ Finset.Ico (5 * N / 6 + 1) N, kashaevProd N k
      ≤ kashaevProd N (5 * N / 6)
        * (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2) := by
    refine le_trans ?_ (sum_kashaevProd_right_le hN)
    refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun k _ _ => kashaevProd_nonneg N k)
    intro k hk
    rw [Finset.mem_Ico] at hk ⊢
    omega
  linarith

end QOU.Knot.FigureEightVolume
