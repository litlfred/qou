import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q

Refine each facet of the chiral q-tetrahedron (side conductances `c₁₂ = c₀₃ = 1`, `c₁₃ = c₀₂ = q`,
`c₀₁ = c₂₃ = q⁻¹`) at its orthocentre `H_f` (the Kennelly q-barycentre) and flip the six old edges. The new
mesh has six centre–centre edges `H_f H_g` and twelve vertex–centre legs `v H_f`.

Every facet is the acute triangle whose angle opposite a side of conductance `c` has `cot = c / r`,
`r² = q + 1 + q⁻¹`, scaled to circumdiameter `1`. Write `q = p²`, `n = √(p⁴ + p² + 1)`,
`m = √((p² + 1)(p⁴ + 1))`; then `1 / r = p / n` and the three sines are `n / m`, `n p / m`, `n / (p² + 1)`.

**Input taken as classical, not formalised here.** In a triangle with circumdiameter `1`, `|v H| = cos V`, and the
segment `v H` makes the angle `π/2 − W` with the side `v w`. Unfolding the two facets on the hinge `v w`, the
triangle `(v, H_f, H_g)` therefore has apex angle `π − W_f − W_g` at `v`, whose cotangent is `apexCot`, and the
cotangent of its angle at `H_g` is `legCot`, written through cotangents `t` and sines `s` of the facet angles
(`cos = t · s`, valid because the facets are acute). A cotangent weight is half the sum of the two cotangents
opposite an edge.

**Statements.** Each of the eighteen weights equals `r⁻¹` times a positive monomial: the centre–centre edge
replacing an old edge of conductance `c` has weight `c / r`, and each leg has weight `1/r`, `q²/r` or `q⁻²/r`
(written with `p`). Hence every weight is positive for every `q > 0` (`all_weights_pos`): the flipped mesh is
intrinsically Delaunay (Bobenko–Springborn 2007, Prop. 17). Computation and 60-digit cross-check:
`computations/probes/facet-q-spiral/sqrt3_exact_weights.py`. Issue #11170, bean `qou-fvb0`.
-/

namespace MathlibExt.Electrical.FacetSqrt3Flip

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Cotangent of the angle at `v` of the flip triangle `(v, H_f, H_g)`: the apex angle is `π − W_f − W_g`. -/
def apexCot (twf twg : K) : K := (1 - twf * twg) / (twf + twg)

/-- Cotangent of the angle at `H_g` of the flip triangle `(v, H_f, H_g)`, from the facet cotangents `t` and sines
`s` of the angles at `v` and `w` in the facets `f` and `g`. -/
def legCot (tvf svf twf swf tvg svg twg swg : K) : K :=
  (twf * twg - 1) / (twf + twg) + tvg * svg / (tvf * svf * swf * swg * (twf + twg))

