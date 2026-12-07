import QOU.Transcendental.Zeta.SondowIdentity
import QOU.Transcendental.Zeta.HasseConvergence

/-!
# The Hasse series for real `s > 0`: a geometric located cut

Archimedean step: T2 QOU.Transcendental.Zeta.HasseGeometricCut.hasse_cut

For real `s > 0` the forward differences `D_n(s, x) = Δ_n (l ↦ (x + l)^{−s})` are
nonnegative and nonincreasing in `n` (the sequence `(x + l)^{−s}` is completely monotone).
So the Hasse series `Σ_n 2^{−n−1} D_n(s, 1)` has nonnegative terms bounded by
`2^{−n−1} D_N(s, 1)` from `n = N` on, and after `N` terms

`S_N(s) ≤ (1 − 2^{1−s}) ζ(s) ≤ S_N(s) + 2^{−N} D_N(s, 1)`  (`s ≠ 1`; at `s = 1` the sum is the
Hasse value itself).

The remainder is geometric in `N`, and it is given by the next difference, which is computed with
the partial sum. For an integer `s ≥ 1` both `S_N(s)` and `D_N(s, 1)` are rationals, so the value is
a rational interval. The rate `C/(N+1)` of `QOU.Transcendental.Zeta.HasseRate` holds for every
complex `s`; this file is the real, positive case, where the remainder is exact and geometric.

The proof: Sondow's identity (`QOU.Transcendental.Zeta.SondowIdentity`) writes `D_n(s, x)` as
`s(s+1)⋯(s+n−1)` times a box integral of a positive function, so `D_n(s, x) ≥ 0`; and
`D_{n+1}(s, x) = D_n(s, x) − D_n(s, x + 1)` (`QOU.Core.NewtonDifference.fwdDiff_succ`).
[Sondow 1994, §3; Hasse 1930; Widder, *The Laplace Transform*, Ch. IV.]

