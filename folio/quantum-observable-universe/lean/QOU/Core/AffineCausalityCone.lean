import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import MathlibExt.RingInversePos

/-!
# The affine causality cone and its boosts (bean `qou-2k68`, routes 2a and 2b)

`def:contact-affine-chart` gives the affine coordinate `Z = α_H / (ι_ξ α)` on the contact affine
chart of the projective line object, and the speed-of-light remark evaluates it on the
`q`-connection to `c_q = q⁻¹ / ℏ_q`. In homogeneous coordinates `[ω : u]` (Reeb component,
horizontal component) the chart is `Z = u / ω`, and the causality cone of the chart is
`|Z| < c` with null points `Z = ±c`.

This file derives the Lorentzian structure from those two null points alone, with no trace:

* `quadratic_with_cone_roots`: a binary quadratic form `A ω² + B ω u + C u²` vanishing at
  `[1 : c]` and `[1 : -c]` is `-C · (c² ω² - u²)`. So the cone fixes the form `coneForm`
  up to scale (route 2b's missing signature).
* `boostLin` and `coneForm_boostLin`: the linear maps `(ω, u) ↦ (ω + v u / c², u + v ω)`
  multiply `coneForm` by `1 - v²/c²`, so they preserve it projectively.
* `boost`, `boost_fix_pos`, `boost_fix_neg` and `boost_comp`: in the affine coordinate these maps
  are `Z ↦ (Z + v) / (1 + v Z / c²)`. They fix both null points and compose by relativistic
  velocity addition (route 2a: boosts as the projective stabiliser of the cone).
* `boost_preserves_cone`: over an ordered ring, `|Z| < c` and `|v| < c` imply `|boost Z| < c`.

The base is any commutative ring; `c` and the denominators are units, and a quotient `x / y` is
written `x * Ring.inverse y`.

What this does NOT give: the mass. The einbein elimination of `coneForm`
(`ReebWorldlineSignature.einbein_stationary_value`) produces `-m √(c² ω² - u²)` with `m` a free
parameter. A braid's inertial mass is therefore taken by definition to be its holonomy mass
(`CategoricalHamiltonianLegendre.braidInertialMass`); deriving it would need a traced Lagrangian
along a worldline shown to be boost-covariant in this sense.
-/

namespace QOU.Core.AffineCausalityCone

section Generic

variable {K : Type*} [CommRing K]

/-- The cone form `c² ω² - u²` on homogeneous coordinates `[ω : u]` of the affine chart. -/
def coneForm (c ω u : K) : K := c ^ 2 * ω ^ 2 - u ^ 2

/-- On the affine chart (`ω = 1`), the null points of the cone form are exactly `Z = ±c`.
In a ring with zero divisors there are more null points (`Z = 3`, `c = 1` in `ℤ/8`). -/
theorem coneForm_null_iff [NoZeroDivisors K] (c Z : K) :
    coneForm c 1 Z = 0 ↔ Z = c ∨ Z = -c := by
  rw [← sq_eq_sq_iff_eq_or_eq_neg, coneForm, one_pow, mul_one, sub_eq_zero, eq_comm]

/-- **The cone fixes the form.** If `A ω² + B ω u + C u²` vanishes at `[1 : c]` and `[1 : -c]`
(with `2` and `c` not zero divisors), it equals `-C · coneForm c ω u`. -/
theorem quadratic_with_cone_roots {A B C c : K} (h2 : (2 : K) ∈ nonZeroDivisors K)
    (hc : c ∈ nonZeroDivisors K)
    (hp : A + B * c + C * c ^ 2 = 0) (hm : A - B * c + C * c ^ 2 = 0) (ω u : K) :
    A * ω ^ 2 + B * ω * u + C * u ^ 2 = -C * coneForm c ω u := by
  have hB : B = 0 :=
    (mul_left_mem_nonZeroDivisors_eq_zero_iff (mul_mem h2 hc)).mp (by linear_combination hp - hm)
  have hA : A = -C * c ^ 2 := by linear_combination hp - c * hB
  unfold coneForm
  rw [hA, hB]
  ring

/-- The linear boost on homogeneous coordinates: `(ω, u) ↦ (ω + v u / c², u + v ω)`. -/
noncomputable def boostLin (c v ω u : K) : K × K :=
  (ω + v * u * Ring.inverse c ^ 2, u + v * ω)

/-- The linear boost multiplies the cone form by `1 - v²/c²`. -/
theorem coneForm_boostLin {c : K} (hc : IsUnit c) (v ω u : K) :
    coneForm c (boostLin c v ω u).1 (boostLin c v ω u).2 =
      (1 - v ^ 2 * Ring.inverse c ^ 2) * coneForm c ω u := by
  have e := Ring.mul_inverse_cancel _ hc
  unfold coneForm boostLin
  generalize Ring.inverse c = i at *
  linear_combination (2 * ω * v * u + v ^ 2 * u ^ 2 * i ^ 2 + v ^ 2 * ω ^ 2) * (c * i + 1) * e

/-- The boost in the affine coordinate: `Z ↦ (Z + v) / (1 + v Z / c²)`. -/
noncomputable def boost (c v Z : K) : K :=
  (Z + v) * Ring.inverse (1 + v * Z * Ring.inverse c ^ 2)

/-- The affine boost is the projective image of the linear boost at `ω = 1`. -/
theorem boost_eq_ratio (c v Z : K) :
    boost c v Z = (boostLin c v 1 Z).2 * Ring.inverse (boostLin c v 1 Z).1 := by
  simp [boost, boostLin]

/-- Clearing `c²` from the denominator of a boost or of a velocity sum. -/
theorem inverse_one_add {c : K} (hc : IsUnit c) (x : K) :
    Ring.inverse (1 + x * Ring.inverse c ^ 2) = c ^ 2 * Ring.inverse (c ^ 2 + x) := by
  have e := Ring.mul_inverse_cancel _ (hc.pow 2)
  have h : c ^ 2 + x = c ^ 2 * (1 + x * Ring.inverse c ^ 2) := by
    rw [Ring.inverse_pow]; linear_combination -x * e
  rw [h, Ring.mul_inverse_rev]
  linear_combination -Ring.inverse (1 + x * Ring.inverse c ^ 2) * e

/-- Cleared-denominator form: `boost c v Z = c² (Z + v) / (c² + v Z)` (for `c` a unit; both sides
are `0` when the denominator is not a unit). -/
theorem boost_eq {c : K} (hc : IsUnit c) (v Z : K) :
    boost c v Z = c ^ 2 * (Z + v) * Ring.inverse (c ^ 2 + v * Z) := by
  rw [boost, inverse_one_add hc]
  ring

/-- The boost fixes the null point `+c` (when `c + v` is a unit). -/
theorem boost_fix_pos {c v : K} (hc : IsUnit c) (hd : IsUnit (c + v)) : boost c v c = c := by
  have h : c ^ 2 + v * c = c * (c + v) := by ring
  rw [boost_eq hc, h, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (hc.mul hd)]
  ring

/-- The boost fixes the null point `-c` (when `c - v` is a unit). -/
theorem boost_fix_neg {c v : K} (hc : IsUnit c) (hd : IsUnit (c - v)) :
    boost c v (-c) = -c := by
  have h : c ^ 2 + v * -c = c * (c - v) := by ring
  rw [boost_eq hc, h, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (hc.mul hd)]
  ring

/-- Relativistic velocity addition. -/
noncomputable def vadd (c v w : K) : K := (v + w) * Ring.inverse (1 + v * w * Ring.inverse c ^ 2)

/-- **Boosts compose by velocity addition**, where the cleared denominators
`c² + w Z` and `c² + v w` are units. -/
theorem boost_comp {c v w Z : K} (hc : IsUnit c) (h1 : IsUnit (c ^ 2 + w * Z))
    (h2 : IsUnit (c ^ 2 + v * w)) :
    boost c v (boost c w Z) = boost c (vadd c v w) Z := by
  have hv : vadd c v w = c ^ 2 * (v + w) * Ring.inverse (c ^ 2 + v * w) := by
    rw [vadd, inverse_one_add hc]
    ring
  rw [boost_eq hc, boost_eq hc, boost_eq hc, hv]
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  have i1 : Ring.inverse (Ring.inverse (c ^ 2 + w * Z)) = c ^ 2 + w * Z := by
    obtain ⟨u, hu⟩ := h1
    rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have i2 : Ring.inverse (Ring.inverse (c ^ 2 + v * w)) = c ^ 2 + v * w := by
    obtain ⟨u, hu⟩ := h2
    rw [← hu, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  -- both denominators are `c² (c² + v w + (v + w) Z)` over a unit
  have d1 : c ^ 2 + v * (c ^ 2 * (Z + w) * Ring.inverse (c ^ 2 + w * Z)) =
      c ^ 2 * (c ^ 2 + v * w + (v + w) * Z) * Ring.inverse (c ^ 2 + w * Z) := by
    linear_combination -c ^ 2 * e1
  have d2 : c ^ 2 + c ^ 2 * (v + w) * Ring.inverse (c ^ 2 + v * w) * Z =
      c ^ 2 * (c ^ 2 + v * w + (v + w) * Z) * Ring.inverse (c ^ 2 + v * w) := by
    linear_combination -c ^ 2 * e2
  rw [d1, d2, Ring.mul_inverse_rev _ (Ring.inverse (c ^ 2 + w * Z)),
    Ring.mul_inverse_rev _ (Ring.inverse (c ^ 2 + v * w)), i1, i2]
  linear_combination c ^ 2 * Ring.inverse (c ^ 2 * (c ^ 2 + v * w + (v + w) * Z)) *
    (c ^ 2 * (Z + w) * e1 - c ^ 2 * (v + w) * e2)

end Generic

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Boosts preserve the causality cone.** If `c` is a unit, `|Z| < c` and `|v| < c` and `c² + v Z` is a unit, then
`|boost c v Z| < c`. -/
theorem boost_preserves_cone {c v Z : K} (hu : IsUnit c) (hd : IsUnit (c ^ 2 + v * Z))
    (hZ : |Z| < c) (hv : |v| < c) : |boost c v Z| < c := by
  obtain ⟨hZl, hZr⟩ := abs_lt.mp hZ
  obtain ⟨hvl, hvr⟩ := abs_lt.mp hv
  have hc : 0 < c := (abs_nonneg Z).trans_lt hZ
  have p1 : 0 < (c - Z) * (c - v) := mul_pos (by linarith) (by linarith)
  have p2 : 0 < (c + Z) * (c + v) := mul_pos (by linarith) (by linarith)
  have hden : 0 < c ^ 2 + v * Z := by nlinarith
  have hi := MathlibExt.RingInversePos.ringInverse_pos hden hd
  have e := Ring.mul_inverse_cancel _ hd
  rw [boost_eq hu, abs_lt]
  constructor
  · have h := mul_pos (mul_pos hc p2) hi
    have h' : c * ((c + Z) * (c + v)) * Ring.inverse (c ^ 2 + v * Z) =
        c ^ 2 * (Z + v) * Ring.inverse (c ^ 2 + v * Z) + c := by linear_combination c * e
    linarith
  · have h := mul_pos (mul_pos hc p1) hi
    have h' : c * ((c - Z) * (c - v)) * Ring.inverse (c ^ 2 + v * Z) =
        c - c ^ 2 * (Z + v) * Ring.inverse (c ^ 2 + v * Z) := by linear_combination c * e
    linarith

end Ordered

end QOU.Core.AffineCausalityCone
