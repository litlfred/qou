import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Transcendental.Nuclear.EdgeShare.Endpoints

/-!
# The survivor: the count-form TF rule with the mirror endpoint is rational in q^(1/2)

`z_D/(1/[2]_q) = q²` is a monomial, so `z_D^(1 − k/4) (1/[2]_q)^(k/4) = q^(2 − k/2)/[2]_q`, which
at `q = t²` is `t^(6 − k)/(t⁴ + 1)`.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

/-- **The survivor.** With the mirror endpoint `1/[2]_q`, the count-form rule is a rational
function of `q^(1/2)`: at `q = t²`, `z_D^(1 − k/4) · (1/[2]_q)^(k/4) = t^(6 − k)/(t⁴ + 1)`,
i.e. `s = q^(2 − k/2)/[2]_q`. -/
theorem tf_count_mirror_rational {k : ℕ} (hk : k ≤ 4) {t : ℝ} (ht : 0 < t) :
    Real.rpow (zD (t ^ 2)) (1 - (k : ℝ) / 4) * Real.rpow (invQ2 (t ^ 2)) ((k : ℝ) / 4) =
      t ^ (6 - k) / ((t ^ 2) ^ 2 + 1) := by
  simp only [Real.rpow_eq_pow]
  have hc : 0 < (t ^ 2) ^ 2 + 1 := by positivity
  unfold zD invQ2
  rw [Real.div_rpow (by positivity) hc.le, Real.div_rpow (by positivity) hc.le]
  have hsplit : ((t ^ 2) ^ 2 + 1) ^ (1 - (k : ℝ) / 4) * ((t ^ 2) ^ 2 + 1) ^ ((k : ℝ) / 4) =
      (t ^ 2) ^ 2 + 1 := by
    rw [← Real.rpow_add hc]; simp
  generalize (t ^ 2) ^ 2 + 1 = c at hsplit ⊢
  rw [div_mul_div_comm, hsplit]
  congr 1
  rw [← pow_mul, ← Real.rpow_natCast t (2 * 3), ← Real.rpow_natCast t 2,
    ← Real.rpow_mul ht.le, ← Real.rpow_mul ht.le, ← Real.rpow_add ht,
    ← Real.rpow_natCast t (6 - k)]
  congr 1
  push_cast [Nat.cast_sub (by omega : k ≤ 6)]; ring

end QOU.Nuclear.EdgeShareTraceNoGo
