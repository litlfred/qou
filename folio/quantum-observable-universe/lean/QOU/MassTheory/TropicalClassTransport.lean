import QOU.MassTheory.SWJacksonMomentFactorization
import QOU.MassTheory.SWCoreJacobi

/-!
# Tropical-class transport: the `E`-shift is exact algebra

The balanced-vs-SW lattice-class transfer runs directly on the moment ratios
(the tropical / Newton-polygon roots) over an arbitrary field `[Field K]`,
requiring no Jacobi-matrix perturbation hypothesis:

* `swMoment_ratio` — the Stieltjes–Wigert core ratio is `G_{n+1}/G_n = v^n`
  at every index `n`.
* `balancedNormalizer_ratio` — division-free exact transport:
  `N^bal(k+2)·(1 − p) = N^bal(k+1)·v^k·(1 − p^{k+1})` with `p = (v²)⁻¹`.
* `balancedNormalizer_ratio_div` — quotient form over `[Field K]`.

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

variable {K : Type*} [Field K]

/-- **The SW core's moment ratio is exactly `v^n`.** -/
theorem swMoment_ratio (v : K) (n : ℕ) :
    swMoment v (n + 1) = swMoment v n * v ^ n := by
  simp only [swMoment, choose_two_succ n, pow_add]
  ring

/-- **Exact division-free tropical-class transport.** With `p = (v²)⁻¹`,
`N^bal(k+2)·(1 − p) = N^bal(k+1)·v^k·(1 − p^{k+1})`. -/
theorem balancedNormalizer_ratio (v : K) (hv : v ≠ 0)
    (hp : (1 : K) - (v ^ 2)⁻¹ ≠ 0) (k : ℕ) :
    balancedNormalizer v (k + 2) * (1 - (v ^ 2)⁻¹)
      = balancedNormalizer v (k + 1) * v ^ k * (1 - ((v ^ 2)⁻¹) ^ (k + 1)) := by
  have h1 := balancedNormalizer_mul_one_sub_pow v hv (k + 1)
  have h0 := balancedNormalizer_mul_one_sub_pow v hv k
  have hpk : ((1 : K) - (v ^ 2)⁻¹) ^ k ≠ 0 := pow_ne_zero _ hp
  apply mul_right_cancel₀ hpk
  calc balancedNormalizer v (k + 2) * (1 - (v ^ 2)⁻¹) * (1 - (v ^ 2)⁻¹) ^ k
      = balancedNormalizer v (k + 2) * (1 - (v ^ 2)⁻¹) ^ (k + 1) := by
        rw [pow_succ]; ring
    _ = v ^ ((k + 1).choose 2) * pPoch (v ^ 2)⁻¹ (k + 1) := h1
    _ = (v ^ (k.choose 2) * pPoch (v ^ 2)⁻¹ k) * v ^ k
          * (1 - ((v ^ 2)⁻¹) ^ (k + 1)) := by
        rw [choose_two_succ k, pPoch_succ, pow_add]; ring
    _ = balancedNormalizer v (k + 1) * (1 - (v ^ 2)⁻¹) ^ k * v ^ k
          * (1 - ((v ^ 2)⁻¹) ^ (k + 1)) := by rw [h0]
    _ = balancedNormalizer v (k + 1) * v ^ k * (1 - ((v ^ 2)⁻¹) ^ (k + 1))
          * (1 - (v ^ 2)⁻¹) ^ k := by ring

/-- Quotient form of the moment-ratio transport over `[Field K]`. -/
theorem balancedNormalizer_ratio_div (v : K) (hv : v ≠ 0)
    (hp : (1 : K) - (v ^ 2)⁻¹ ≠ 0) (k : ℕ)
    (hn : balancedNormalizer v (k + 1) ≠ 0) :
    balancedNormalizer v (k + 2) / balancedNormalizer v (k + 1)
      = v ^ k * (1 - ((v ^ 2)⁻¹) ^ (k + 1)) / (1 - (v ^ 2)⁻¹) := by
  rw [div_eq_div_iff hn hp]
  have h := balancedNormalizer_ratio v hv hp k
  linear_combination h

end QOU.Archimedean.TropicalClassTransport
