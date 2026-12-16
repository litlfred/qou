/-
# The two Q_β decay functionals are one functional

Bean `qou-cds1`. The arc has treated the **trace** reading
`Q_β = K · tr_M^z(Δ_S)` and the **ladder** reading
`Q_β = Q_A · cos(α − u/2) · Π_k (1 + c_k u^k)` as two competing accounts of the
decay channel, reporting `z = 0.9985` and `z = 0.4991` respectively and asking
which is right.

They are the same functional. This file proves the algebra.

The bridge is already canonical — `prop:neutron-qvalue-symbolic`, restated in
`computations/qbeta/qbeta_delta_tr_vs_formA.py`:

    Q_A = m_e · |Δ(net)_A| · E_0,   E_0 = 1/(q(q−1)),   Δ(net)_A = h(h−2)/2

and `h(h−2)/2 = h²/2 − h` is exactly the **counit of Δ_S**, which is the
Markov trace `tr_M^z(Δ_S) = h²/2 − h·z` evaluated at `z = 1`. So the ladder's
leading term is the trace functional at `z = 1` with `K = E_0`, identically —
`E0_mul_counit_eq_QA` below — and the two readings share that term by
construction rather than by agreement.

`traceDelta_cross_mul` then shows the trace functional's correction factor is
**affine in z**, equal to 1 at `z = 1`, with slope `2q/(2q − q² + 1)`
(`traceRatio_sub_one`). The ladder writes the SAME correction as a cosine of an
affine function of `z`, times a power series in `u`. Hence

    Π_k (1 + c_k u^k) = affine(z) / cos((z−1)h/2 − u/2)

is forced, and the `c_k` are the mismatch between an affine function of `z` and
a cosine of an affine function of `z`. They are a **reparametrisation residual**,
not an independent expansion — the third instance in this corpus of the
"defined residual ≠ derived decomposition" class named STRICT in `AGENTS.md`,
after `S_leak := c₃ + Vol(4₁)` and `S := −c₃/κ_(2,1)`.

Two consequences the numbers make concrete (measured in the probe
`qbeta-decay-functional-unification-protium`, not claimed here):

* The two routes report different `z` because they invert **different
  functions** to the same measured `Q_β/Q_A = 0.998325`. At `z = 1` the affine
  slope is `1.1167` and the cosine's is `4.4515e-4` — a factor **2508.65**. That
  is the whole of the "0.9985 vs 0.4991" discrepancy.
* `F_REQUIRED_TRM = 1.75923699`, carried as the decay channel's missing scale
  `K`, is exactly `(Q_β/Q_A) / affine(z_D)` — a statement about where `z_D` sits
  on the affine line, not a missing normalisation.

`alpha_two_mul` records the corpus's own definition of the ladder phase,
`2α = ε(Δ) − tr_M^z(Δ)`, in the same place, so the two coordinates can be read
against each other without leaving the file.

Everything here is a rational-function identity over a field of characteristic
zero. No convention is adjudicated, no `c_k` value is asserted, nothing is
wired: the file says the two functionals coincide at `z = 1` and are related by
an affine change of coordinate, and that is all.

## Scope

Generic in `q`, `z`, `m_e` over any `Field F` with `[CharZero F]`. The `Δ_S`
closed forms `ε = h²/2 − h` and `tr_M^z = h²/2 − h·z` are taken as the
definitions of the objects named — they are the corpus's own closed forms, valid
for the SHORT model (`qbeta_delta_element_fork_pricing_probe.py`), and this file
inherits that scope rather than re-establishing it.
-/
import Mathlib.Algebra.Group.Invertible.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.QBeta

variable {F : Type*} [CommRing F] [Invertible (2 : F)]

/-- The substrate variable `h = q − q⁻¹` (`q : Fˣ`). -/
def hOf (q : Fˣ) : F := (q : F) - (↑q⁻¹ : F)

/-- The counit (augmentation) of the short decay element, `ε(Δ_S) = h²/2 − h`. -/
def counitDelta (q : Fˣ) : F := (hOf q) ^ 2 * ⅟(2 : F) - hOf q

