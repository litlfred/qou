import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The n–p split from the Galois pairing of the weight sectors

Audit `docs/audits/2026-12-14-np-split-options-1-4.md`; preregistration
`computations/probes/np_c3_proof/PREREGISTRATION-split-options-1-4.md`.

The probe computes the `K`-weighted traces of `V³` (`V = σ₀σ₁⁻¹`, Jimbo braiding) on the four weight sectors of
`V^{⊗3}` exactly: `Tr₀ = q⁻³`, `Tr₁ = q⁻¹t`, `Tr₂ = q t`, `Tr₃ = q³`, where `t = 3 − (q − q⁻¹)⁴[3]`. So the two
nucleon sectors are `t` times the two roots `q⁻¹, q` of `x² − [2]x + 1`, the quadratic extension of the vacuum
ring. Here those four values are hypotheses, and the theorems are the ring identities that follow from them.

* `even_part`: the four-sector sum (option 1, the production trace times `[2]³`) is
  `(q³ + q⁻³) + (q + q⁻¹)t`, symmetric under `q ↔ q⁻¹`.
* `odd_nucleon`, `odd_delta`: the odd parts are `(q − q⁻¹)t` and `(q − q⁻¹)(q² + 1 + q⁻²)`.
* `different_cancels` (option 4): if `(q − q⁻¹)x` is the nucleon odd part and `q ≠ q⁻¹`, then `x = t`. Dividing by
  the different leaves the symmetric `t`.

Ring-first, no fractions (`q * qi = 1`), no measured value.
-/

namespace QOU.Nuclear.NPSplitGaloisPairing

variable {R : Type*} [CommRing R]

/-- **Option 1 is the even part.** The four-sector sum of the sector traces. -/
theorem even_part {q qi t T0 T1 T2 T3 : R} (h0 : T0 = qi ^ 3) (h1 : T1 = qi * t) (h2 : T2 = q * t)
    (h3 : T3 = q ^ 3) : T0 + T1 + T2 + T3 = (q ^ 3 + qi ^ 3) + (q + qi) * t := by
  subst h0 h1 h2 h3; ring

/-- The nucleon odd part is the different times `t`. -/
theorem odd_nucleon {q qi t T1 T2 : R} (h1 : T1 = qi * t) (h2 : T2 = q * t) : T2 - T1 = (q - qi) * t := by
  subst h1 h2; ring

/-- The Δ odd part is the different times `[3] = q² + 1 + q⁻²`. -/
theorem odd_delta {q qi T0 T3 : R} (hq : q * qi = 1) (h0 : T0 = qi ^ 3) (h3 : T3 = q ^ 3) :
    T3 - T0 = (q - qi) * (q ^ 2 + 1 + qi ^ 2) := by
  subst h0 h3; linear_combination (q - qi) * hq

/-- **Option 4: the different cancels.** Away from `q = 1` (`q ≠ q⁻¹`), the nucleon odd part divided by the
different `q − q⁻¹` is exactly `t`. -/
theorem different_cancels [IsDomain R] {q qi t x T1 T2 : R} (h1 : T1 = qi * t) (h2 : T2 = q * t)
    (hne : q ≠ qi) (hx : (q - qi) * x = T2 - T1) : x = t := by
  rw [odd_nucleon h1 h2] at hx
  exact mul_left_cancel₀ (sub_ne_zero.mpr hne) hx

end QOU.Nuclear.NPSplitGaloisPairing
