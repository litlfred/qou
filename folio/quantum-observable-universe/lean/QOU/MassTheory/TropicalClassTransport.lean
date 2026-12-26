import QOU.MassTheory.SWJacksonMomentFactorization
import QOU.MassTheory.SWCoreJacobi

/-!
# Tropical-class transport: the `E`-shift is exact algebra

The balanced-vs-SW lattice-class transfer runs directly on the moment ratios
(the tropical / Newton-polygon roots) over any commutative ring `K`,
requiring no Jacobi-matrix perturbation hypothesis:

* `swMoment_ratio` — the Stieltjes–Wigert core ratio is `G_{n+1}/G_n = v^n`
  at every index `n`.
* `balancedNormalizer_ratio` — division-free exact transport:
  `N^bal(k+2)·(1 − p) = N^bal(k+1)·v^k·(1 − p^{k+1})` with `p = v⁻²`.
* `balancedNormalizer_ratio_div` — quotient form, where the denominators are units.

The archimedean limit corollary (`tendsto_jacksonLogCorrection` over `ℝ`) lives
in `QOU.Transcendental.MassTheory.TropicalClassTransportReal`.

-- Ref: [leitner2026] predicted-spectra, conj:schwinger-measure-computational-time.
-/

namespace QOU.Archimedean.TropicalClassTransport

open QOU.Archimedean.SWJacksonMomentFactorization (pPoch pPoch_succ
  balancedNormalizer_mul_one_sub_pow)
open QOU.Archimedean.BalancedMomentConfluence (balancedNormalizer)
open QOU.Archimedean.SWCoreJacobi (swMoment)
open QOU.Archimedean.BalancedCarrierJacobi (choose_two_succ)

variable {K : Type*} [CommRing K]

/-- **The SW core's moment ratio is exactly `v^n`.** -/
theorem swMoment_ratio (v : K) (n : ℕ) :
    swMoment v (n + 1) = swMoment v n * v ^ n := by
  simp only [swMoment, choose_two_succ n, pow_add]
  ring

/-- **Exact division-free tropical-class transport.** With `p = v⁻²` and `1 − p` not a zero
divisor, `N^bal(k+2)·(1 − p) = N^bal(k+1)·v^k·(1 − p^{k+1})`. -/
theorem balancedNormalizer_ratio (v : K) (hv : IsUnit v)
    (hp : 1 - Ring.inverse v ^ 2 ∈ nonZeroDivisors K) (k : ℕ) :
    balancedNormalizer v (k + 2) * (1 - Ring.inverse v ^ 2)
      = balancedNormalizer v (k + 1) * v ^ k * (1 - (Ring.inverse v ^ 2) ^ (k + 1)) := by
  have h1 := balancedNormalizer_mul_one_sub_pow v hv (k + 1)
  have h0 := balancedNormalizer_mul_one_sub_pow v hv k
  rw [choose_two_succ k, pPoch_succ, pow_add] at h1
  rw [← sub_eq_zero, ← mul_left_mem_nonZeroDivisors_eq_zero_iff (pow_mem hp k)]
  linear_combination h1 - v ^ k * (1 - (Ring.inverse v ^ 2) ^ (k + 1)) * h0

/-- Quotient form of the moment-ratio transport. -/
theorem balancedNormalizer_ratio_div (v : K) (hv : IsUnit v)
    (hp : IsUnit (1 - Ring.inverse v ^ 2)) (k : ℕ)
    (hn : IsUnit (balancedNormalizer v (k + 1))) :
    balancedNormalizer v (k + 2) * Ring.inverse (balancedNormalizer v (k + 1))
      = v ^ k * (1 - (Ring.inverse v ^ 2) ^ (k + 1)) * Ring.inverse (1 - Ring.inverse v ^ 2) := by
  have h := balancedNormalizer_ratio v hv hp.mem_nonZeroDivisors k
  have h1 := Ring.mul_inverse_cancel _ hp
  have h2 := Ring.mul_inverse_cancel _ hn
  linear_combination
    Ring.inverse (balancedNormalizer v (k + 1)) * Ring.inverse (1 - Ring.inverse v ^ 2) * h -
    balancedNormalizer v (k + 2) * Ring.inverse (balancedNormalizer v (k + 1)) * h1 +
    v ^ k * (1 - (Ring.inverse v ^ 2) ^ (k + 1)) * Ring.inverse (1 - Ring.inverse v ^ 2) * h2

end QOU.Archimedean.TropicalClassTransport
