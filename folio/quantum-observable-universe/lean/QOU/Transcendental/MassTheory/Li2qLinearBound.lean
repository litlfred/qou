import QOU.MassTheory.LevelBindingDecay
import QOU.Transcendental.MassTheory.QRogersPentagonEstimate

/-!
# The symmetric `q`-dilogarithm is linearly bounded, and the level binding decays

For real `q > 0` and `|x| ≤ r < 1` the series of the symmetric `q`-dilogarithm gives
`|Li₂^q(x)| ≤ |x| / (1 - r)`. With `ℓ(x) = -Li₂^q(-x)` this is the hypothesis of
`LevelBindingDecay.abs_levelBinding_le`, so the binding contribution of level `n + 1` is at most
`W zⁿ / (1 - r)`.

Archimedean step: T2 abs_levelBinding_Li2q_le

**Why.** `[n+1]_q ≥ n + 1 ≥ 1`, so the `n`-th term of the series is at most `|x|ⁿ⁺¹ ≤ |x| rⁿ`, and
the geometric series sums to `|x| / (1 - r)`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Li2qLinearBound

open QRogersPentagonEstimate SymQIntReciprocalBound QOU.MassTheory.LevelBindingDecay

/-- **The level binding decays geometrically for the symmetric `q`-dilogarithm.** Let `q > 0`,
`0 ≤ z ≤ 1` and `r < 1`, where `r` bounds the level-one generator values of the free system and of
the atom and their products in pairs. Then the binding contribution of every level `n + 1`, with
`ℓ(x) = -Li₂^q(-x)`, is at most `W zⁿ / (1 - r)`. -/
theorem abs_levelBinding_Li2q_le {q z r : ℝ} (hq : 0 < q) (hz0 : 0 ≤ z) (hz1 : z ≤ 1)
    (hr0 : 0 ≤ r) (hr : r < 1) {k l : ℕ} {free : Fin k → ℝ} {atom : Fin l → ℝ}
    (f1 : ∀ i, |free i| ≤ r) (f2 : ∀ i j, i < j → |free i * free j| ≤ r)
    (a1 : ∀ i, |atom i| ≤ r) (a2 : ∀ i j, i < j → |atom i * atom j| ≤ r) (n : ℕ) :
    |levelBinding (fun x => -Li2q q (-x)) z free atom n| ≤
      (1 - r)⁻¹ * (weight z free + weight z atom) * z ^ n := by
  have hC : 0 ≤ (1 - r)⁻¹ := inv_nonneg.2 (by linarith)
  refine (abs_levelBinding_le hC (fun x hx => ?_) hz0 hz1 f1 f2 a1 a2 n).1
  have hg : Summable fun n : ℕ => |x| * r ^ n := (summable_geometric_of_lt_one hr0 hr).mul_left _
  have hb : ∀ n : ℕ, ‖(-x) ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))‖ ≤ |x| * r ^ n := by
    intro n
    obtain ⟨h1, h2, -⟩ := inv_symQInt_bound hq (n := n + 1) (by omega)
    have h3 : ((n : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [n.cast_nonneg (α := ℝ)])
    have h4 : (0 : ℝ) ≤ ((n : ℝ) + 1)⁻¹ := by positivity
    have h5 : (symQInt q (n + 1))⁻¹ ≤ 1 := h2.trans (by push_cast; exact h3)
    have h6 : |x| ^ n ≤ r ^ n := pow_le_pow_left₀ (abs_nonneg x) hx n
    rw [div_eq_mul_inv, mul_inv, Real.norm_eq_abs, abs_mul, abs_pow, abs_neg,
      abs_of_nonneg (mul_nonneg h4 h1.le), pow_succ]
    calc |x| ^ n * |x| * (((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹) ≤ |x| ^ n * |x| * (1 * 1) :=
          mul_le_mul_of_nonneg_left (mul_le_mul h3 h5 h1.le zero_le_one) (by positivity)
      _ ≤ |x| * r ^ n := by nlinarith [abs_nonneg x]
  rw [abs_neg, Li2q, ← Real.norm_eq_abs]
  refine (tsum_of_norm_bounded hg.hasSum hb).trans_eq ?_
  rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr, mul_comm]

end QOU.Transcendental.MassTheory.Li2qLinearBound