No `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.HasseGeometricCut

open QOU.Core.NewtonDifference QOU.Transcendental.Zeta.SondowIdentity
open QOU.Transcendental.Zeta.HasseConvergence Finset

/-- The real box integral `∫_{[0,1]^k} (x + t_1 + ⋯ + t_k)^c dt`, one coordinate at a time. -/
noncomputable def rbox : ℕ → ℝ → ℝ → ℝ
  | 0, c, x => x ^ c
  | k + 1, c, x => ∫ t in (0 : ℝ)..1, rbox k c (x + t)

/-- At a real exponent and a positive base point the complex box integral is real. -/
theorem boxIntegral_ofReal (k : ℕ) (c : ℝ) {x : ℝ} (hx : 0 < x) :
    boxIntegral k (c : ℂ) x = ((rbox k c x : ℝ) : ℂ) := by
  induction k generalizing x with
  | zero =>
    simp only [boxIntegral, rbox]
    exact (Complex.ofReal_cpow hx.le c).symm
  | succ k ih =>
    rw [boxIntegral, rbox, ← intervalIntegral.integral_ofReal]
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [Set.uIcc_of_le zero_le_one] at ht
    exact ih (by linarith [ht.1])

/-- The real box integral is nonnegative. -/
theorem rbox_nonneg (k : ℕ) (c : ℝ) {x : ℝ} (hx : 0 < x) : 0 ≤ rbox k c x := by
  induction k generalizing x with
  | zero => exact Real.rpow_nonneg hx.le c
  | succ k ih =>
    rw [rbox]
    exact intervalIntegral.integral_nonneg zero_le_one fun t ht => ih (by linarith [ht.1])

/-- The real forward difference `D_n(s, x) = Δ_n (l ↦ (x + l)^{−s})`. -/
noncomputable def D (s : ℝ) (n : ℕ) (x : ℝ) : ℝ := fwdDiff n fun l : ℕ => (x + l) ^ (-s)

theorem D_ofReal (s : ℝ) (n : ℕ) {x : ℝ} (hx : 0 < x) :
    ((D s n x : ℝ) : ℂ) = fwdDiff n (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-(s : ℂ))) := by
  unfold D fwdDiff
  rw [Complex.ofReal_sum]
  refine sum_congr rfl fun l _ => ?_
  have hl : (0 : ℝ) ≤ x + l := by positivity
  rw [Complex.ofReal_mul, Complex.ofReal_mul, Complex.ofReal_cpow hl]
  push_cast
  ring

/-- **Positivity.** For `s > 0` and `x > 0`, `D_n(s, x) ≥ 0`. -/
theorem D_nonneg {s : ℝ} (hs : 0 < s) (n : ℕ) {x : ℝ} (hx : 0 < x) : 0 ≤ D s n x := by
  have h := fwdDiff_cpow_eq_boxIntegral n (s : ℂ) hx
  rw [← D_ofReal s n hx] at h
  have hc : (-((s : ℂ) + n)) = ((-(s + n) : ℝ) : ℂ) := by push_cast; ring
  rw [hc, boxIntegral_ofReal _ _ hx] at h
  have hp : (∏ l ∈ range n, ((s : ℂ) + l)) = ((∏ l ∈ range n, (s + l) : ℝ) : ℂ) := by
    rw [Complex.ofReal_prod]; push_cast; rfl
  rw [hp, ← Complex.ofReal_mul] at h
  rw [Complex.ofReal_injective h]
  exact mul_nonneg (prod_nonneg fun l _ => add_nonneg hs.le (Nat.cast_nonneg l))
    (rbox_nonneg _ _ hx)

theorem D_succ (s : ℝ) (n : ℕ) (x : ℝ) : D s (n + 1) x = D s n x - D s n (x + 1) := by
  unfold D
  rw [fwdDiff_succ]
  congr 2
  funext l
  rw [Nat.cast_succ]
  ring_nf

/-- **Monotonicity.** For `s > 0` and `x > 0`, `D_{n+1}(s, x) ≤ D_n(s, x)`. -/
theorem D_succ_le {s : ℝ} (hs : 0 < s) (n : ℕ) {x : ℝ} (hx : 0 < x) :
    D s (n + 1) x ≤ D s n x := by
  rw [D_succ]
  linarith [D_nonneg hs n (by linarith : (0 : ℝ) < x + 1)]

theorem D_antitone {s : ℝ} (hs : 0 < s) {x : ℝ} (hx : 0 < x) : Antitone fun n => D s n x :=
  antitone_nat_of_succ_le fun n => D_succ_le hs n hx

theorem D_zero_one (s : ℝ) : D s 0 1 = 1 := by
  simp [D, fwdDiff_zero]

/-- The Hasse terms `a_n = 2^{−n−1} D_n(s, 1)`. -/
noncomputable def a (s : ℝ) (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ (n + 1) * D s n 1

theorem a_nonneg {s : ℝ} (hs : 0 < s) (n : ℕ) : 0 ≤ a s n :=
  mul_nonneg (by positivity) (D_nonneg hs n one_pos)

theorem summable_a {s : ℝ} (hs : 0 < s) : Summable (a s) := by
  refine Summable.of_nonneg_of_le (a_nonneg hs) (fun n => ?_) summable_geometric_two
  have h1 : D s n 1 ≤ 1 := (D_antitone hs one_pos (Nat.zero_le n)).trans (D_zero_one s).le
  have h2 : (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2) ^ n :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ n)
  have h3 : (0 : ℝ) ≤ (1 / 2) ^ (n + 1) := by positivity
  unfold a
  nlinarith [D_nonneg hs n one_pos]

/-- **The geometric located cut.** For real `s > 0` and every `N`,
`S_N ≤ Σ_n a_n ≤ S_N + 2^{−N} D_N(s, 1)`. -/
theorem hasse_cut {s : ℝ} (hs : 0 < s) (N : ℕ) :
    ∑ n ∈ range N, a s n ≤ ∑' n, a s n ∧
      ∑' n, a s n ≤ ∑ n ∈ range N, a s n + (1 / 2 : ℝ) ^ N * D s N 1 := by
  have hsum := summable_a hs
  rw [← hsum.sum_add_tsum_nat_add N]
  have htail : Summable fun j => a s (j + N) := (summable_nat_add_iff N).2 hsum
  refine ⟨le_add_of_nonneg_right (tsum_nonneg fun j => a_nonneg hs _), ?_⟩
  refine add_le_add_left ?_ _
  -- `a_{j+N} ≤ 2^{−j−N−1} D_N`
  set c : ℝ := (1 / 2 : ℝ) ^ (N + 1) * D s N 1 with hc
  have hg : HasSum (fun j : ℕ => c * (1 / 2 : ℝ) ^ j) (c * 2) := hasSum_geometric_two.mul_left c
  have hle : ∀ j, a s (j + N) ≤ c * (1 / 2 : ℝ) ^ j := fun j => by
    have hD : D s (j + N) 1 ≤ D s N 1 := D_antitone hs one_pos (Nat.le_add_left N j)
    have he : (1 / 2 : ℝ) ^ (j + N + 1) = (1 / 2) ^ (N + 1) * (1 / 2) ^ j := by
      rw [← pow_add]; congr 1; ring
    unfold a
    rw [he, hc]
    have h0 : (0 : ℝ) ≤ (1 / 2) ^ (N + 1) * (1 / 2) ^ j := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hD h0]
  have := hasSum_le hle htail.hasSum hg
  have hc2 : c * 2 = (1 / 2 : ℝ) ^ N * D s N 1 := by rw [hc, pow_succ]; ring
  linarith

/-- The complex Hasse series at a real `s > 0` is the real series `Σ a_n`. -/
theorem delta_ofReal (s : ℝ) (n : ℕ) : delta n (s : ℂ) = ((D s n 1 : ℝ) : ℂ) := by
  rw [D_ofReal s n one_pos, delta]
  congr 1
  funext k
  push_cast
  rw [add_comm]

theorem hasSum_hasse_real {s : ℝ} (hs : 0 < s) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n (s : ℂ)) ((∑' n, a s n : ℝ) : ℂ) := by
  have h := Complex.hasSum_ofReal.2 (summable_a hs).hasSum
  refine h.congr_fun fun n => ?_
  rw [delta_ofReal, a]
  push_cast
  ring

/-- **The eta value on a geometric cut.** For real `s > 0`, `s ≠ 1`,
`(1 − 2^{1−s}) ζ(s) = Σ_n a_n`, a real number with
`S_N ≤ Σ_n a_n ≤ S_N + 2^{−N} D_N(s, 1)` (`hasse_cut`). -/
theorem eta_eq_tsum {s : ℝ} (hs : 0 < s) (hs1 : s ≠ 1) :
    (1 - 2 ^ (1 - (s : ℂ))) * riemannZeta s = ((∑' n, a s n : ℝ) : ℂ) :=
  (hasseZetaIdentity s (by exact_mod_cast hs1)).unique (hasSum_hasse_real hs)

end QOU.Transcendental.Zeta.HasseGeometricCut
