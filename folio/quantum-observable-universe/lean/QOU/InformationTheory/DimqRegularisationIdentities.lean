import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The exact identities behind the two regularisations of `dim_q(𝒪_q(SU(2)))`

`computations/audits/dimq_regularisation_schemes_probe.py` records what the two
standard regularisations of the divergent Peter–Weyl sum

  `dim_q(A) = Σ_{m ≥ 1} [m]_q² = (1/u²) Σ_{m ≥ 1} (q^{2m} + q^{-2m} − 2)`,  `u = q − q⁻¹`,

give.  Each scheme reduces to an **exact rational identity in `q`**, and those
identities are what this file proves — over an arbitrary field, with the
non-vanishing of every denominator as an explicit hypothesis.

* **ζ-scheme.**  Continuing the two geometric series, `Σ q^{2m} ↦ q²/(1 − q²)`
  and `Σ q^{−2m} ↦ q⁻²/(1 − q⁻²)`, the two pieces sum to `−1`
  (`zeta_geometric_pair_eq_neg_one`), so with `Σ 1 ↦ ζ(0) = −1/2` the
  numerator is `−1 − 2ζ(0) = 0` **for every `q`**.  The analytic continuation
  itself (that these are the ζ-regularised values) is the cited convention;
  only the algebra is proved here.
* **Hadamard finite part.**  Dropping the pole `−2t/(1 − t)` at `t = 1` leaves
  `−1/u²`.  `hadamard_eq_neg_six_iff` says this equals `−6` exactly when
  `u² = 1/6`, i.e. never at the substrate parameter (`u(q₀)² ≈ 0.0437`, probe).
* **The fundamental object is finite.**  `qint_two` is `[2]_q = q + q⁻¹`,
  the value `tr(id_V) = dim_q(V)` takes on the fundamental `V`.

Nothing here selects a scheme, and nothing here derives `−6`.
-/

namespace QOU.Information.DimqRegularisation

variable {K : Type*} [CommRing K]

/-- The two continued geometric series sum to `−1`:
`q²/(1 − q²) + q⁻²/(1 − q⁻²) = −1`, for `q` a unit and `u = 1/(1 − q²)`, `v = 1/(1 − q⁻²)`. -/
theorem zeta_geometric_pair_eq_neg_one (q : Kˣ) (u v : K) (hu : (1 - (q : K) ^ 2) * u = 1)
    (hv : (1 - (↑q⁻¹ : K) ^ 2) * v = 1) :
    (q : K) ^ 2 * u + (↑q⁻¹ : K) ^ 2 * v = -1 := by
  have hv' : v = -(q : K) ^ 2 * u := by
    linear_combination -v * hu - (q : K) ^ 2 * u * hv
      - u * v * ((q : K) * ↑q⁻¹ + 1) * q.mul_inv
  rw [hv']
  linear_combination -hu - u * ((q : K) * ↑q⁻¹ + 1) * q.mul_inv

/-- Hence the ζ-regularised numerator `(−1) − 2·ζ(0)` vanishes once `ζ(0)` is
taken as `−1/2`, that is `2·ζ(0) = −1`: the scheme gives `dim_q^ζ(A) = 0` for every admissible
`q`. -/
theorem zeta_numerator_eq_zero (q : Kˣ) (u v ζ₀ : K) (hu : (1 - (q : K) ^ 2) * u = 1)
    (hv : (1 - (↑q⁻¹ : K) ^ 2) * v = 1) (hζ : 2 * ζ₀ = -1) :
    (q : K) ^ 2 * u + (↑q⁻¹ : K) ^ 2 * v - 2 * ζ₀ = 0 := by
  rw [zeta_geometric_pair_eq_neg_one q u v hu hv, hζ, sub_self]

/-- The Hadamard finite part `−1/u²` equals `−6` iff `6·u² = 1`. -/
theorem hadamard_eq_neg_six_iff (u : Kˣ) :
    -(↑u⁻¹ : K) ^ 2 = -6 ↔ 6 * (u : K) ^ 2 = 1 := by
  constructor <;> intro h
  · linear_combination (u : K) ^ 2 * h + ((u : K) * ↑u⁻¹ + 1) * u.mul_inv
  · linear_combination (↑u⁻¹ : K) ^ 2 * h - 6 * ((u : K) * ↑u⁻¹ + 1) * u.mul_inv

/-- `[2]_q = (q² − q⁻²)/(q − q⁻¹) = q + q⁻¹` — the quantum dimension of the
fundamental object: any `x` with `(q − q⁻¹)·x = q² − q⁻²` equals `q + q⁻¹`, when `q − q⁻¹` is not a
zero divisor. -/
theorem qint_two (q : Kˣ) (h₁ : (q : K) - ↑q⁻¹ ∈ nonZeroDivisors K) {x : K}
    (hx : ((q : K) - ↑q⁻¹) * x = (q : K) ^ 2 - (↑q⁻¹ : K) ^ 2) : x = (q : K) + ↑q⁻¹ := by
  rw [← sub_eq_zero, ← mul_left_mem_nonZeroDivisors_eq_zero_iff h₁]
  linear_combination hx

end QOU.Information.DimqRegularisation
