import QOU.Core.CutLimit
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.Normed.Ring.Lemmas

/-!
# A series under a halving majorant is a located cut, with a geometric rate

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
If `|f i| ≤ g i` and the majorant halves from some index on
(`g (i+1) ≤ g i / 2` for `i ≥ K₀`), then the tail after `n ≥ K₀` is at most
`2·g K₀·(1/2)^(n−K₀)`, so the partial sums converge to `∑' f` as a located cut
(`convergesTo_of_geometric`). This covers every super-geometric `q`-series majorant
`Q^{i(i−1)/2}·c^i` with `0 < Q < 1`.

Archimedean step: T2 convergesTo_tsum_of_halving_majorant

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.RatioMajorantLocatedCut

open QOU.Core.CutLimit

/-- **A series under an eventually halving majorant is a located cut**, with the rate
`2·g K₀·(1/2)^(n−K₀)` from `n ≥ K₀` on. -/
theorem convergesTo_tsum_of_halving_majorant {f g : ℕ → ℝ} {K₀ : ℕ}
    (hfg : ∀ i, |f i| ≤ g i) (hg : ∀ i, K₀ ≤ i → g (i + 1) ≤ g i / 2) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) := by
  have hg0 : ∀ i, 0 ≤ g i := fun i => (abs_nonneg _).trans (hfg i)
  -- geometric domination after `K₀`
  have hgeo : ∀ j, g (j + K₀) ≤ g K₀ * (1 / 2) ^ j := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have h := hg (j + K₀) (by omega)
      rw [show j + 1 + K₀ = j + K₀ + 1 by omega, pow_succ]
      calc g (j + K₀ + 1) ≤ g (j + K₀) / 2 := h
        _ ≤ g K₀ * (1 / 2) ^ j / 2 := by gcongr
        _ = g K₀ * ((1 / 2) ^ j * (1 / 2)) := by ring
  have hgeoS : Summable (fun j : ℕ => g K₀ * (1 / 2 : ℝ) ^ j) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have hgS : Summable g := by
    rw [← summable_nat_add_iff K₀]
    exact Summable.of_nonneg_of_le (fun j => hg0 _) hgeo hgeoS
  have hfS : Summable f :=
    Summable.of_norm_bounded hgS fun i => by rw [Real.norm_eq_abs]; exact hfg i
  refine convergesTo_of_geometric (K₀ := K₀) (C := 2 * g K₀) (r := 1 / 2) (by norm_num)
    (by norm_num) fun n hn => ?_
  obtain ⟨m, rfl⟩ : ∃ m, n = m + K₀ := ⟨n - K₀, by omega⟩
  rw [Nat.add_sub_cancel]
  have hsplit := hfS.sum_add_tsum_nat_add (m + K₀)
  -- tail bound
  have htail : ∀ i : ℕ, ‖f (i + (m + K₀))‖ ≤ g K₀ * (1 / 2) ^ m * (1 / 2) ^ i := by
    intro i
    rw [Real.norm_eq_abs]
    refine (hfg _).trans ?_
    have := hgeo (i + m)
    rw [show i + m + K₀ = i + (m + K₀) by omega] at this
    calc g (i + (m + K₀)) ≤ g K₀ * (1 / 2) ^ (i + m) := this
      _ = g K₀ * (1 / 2) ^ m * (1 / 2) ^ i := by rw [pow_add]; ring
  have hmaj : Summable (fun i : ℕ => g K₀ * (1 / 2 : ℝ) ^ m * (1 / 2) ^ i) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have hnorm : Summable (fun i : ℕ => ‖f (i + (m + K₀))‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) htail hmaj
  rw [← hsplit, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + (m + K₀))|
      = ‖∑' i : ℕ, f (i + (m + K₀))‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + (m + K₀))‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, g K₀ * (1 / 2) ^ m * (1 / 2 : ℝ) ^ i := hnorm.tsum_le_tsum htail hmaj
    _ = 2 * g K₀ * (1 / 2) ^ m := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring

end QOU.Transcendental.RatioMajorantLocatedCut