/-- Leg weight of `v H_f`, (v, f) = (0, (0, 1, 2)). -/
theorem leg_0_0_1_2 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1))) / 2 = p/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : -n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1 = 0 := by
    linear_combination (-p^2 - 1) * hn2 + (0) * hm2
  have e : (legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1))) / 2 - p/n = (-n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1) / (2*n*p*(p^2 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (0, (0, 1, 3)). -/
theorem leg_0_0_1_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m)) / 2 = 1/(n*p^3) := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2 = 0 := by
    linear_combination (-2*p^6 - p^4 - p^2) * hn2 + (p^4 + p^2 + 2) * hm2
  have e : (legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m)) / 2 - 1/(n*p^3) = (m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2) / (2*n*p^3*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (1, (0, 1, 2)). -/
theorem leg_1_0_1_2 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m)) / 2 = 1/(n*p^3) := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2 = 0 := by
    linear_combination (-2*p^6 - p^4 - p^2) * hn2 + (p^4 + p^2 + 2) * hm2
  have e : (legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m)) / 2 - 1/(n*p^3) = (m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2) / (2*n*p^3*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (1, (0, 1, 3)). -/
theorem leg_1_0_1_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1))) / 2 = p/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : -n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1 = 0 := by
    linear_combination (-p^2 - 1) * hn2 + (0) * hm2
  have e : (legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1))) / 2 - p/n = (-n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1) / (2*n*p*(p^2 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (0, (0, 2, 3)). -/
theorem leg_0_0_2_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m)) / 2 = p^5/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : 2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p = 0 := by
    linear_combination (-p^5 - p^3 - 2*p) * hn2 + (2*p^5 + p^3 + p) * hm2
  have e : (legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m)) / 2 - p^5/n = (2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p) / (2*n*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (2, (0, 1, 2)). -/
theorem leg_2_0_1_2 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m)) / 2 = p^5/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : 2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p = 0 := by
    linear_combination (-p^5 - p^3 - 2*p) * hn2 + (2*p^5 + p^3 + p) * hm2
  have e : (legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m)) / 2 - p^5/n = (2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p) / (2*n*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (2, (0, 2, 3)). -/
theorem leg_2_0_2_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1))) / 2 = p/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : -n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1 = 0 := by
    linear_combination (-p^2 - 1) * hn2 + (0) * hm2
  have e : (legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1))) / 2 - p/n = (-n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1) / (2*n*p*(p^2 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (1, (1, 2, 3)). -/
theorem leg_1_1_2_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m)) / 2 = p^5/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : 2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p = 0 := by
    linear_combination (-p^5 - p^3 - 2*p) * hn2 + (2*p^5 + p^3 + p) * hm2
  have e : (legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m)) / 2 - p^5/n = (2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p) / (2*n*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (2, (1, 2, 3)). -/
theorem leg_2_1_2_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m)) / 2 = 1/(n*p^3) := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2 = 0 := by
    linear_combination (-2*p^6 - p^4 - p^2) * hn2 + (p^4 + p^2 + 2) * hm2
  have e : (legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m)) / 2 - 1/(n*p^3) = (m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2) / (2*n*p^3*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (3, (0, 1, 3)). -/
theorem leg_3_0_1_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m)) / 2 = p^5/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : 2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p = 0 := by
    linear_combination (-p^5 - p^3 - 2*p) * hn2 + (2*p^5 + p^3 + p) * hm2
  have e : (legCot (1/(n*p)) (n*p/m) (p^3/n) (n/m) (p^3/n) (n/m) (1/(n*p)) (n*p/m) + legCot (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m)) / 2 - p^5/n = (2*m^2*p^5 + m^2*p^3 + m^2*p - n^2*p^5 - n^2*p^3 - 2*n^2*p - 2*p^11 - 2*p^9 - 2*p^7 + p^3 + p) / (2*n*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (3, (0, 2, 3)). -/
theorem leg_3_0_2_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m)) / 2 = 1/(n*p^3) := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2 = 0 := by
    linear_combination (-2*p^6 - p^4 - p^2) * hn2 + (p^4 + p^2 + 2) * hm2
  have e : (legCot (p^3/n) (n/m) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p^3/n) (n/m) + legCot (p^3/n) (n/m) (p/n) (n/(p^2 + 1)) (p/n) (n/(p^2 + 1)) (p^3/n) (n/m)) / 2 - 1/(n*p^3) = (m^2*p^4 + m^2*p^2 + 2*m^2 - 2*n^2*p^6 - n^2*p^4 - n^2*p^2 + p^10 + p^8 - 2*p^4 - 2*p^2 - 2) / (2*n*p^3*(p^2 + 1)*(p^4 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Leg weight of `v H_f`, (v, f) = (3, (1, 2, 3)). -/
theorem leg_3_1_2_3 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1))) / 2 = p/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : -n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1 = 0 := by
    linear_combination (-p^2 - 1) * hn2 + (0) * hm2
  have e : (legCot (p/n) (n/(p^2 + 1)) (1/(n*p)) (n*p/m) (1/(n*p)) (n*p/m) (p/n) (n/(p^2 + 1)) + legCot (p/n) (n/(p^2 + 1)) (p^3/n) (n/m) (p^3/n) (n/m) (p/n) (n/(p^2 + 1))) / 2 - p/n = (-n^2*p^2 - n^2 + p^6 + 2*p^4 + 2*p^2 + 1) / (2*n*p*(p^2 + 1)) := by
    unfold legCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 2), (0, 1, 3)); it replaces the old edge (2, 3). -/
theorem centre_012_013 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (apexCot (p^3/n) (p/n) + apexCot (p/n) (p^3/n)) / 2 = 1/(n*p) := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : n^2 - p^4 - p^2 - 1 = 0 := by
    linear_combination (1) * hn2 + (0) * hm2
  have e : (apexCot (p^3/n) (p/n) + apexCot (p/n) (p^3/n)) / 2 - 1/(n*p) = (n^2 - p^4 - p^2 - 1) / (n*p*(p^2 + 1)) := by
    unfold apexCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 2), (0, 2, 3)); it replaces the old edge (1, 3). -/
