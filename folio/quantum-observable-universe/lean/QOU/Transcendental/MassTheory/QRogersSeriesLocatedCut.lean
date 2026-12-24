import QOU.Transcendental.MassTheory.QRogersPentagonEstimate
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric

/-!
# The `q`-dilogarithm and the `q`-logarithm as located cuts

Content sibling of `prop:q-rogers-pentagon-archimedean`. The two series
`Li₂^q` and `log_q` of `QRogersPentagonEstimate` are `tsum`s; this module routes
them through the cut layer (owner rulings 2026-11-27 and 2026-11-30, route (a): an
explicit rate). For real `q > 0`, `|z| < 1` and `|x - 1| < 1`, the partial sums
of each series converge to its sum as a located cut (`QOU.Core.CutLimit.ConvergesTo`).
The rate is geometric: `0 < 1/[n]_q ≤ 1/n ≤ 1`
(`SymQIntReciprocalBound.inv_symQInt_bound`) bounds the `n`-th term by `|z|ⁿ`,
resp. `|x - 1|ⁿ`, and `GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric`
turns that bound into the located cut.

Archimedean step: T2 `li2q_logq_convergesTo` (the two `q`-series summed at a real
point, with a geometric rate).

Ref: [leitner2026] prop:q-rogers-pentagon-archimedean
-/

namespace QOU.Transcendental.MassTheory.QRogersSeriesLocatedCut

open QOU.Core.CutLimit QRogersPentagonEstimate SymQIntReciprocalBound
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open Finset

/-- **Located cuts.** For `q > 0`, `|z| < 1` and `|x - 1| < 1`, the partial sums of
`Li₂^q(z)` and of `log_q(x)` converge to `Li2q q z` and `logq q x` as located cuts. -/
theorem li2q_logq_convergesTo {q : ℝ} (hq : 0 < q) {z x : ℝ} (hz : |z| < 1)
    (hx : |x - 1| < 1) :
    ConvergesTo (fun N => ∑ n ∈ range N, z ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1)))
        (Li2q q z) ∧
      ConvergesTo (fun N => ∑ n ∈ range N, (-1) ^ n * (x - 1) ^ (n + 1) / symQInt q (n + 1))
        (logq q x) := by
  have hc : ∀ n : ℕ, 0 < (symQInt q (n + 1))⁻¹ ∧ (symQInt q (n + 1))⁻¹ ≤ 1 := by
    intro n
    obtain ⟨h1, h2, -⟩ := inv_symQInt_bound hq (n := n + 1) (by omega)
    refine ⟨h1, h2.trans ?_⟩
    push_cast
    exact inv_le_one_of_one_le₀ (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
  have hp : ∀ w : ℝ, |w| < 1 → ∀ n : ℕ, |w| ^ (n + 1) ≤ 1 * |w| ^ n := fun w hw n => by
    rw [one_mul, pow_succ]; exact mul_le_of_le_one_right (pow_nonneg (abs_nonneg w) n) hw.le
  constructor
  · refine convergesTo_tsum_of_abs_le_geometric (C := 1) (abs_nonneg z) hz fun n => ?_
    obtain ⟨c0, c1⟩ := hc n
    have hn1 : ((n : ℝ) + 1)⁻¹ ≤ 1 :=
      inv_le_one_of_one_le₀ (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
    rw [div_eq_mul_inv, mul_inv, abs_mul, abs_mul, abs_pow, abs_of_pos c0,
      abs_of_pos (by positivity : (0 : ℝ) < ((n : ℝ) + 1)⁻¹)]
    calc |z| ^ (n + 1) * (((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹)
        ≤ |z| ^ (n + 1) * (1 * 1) := by gcongr
      _ ≤ 1 * |z| ^ n := by rw [mul_one, mul_one]; exact hp z hz n
  · refine convergesTo_tsum_of_abs_le_geometric (C := 1) (abs_nonneg (x - 1)) hx fun n => ?_
    obtain ⟨c0, c1⟩ := hc n
    rw [div_eq_mul_inv, abs_mul, abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow,
      one_mul, abs_of_pos c0]
    calc |x - 1| ^ (n + 1) * (symQInt q (n + 1))⁻¹ ≤ |x - 1| ^ (n + 1) * 1 := by gcongr
      _ ≤ 1 * |x - 1| ^ n := by rw [mul_one]; exact hp (x - 1) hx n

end QOU.Transcendental.MassTheory.QRogersSeriesLocatedCut
