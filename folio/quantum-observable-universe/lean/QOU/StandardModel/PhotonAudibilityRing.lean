import MathlibExt.QStep
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The one-photon response over the vacuum ring (ring-first `prop:photon-response-determines-q`)

Over a commutative ring `k`, let `q` be a root of `x² − δx + 1`, so `q` is a unit with
`q⁻¹ = δ − q` and `δ = [2]_q`. The Hecke step is `h = q − q⁻¹ = 2q − δ`. Convention D's Markov
parameter is the element `z` with `z δ = q²` (classically `z = q³/(q² + 1) = q²/[2]_q`); no
fraction is formed.

The one-photon Markov-trace response is `1 + z(φ₀ + φ₁) + z(z − h)φ₀₁`
(`QOU.PhotonResponseDeterminesQ.photon_markov_trace_eq`, any ring).

* `qInt4_eq` — `[4]_q = δ(δ² − 2)`.
* `q4_add_one_eq` — `q⁴ + 1 = q²(δ² − 2)`.
* `z_isUnit` — `z` is a unit: `z · δ (δ − q)² = 1`. No hypothesis on `δ` is needed for this.
* `response_determines_q` — if a second root `p` of `x² − εx + 1`, with its own `z'ε = p²`,
  gives the same response function, then `(p − q)(δ² − 2) = 0`; hence `(p − q)·[4]_q = 0`
  (`response_determines_q_qInt4`). Over a domain: `p = q` or `[4]_q = 0`, which is the field
  statement's exception `q⁴ = −1` (`q4_add_one_eq`).
* `response_hears_bar` — the bar involution `q ↦ q⁻¹ = δ − q` fixes `δ`. If the response at `q`
  equals the response at `q⁻¹` then `2h = 0` and `hδ = 0`: the response tells `q` from `q⁻¹`
  unless `h` is killed by `2` and by `δ`.

Ring-first: no field, no division, no `classical`, no `sorry`, no axioms.

-- Ref: [leitner2026] brings-surface/photon-response-determines-q
-- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/

namespace QOU.PhotonAudibilityRing

open QStep

variable {k : Type*} [CommRing k]

/-- The one-photon response at loop `δ`, parameter `q` and Markov parameter `z`,
with `h = 2q − δ = q − q⁻¹`. -/
def response (δ q z φ₀ φ₁ φ₀₁ : k) : k :=
  1 + z * (φ₀ + φ₁) + z * (z - (2 * q - δ)) * φ₀₁

/-- `q · (δ − q) = 1` for a root of `x² − δx + 1`. -/
theorem mul_inv_root {q δ : k} (hq : q ^ 2 - δ * q + 1 = 0) : q * (δ - q) = 1 := by
  linear_combination -hq

/-- `[4]_q = δ(δ² − 2)` with `q⁻¹ = δ − q`. -/
theorem qInt4_eq {q δ : k} (hq : q ^ 2 - δ * q + 1 = 0) :
    qIntSym q (δ - q) 4 = δ * (δ ^ 2 - 2) := by
  simp only [qIntSym, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  linear_combination (2 * δ) * hq

/-- `q⁴ + 1 = q²(δ² − 2)`. -/
theorem q4_add_one_eq {q δ : k} (hq : q ^ 2 - δ * q + 1 = 0) :
    q ^ 4 + 1 = q ^ 2 * (δ ^ 2 - 2) := by
  linear_combination (q ^ 2 + δ * q + 1) * hq

/-- `z` is a unit: `z · (δ (δ − q)²) = 1`. -/
theorem z_isUnit {q δ z : k} (hq : q ^ 2 - δ * q + 1 = 0) (hz : z * δ = q ^ 2) :
    z * (δ * (δ - q) ^ 2) = 1 := by
  have h1 := mul_inv_root hq
  linear_combination (δ - q) ^ 2 * hz + (q * (δ - q) + 1) * h1

/-- **The one-photon response determines `q` up to `(δ² − 2)`.** -/
theorem response_determines_q {q δ p ε z z' : k}
    (hq : q ^ 2 - δ * q + 1 = 0) (hp : p ^ 2 - ε * p + 1 = 0)
    (hz : z * δ = q ^ 2) (hz' : z' * ε = p ^ 2)
    (hresp : ∀ φ₀ φ₁ φ₀₁ : k, response δ q z φ₀ φ₁ φ₀₁ = response ε p z' φ₀ φ₁ φ₀₁) :
    (p - q) * (δ ^ 2 - 2) = 0 := by
  have h100 := hresp 1 0 0
  have h001 := hresp 0 0 1
  simp only [response] at h100 h001
  have hzz : z = z' := by linear_combination h100
  subst hzz
  -- `z (h' − h) = 0`, and `z` is a unit
  have hzh : z * ((2 * p - ε) - (2 * q - δ)) = 0 := by linear_combination h001
  have hu := z_isUnit hq hz
  have hh : (2 * p - ε) - (2 * q - δ) = 0 := by
    linear_combination (δ * (δ - q) ^ 2) * hzh - ((2 * p - ε) - (2 * q - δ)) * hu
  have hε : ε = δ + 2 * (p - q) := by linear_combination -hh
  subst hε
  have h4 : p ^ 2 * δ - q ^ 2 * (δ + 2 * (p - q)) = 0 := by
    linear_combination (δ + 2 * (p - q)) * hz - δ * hz'
  linear_combination (δ - 2 * (p - q)) * hq - δ * hp - h4

/-- **`(p − q) · [4]_q = 0`.** -/
theorem response_determines_q_qInt4 {q δ p ε z z' : k}
    (hq : q ^ 2 - δ * q + 1 = 0) (hp : p ^ 2 - ε * p + 1 = 0)
    (hz : z * δ = q ^ 2) (hz' : z' * ε = p ^ 2)
    (hresp : ∀ φ₀ φ₁ φ₀₁ : k, response δ q z φ₀ φ₁ φ₀₁ = response ε p z' φ₀ φ₁ φ₀₁) :
    (p - q) * qIntSym q (δ - q) 4 = 0 := by
  rw [qInt4_eq hq]
  linear_combination δ * response_determines_q hq hp hz hz' hresp

/-- **The response hears the bar involution.** The bar involution fixes `δ` and sends `q` to
`δ − q`; if the two responses agree, then `2h = 0` and `hδ = 0`, with `h = 2q − δ`. -/
theorem response_hears_bar {q δ z z' : k}
    (hq : q ^ 2 - δ * q + 1 = 0) (hz : z * δ = q ^ 2) (hz' : z' * δ = (δ - q) ^ 2)
    (hresp : ∀ φ₀ φ₁ φ₀₁ : k,
      response δ q z φ₀ φ₁ φ₀₁ = response δ (δ - q) z' φ₀ φ₁ φ₀₁) :
    2 * (2 * q - δ) = 0 ∧ (2 * q - δ) * δ = 0 := by
  have h100 := hresp 1 0 0
  have h001 := hresp 0 0 1
  simp only [response] at h100 h001
  have hzz : z = z' := by linear_combination h100
  subst hzz
  have hzh : z * (2 * (2 * q - δ)) = 0 := by linear_combination -h001
  have hu := z_isUnit hq hz
  have h2 : 2 * (2 * q - δ) = 0 := by
    linear_combination (δ * (δ - q) ^ 2) * hzh - (2 * (2 * q - δ)) * hu
  refine ⟨h2, ?_⟩
  linear_combination hz' - hz

end QOU.PhotonAudibilityRing