theorem centre_012_023 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (apexCot (1/(n*p)) (p/n) + apexCot (p/n) (1/(n*p))) / 2 = p^3/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : n^2*p - p^5 - p^3 - p = 0 := by
    linear_combination (p) * hn2 + (0) * hm2
  have e : (apexCot (1/(n*p)) (p/n) + apexCot (p/n) (1/(n*p))) / 2 - p^3/n = (n^2*p - p^5 - p^3 - p) / (n*(p^2 + 1)) := by
    unfold apexCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 2), (1, 2, 3)); it replaces the old edge (0, 3). -/
theorem centre_012_123 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (apexCot (1/(n*p)) (p^3/n) + apexCot (p^3/n) (1/(n*p))) / 2 = p/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : n^2*p - p^5 - p^3 - p = 0 := by
    linear_combination (p) * hn2 + (0) * hm2
  have e : (apexCot (1/(n*p)) (p^3/n) + apexCot (p^3/n) (1/(n*p))) / 2 - p/n = (n^2*p - p^5 - p^3 - p) / (n*(p^4 + 1)) := by
    unfold apexCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 3), (0, 2, 3)); it replaces the old edge (1, 2). -/
theorem centre_013_023 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (apexCot (1/(n*p)) (p^3/n) + apexCot (p^3/n) (1/(n*p))) / 2 = p/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : n^2*p - p^5 - p^3 - p = 0 := by
    linear_combination (p) * hn2 + (0) * hm2
  have e : (apexCot (1/(n*p)) (p^3/n) + apexCot (p^3/n) (1/(n*p))) / 2 - p/n = (n^2*p - p^5 - p^3 - p) / (n*(p^4 + 1)) := by
    unfold apexCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 3), (1, 2, 3)); it replaces the old edge (0, 2). -/
theorem centre_013_123 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (apexCot (1/(n*p)) (p/n) + apexCot (p/n) (1/(n*p))) / 2 = p^3/n := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : n^2*p - p^5 - p^3 - p = 0 := by
    linear_combination (p) * hn2 + (0) * hm2
  have e : (apexCot (1/(n*p)) (p/n) + apexCot (p/n) (1/(n*p))) / 2 - p^3/n = (n^2*p - p^5 - p^3 - p) / (n*(p^2 + 1)) := by
    unfold apexCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 2, 3), (1, 2, 3)); it replaces the old edge (0, 1). -/
theorem centre_023_123 (p n m : K) (hp : 0 < p) (hn : 0 < n) (hm : 0 < m)
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (apexCot (p^3/n) (p/n) + apexCot (p/n) (p^3/n)) / 2 = 1/(n*p) := by
  have hp0 : p ≠ 0 := hp.ne'
  have hn0 : n ≠ 0 := hn.ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h1 : p ^ 2 + 1 ≠ 0 := by positivity
  have h2 : p ^ 4 + 1 ≠ 0 := by positivity
  have key : n^2 - p^4 - p^2 - 1 = 0 := by
    linear_combination (1) * hn2 + (0) * hm2
  have e : (apexCot (p^3/n) (p/n) + apexCot (p/n) (p^3/n)) / 2 - 1/(n*p) = (n^2 - p^4 - p^2 - 1) / (n*p*(p^2 + 1)) := by
    unfold apexCot
    field_simp
    ring
  rw [key, zero_div, sub_eq_zero] at e
  exact e

/-- Every weight of the flipped mesh is `r⁻¹` times a positive monomial, so all eighteen are positive for every
`q = p² > 0`: the five values that occur are `p / n`, `p³ / n`, `1 / (p n)`, `p⁵ / n` and `1 / (p³ n)`. -/
theorem all_weights_pos (p n : K) (hp : 0 < p) (hn : 0 < n) :
    0 < p / n ∧ 0 < p ^ 3 / n ∧ 0 < 1 / (n * p) ∧ 0 < p ^ 5 / n ∧ 0 < 1 / (n * p ^ 3) := by
  exact ⟨div_pos hp hn, div_pos (pow_pos hp 3) hn, one_div_pos.mpr (mul_pos hn hp),
    div_pos (pow_pos hp 5) hn, one_div_pos.mpr (mul_pos hn (pow_pos hp 3))⟩

end MathlibExt.Electrical.FacetSqrt3Flip
