import QOU.Core.SaddleCubicBisection
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Core.CutLimit
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# The 5₂ saddle root `realRoot` as the located cut of rational bisection

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate), 2026-12-04
(per-theorem strangler: one archimedean statement per module), and Carl's card on the
classical-choice items ("constructive rewrite, else a named Coev conjecture").

`realRoot` is `Classical.choose` of the intermediate value theorem for
`g(X) = X³ − 2X² + 3X − 1` on `(0, 1)`. Its constructive replacement is the integer bisection
`QOU.Core.SaddleCubicBisection.bisect`, whose `n`-th interval is `[k_n / 2^n, (k_n + 1) / 2^n]`
and whose every step is an integer comparison. Because
`g(y) − g(x) = (y − x)((x − 2/3)² + (y − 2/3)² + (x − 2/3)(y − 2/3) + 5/3)`, `g` is strictly
increasing. The sign change `g(k_n / 2^n) ≤ 0 ≤ g((k_n + 1) / 2^n)` therefore traps the root,
and the dyadic left endpoints converge to `realRoot` as a located cut with rate `(1/2)^n`; this
is the one archimedean step, stated both as the located cut and as the limit in `ℝ`.

Archimedean step: T2 realRoot_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.SaddleRootLocatedCut

open QOU.Core.CutLimit QOU.Core.SaddleCubicBisection QOU.Knot.FiveTwoVolume

/-- **The 5₂ saddle root is the located cut of integer bisection**: `|k_n / 2^n − realRoot| ≤ (1/2)^n`,
so the dyadic left endpoints converge to `realRoot`, as a located cut and as a limit in `ℝ`. -/
theorem realRoot_convergesTo :
    ConvergesTo (fun n => ((bisect n : ℤ) : ℝ) / 2 ^ n) realRoot ∧
      Filter.Tendsto (fun n => ((bisect n : ℤ) : ℝ) / 2 ^ n) Filter.atTop (nhds realRoot) := by
  obtain ⟨-, -, hroot⟩ := realRoot_spec
  obtain ⟨t, ht⟩ : ∃ t, t = realRoot := ⟨_, rfl⟩
  rw [← ht] at hroot ⊢
  set c : ℝ → ℝ := fun x => x ^ 3 - 2 * x ^ 2 + 3 * x - 1 with hc
  -- `g` is strictly increasing on `ℝ`
  have hmono : ∀ x y : ℝ, x < y → c x < c y := by
    intro x y hxy
    simp only [hc]
    nlinarith [sq_nonneg (x - 2 / 3), sq_nonneg (y - 2 / 3), sq_nonneg (x + y - 4 / 3),
      mul_pos (sub_pos.mpr hxy) (sub_pos.mpr hxy)]
  have hgt : c t = 0 := by simp only [hc]; linarith [hroot]
  -- the scaled cubic is `8^n · g(m / 2^n)`
  have hscale : ∀ (m : ℤ) (n : ℕ), ((G m n : ℤ) : ℝ) = ((2 : ℝ) ^ n) ^ 3 * c ((m : ℝ) / 2 ^ n) := by
    intro m n
    have hP : (2 : ℝ) ^ n ≠ 0 := pow_ne_zero _ two_ne_zero
    simp only [G, hc]; push_cast; field_simp
  have hbound : ∀ n, |((bisect n : ℤ) : ℝ) / 2 ^ n - t| ≤ 1 * (1 / 2) ^ n := by
    intro n
    obtain ⟨h1, h2⟩ := bisect_spec n
    have hP : (0 : ℝ) < ((2 : ℝ) ^ n) ^ 3 := by positivity
    have ha : ((bisect n : ℤ) : ℝ) / 2 ^ n ≤ t := by
      by_contra h
      have := hmono t _ (lt_of_not_ge h)
      rw [hgt] at this
      have h' : (0 : ℝ) < ((G (bisect n) n : ℤ) : ℝ) := by rw [hscale]; positivity
      have : (0 : ℤ) < G (bisect n) n := by exact_mod_cast h'
      omega
    have hb : t ≤ ((bisect n + 1 : ℤ) : ℝ) / 2 ^ n := by
      by_contra h
      have := hmono _ t (lt_of_not_ge h)
      rw [hgt] at this
      have h' : ((G (bisect n + 1) n : ℤ) : ℝ) < 0 := by
        rw [hscale]; exact mul_neg_of_pos_of_neg hP this
      have : G (bisect n + 1) n < (0 : ℤ) := by exact_mod_cast h'
      omega
    have hw : ((bisect n + 1 : ℤ) : ℝ) / 2 ^ n - ((bisect n : ℤ) : ℝ) / 2 ^ n = (1 / 2) ^ n := by
      push_cast; rw [one_div_pow]; ring
    rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    linarith
  have hconv : ConvergesTo (fun n => ((bisect n : ℤ) : ℝ) / 2 ^ n) t :=
    convergesTo_of_geometric (K₀ := 0) (C := 1) (r := 1 / 2) (by norm_num) (by norm_num)
      fun n _ => by rw [Nat.sub_zero]; exact hbound n
  refine ⟨hconv, Metric.tendsto_atTop.mpr fun ε hε => ?_⟩
  obtain ⟨N, hN⟩ := tendstoEps_of_convergesTo hconv ε hε
  exact ⟨N, fun n hn => by rw [Real.dist_eq]; exact hN n hn⟩

end QOU.Transcendental.SaddleRootLocatedCut
