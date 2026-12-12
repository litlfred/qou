import QOU.Core.AntitoneWeightedTail
import QOU.Transcendental.Zeta.HasseDifferenceNonneg
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
/-!
# The Hasse series for real `s > 0`: a geometric located cut

Archimedean step: T2 QOU.Transcendental.Zeta.HasseGeometricCut.eta_geometric_cut

For real `s > 0`, `s ≠ 1`, after `N` terms of the Hasse series

`S_N(s) ≤ (1 − 2^{1−s}) ζ(s) ≤ S_N(s) + 2^{−N} D_N(s, 1)`,

with `S_N(s) = Σ_{n<N} 2^{−n−1} D_n(s, 1)` and `D_n(s, 1) = Σ_{i≤n} (−1)^i C(n,i) (i+1)^{−s}`.
The remainder is geometric in `N` and is the next difference, computed with the partial sum.
For an integer `s ≥ 1` both `S_N(s)` and `D_N(s, 1)` are rationals, so the value is a rational
interval. The rate `C/(N+1)` of `QOU.Transcendental.Zeta.HasseRate` holds for every complex `s`;
this is the real, positive case, where the remainder is exact and geometric.

The algebra is `QOU.Core.AntitoneWeightedTail.weighted_tail_le`; positivity and monotonicity of
the differences are `QOU.Transcendental.Zeta.HasseDifferenceNonneg.D_nonneg_antitone`; the sum is
Hasse's (`QOU.Transcendental.Zeta.HasseConvergence.hasseZetaIdentity`).
[Hasse 1930; Sondow 1994, §3.]

No `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.HasseGeometricCut

open QOU.Core.NewtonDifference QOU.Transcendental.Zeta.HasseConvergence
open QOU.Transcendental.Zeta.HasseDifferenceNonneg Finset

/-- The real Hasse terms `a_n = 2^{−n−1} D_n(s, 1)`. -/
noncomputable def a (s : ℝ) (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ (n + 1) * hasseDiff s n 1

/-- **The eta value on a geometric cut.** For real `s > 0`, `s ≠ 1`, the Hasse series sums to
the real number `Σ_n a_n = (1 − 2^{1−s}) ζ(s)`, and for every `N`
`S_N ≤ Σ_n a_n ≤ S_N + 2^{−N} D_N(s, 1)`. -/
theorem eta_geometric_cut {s : ℝ} (hs : 0 < s) (hs1 : s ≠ 1) :
    (1 - 2 ^ (1 - (s : ℂ))) * riemannZeta s = ((∑' n, a s n : ℝ) : ℂ) ∧
      ∀ N : ℕ, ∑ n ∈ range N, a s n ≤ ∑' n, a s n ∧
        ∑' n, a s n ≤ ∑ n ∈ range N, a s n + (1 / 2 : ℝ) ^ N * hasseDiff s N 1 := by
  obtain ⟨hpos, hstep⟩ := D_nonneg_antitone hs
  have hd0 : ∀ n, 0 ≤ hasseDiff s n 1 := fun n => hpos n 1 one_pos
  have hd : ∀ n, hasseDiff s (n + 1) 1 ≤ hasseDiff s n 1 := fun n => hstep n 1 one_pos
  have hD1 : ∀ n, hasseDiff s n 1 ≤ 1 := fun n => by
    induction n with
    | zero => simp [hasseDiff, fwdDiff_zero, Real.rpow_eq_pow]
    | succ n ih => exact (hd n).trans ih
  have ha0 : ∀ n, 0 ≤ a s n := fun n => mul_nonneg (by positivity) (hd0 n)
  have hsum : Summable (a s) := by
    refine Summable.of_nonneg_of_le ha0 (fun n => ?_) summable_geometric_two
    have h2 : (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2) ^ n :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ n)
    have h3 : (0 : ℝ) ≤ (1 / 2) ^ (n + 1) := by positivity
    unfold a
    nlinarith [hd0 n, hD1 n]
  refine ⟨?_, fun N => ?_⟩
  · -- the complex Hasse series is the real one
    have hdelta : ∀ n, delta n (s : ℂ) = Complex.ofReal (hasseDiff s n 1) := fun n => by
      unfold hasseDiff fwdDiff; rw [delta_def]
      simp only [Real.rpow_eq_pow]
      rw [fwdDiff, Complex.ofReal_sum]
      refine sum_congr rfl fun l _ => ?_
      have hl : (0 : ℝ) ≤ 1 + l := by positivity
      rw [Complex.ofReal_mul, Complex.ofReal_mul, Complex.ofReal_cpow hl]
      push_cast
      ring_nf
    have hreal := Complex.hasSum_ofReal.2 hsum.hasSum
    have hf : (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n (s : ℂ))
        = fun n => ((a s n : ℝ) : ℂ) := funext fun n => by
      rw [hdelta, a]; push_cast; ring
    have hc := hasseZetaIdentity s (by exact_mod_cast hs1)
    rw [hf] at hc
    exact hc.unique hreal
  · -- the tail after `N` terms
    rw [← hsum.sum_add_tsum_nat_add N]
    have htail : HasSum (fun j => a s (j + N)) (∑' j, a s (j + N)) :=
      ((summable_nat_add_iff N).2 hsum).hasSum
    refine ⟨le_add_of_nonneg_right (tsum_nonneg fun j => ha0 _), add_le_add_left ?_ _⟩
    have hgeo : ∀ m, ∑ j ∈ range m, (1 / 2 : ℝ) ^ (N + j + 1)
        = (1 / 2) ^ N * (1 - (1 / 2) ^ m) := fun m => by
      induction m with
      | zero => simp
      | succ m ih => rw [sum_range_succ, ih]; ring
    -- every finite window of the tail is at most `2^{−N} D_N`
    have hwin : ∀ m, ∑ j ∈ range m, a s (j + N) ≤ (1 / 2 : ℝ) ^ N * hasseDiff s N 1 := fun m => by
      have hw := (QOU.Core.AntitoneWeightedTail.weighted_tail_le hd0 hd
        (w := fun n => (1 / 2 : ℝ) ^ (n + 1)) (fun n => by positivity) N (N + m)).2
      have hre : ∑ j ∈ range m, a s (j + N) = ∑ n ∈ Ico N (N + m), (1 / 2 : ℝ) ^ (n + 1) * hasseDiff s n 1 := by
        rw [sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
        exact sum_congr rfl fun j _ => by rw [a, add_comm j N]
      have hgeom : ∑ n ∈ Ico N (N + m), (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2) ^ N := by
        rw [sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
        rw [hgeo m]
        have : (0 : ℝ) ≤ (1 / 2) ^ N * (1 / 2) ^ m := by positivity
        nlinarith
      rw [hre]
      exact hw.trans (mul_le_mul_of_nonneg_right hgeom (hd0 N))
    exact tsum_le_of_sum_range_le htail.summable hwin

end QOU.Transcendental.Zeta.HasseGeometricCut