/-- The Markov trace of the short decay element at Markov parameter `z`,
`tr_M^z(Δ_S) = h²/2 − h·z`. -/
def traceDelta (q : Fˣ) (z : F) : F := (hOf q) ^ 2 * ⅟(2 : F) - hOf q * z

/-- The canonical hadronic energy scale `𝔈₀ = m_e/(q(q−1))` (`q1 : Fˣ` witnessing `q − 1`). -/
def E0 (me : F) (q q1 : Fˣ) : F := me * (↑q⁻¹ : F) * (↑q1⁻¹ : F)

/-- The ladder's leading term `Q_A = m_e·(−(q²−2q−1))·(q+1)/(2q³)`. -/
def QA (me : F) (q : Fˣ) : F :=
  me * (-((q : F) ^ 2 - 2 * (q : F) - 1)) * ((q : F) + 1) * ⅟(2 : F) * (↑q⁻¹ : F) ^ 3

/-- The ladder phase `α = (z−1)h/2`. -/
def alphaOf (q : Fˣ) (z : F) : F := (z - 1) * hOf q * ⅟(2 : F)

/-- The trace evaluated at `z = 1` **is** the counit. -/
theorem traceDelta_one (q : Fˣ) : traceDelta q 1 = counitDelta q := by
  simp [traceDelta, counitDelta]

/-- **The bridge.** `𝔈₀ · (−ε(Δ_S)) = Q_A`, identically in `q` and `m_e` over `[CommRing F]`. -/
theorem E0_mul_counit_eq_QA (me : F) (q q1 : Fˣ) (hq1 : (q1 : F) = (q : F) - 1) :
    E0 me q q1 * (-counitDelta q) = QA me q := by
  have hcounit : -counitDelta q = hOf q * (2 - hOf q) * ⅟(2 : F) := by
    unfold counitDelta
    linear_combination -(hOf q) * mul_invOf_self (2 : F)
  rw [hcounit]
  unfold E0 QA hOf
  have h1 : (q : F) - (↑q⁻¹ : F) = ((q : F) - 1) * ((q : F) + 1) * (↑q⁻¹ : F) := by
    linear_combination -(q : F) * q.mul_inv
  have h2 : 2 - ((q : F) - (↑q⁻¹ : F)) = (-((q : F) ^ 2 - 2 * (q : F) - 1)) * (↑q⁻¹ : F) := by
    linear_combination ((q : F) - 2) * q.mul_inv
  rw [h2, h1, ← hq1]
  calc me * (↑q⁻¹ : F) * (↑q1⁻¹ : F) *
        (((q1 : F) * ((q : F) + 1) * (↑q⁻¹ : F)) *
          ((-((q : F) ^ 2 - 2 * (q : F) - 1)) * (↑q⁻¹ : F)) * ⅟(2 : F))
      = ((↑q1⁻¹ : F) * (q1 : F)) *
          (me * (-((q : F) ^ 2 - 2 * (q : F) - 1)) * ((q : F) + 1) * ⅟(2 : F) * (↑q⁻¹ : F) ^ 3) := by
        ring
    _ = me * (-((q : F) ^ 2 - 2 * (q : F) - 1)) * ((q : F) + 1) * ⅟(2 : F) * (↑q⁻¹ : F) ^ 3 := by
        rw [q1.inv_mul, one_mul]

/-- **The correction factor is affine in `z`**, in cross-multiplied form over `[CommRing F]`:
`tr_M^z(Δ_S)·(2q − q² + 1) = ε(Δ_S)·(2qz − q² + 1)`. -/
theorem traceDelta_cross_mul (q : Fˣ) (z : F) :
    traceDelta q z * (2 * (q : F) - (q : F) ^ 2 + 1)
      = counitDelta q * (2 * (q : F) * z - (q : F) ^ 2 + 1) := by
  unfold traceDelta counitDelta hOf
  linear_combination
    ((q : F) - (↑q⁻¹ : F)) * (1 - z) *
      ((((q : F) ^ 2 - (q : F) * (↑q⁻¹ : F)) * mul_invOf_self (2 : F)) - q.mul_inv)

omit [Invertible (2 : F)] in
/-- The affine correction departs from `1` linearly in `z − 1` with slope `2q`. -/
theorem traceNum_sub_denom (q z : F) :
    (2 * q * z - q ^ 2 + 1) - (2 * q - q ^ 2 + 1) = (z - 1) * (2 * q) := by
  ring

omit [Invertible (2 : F)] in
/-- The same statement as a unit ratio, given `d : Fˣ` witnessing `2q − q² + 1`. -/
theorem traceRatio_sub_one (q z : F) (d : Fˣ) (hd : (d : F) = 2 * q - q ^ 2 + 1) :
    (2 * q * z - q ^ 2 + 1) * (↑d⁻¹ : F) - 1
      = (z - 1) * (2 * q) * (↑d⁻¹ : F) := by
  have hnum := traceNum_sub_denom q z
  rw [← hd] at hnum
  calc (2 * q * z - q ^ 2 + 1) * (↑d⁻¹ : F) - 1
      = (2 * q * z - q ^ 2 + 1) * (↑d⁻¹ : F) - (d : F) * (↑d⁻¹ : F) := by rw [d.mul_inv]
    _ = ((2 * q * z - q ^ 2 + 1) - (d : F)) * (↑d⁻¹ : F) := by ring
    _ = (z - 1) * (2 * q) * (↑d⁻¹ : F) := by rw [hnum]

omit [Invertible (2 : F)] in
/-- The affine correction is `1` at `z = 1`. -/
theorem traceRatio_at_one (q : F) (d : Fˣ) (hd : (d : F) = 2 * q - q ^ 2 + 1) :
    (2 * q * (1 : F) - q ^ 2 + 1) * (↑d⁻¹ : F) = 1 := by
  rw [show 2 * q * (1 : F) - q ^ 2 + 1 = 2 * q - q ^ 2 + 1 by ring, ← hd, d.mul_inv]

/-- The trace functional, with `K = 𝔈₀`, is `Q_A` times the affine correction. -/
theorem traceFunctional_eq_QA_mul_affine (me : F) (q q1 : Fˣ) (z : F)
    (hq1 : (q1 : F) = (q : F) - 1) :
    E0 me q q1 * (-traceDelta q z) * (2 * (q : F) - (q : F) ^ 2 + 1)
      = QA me q * (2 * (q : F) * z - (q : F) ^ 2 + 1) := by
  have hcross := traceDelta_cross_mul q z
  have hbridge := E0_mul_counit_eq_QA me q q1 hq1
  calc E0 me q q1 * (-traceDelta q z) * (2 * (q : F) - (q : F) ^ 2 + 1)
      = -(E0 me q q1 * (traceDelta q z * (2 * (q : F) - (q : F) ^ 2 + 1))) := by ring
    _ = -(E0 me q q1 * (counitDelta q * (2 * (q : F) * z - (q : F) ^ 2 + 1))) := by rw [hcross]
    _ = (E0 me q q1 * (-counitDelta q)) * (2 * (q : F) * z - (q : F) ^ 2 + 1) := by ring
    _ = QA me q * (2 * (q : F) * z - (q : F) ^ 2 + 1) := by rw [hbridge]

/-- The ladder phase is the counit-minus-trace discrepancy, `2α = ε − tr_M^z`. -/
theorem alpha_two_mul (q : Fˣ) (z : F) : 2 * alphaOf q z = counitDelta q - traceDelta q z := by
  unfold alphaOf counitDelta traceDelta
  linear_combination ((z - 1) * hOf q) * mul_invOf_self (2 : F)

/-- `α = 0` at `z = 1`. -/
theorem alpha_at_one (q : Fˣ) : alphaOf q 1 = 0 := by
  simp [alphaOf]

end QOU.QBeta
