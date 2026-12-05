import Mathlib.Tactic

set_option autoImplicit false

/-!
# The electron's unit from its braid class (T12)

Issue #11264, bean `qou-b7w0`. Preregistration:
`docs/audits/2026-12-04-electron-unit-braid-class-preregistration.md`; results:
`docs/audits/2026-12-04-e0-pole-in-decay.md` §T12. Probe:
`computations/qbeta/e0_braid_class_unit_probe.py`.

`def:mass-identity` reads mass on braid classes through the framing-corrected trace
`(1+q²)ⁿ q^{−n−2w} tr = [2]ⁿ q^{−2w} tr`. Lift the trace to two variables `h`, `z` with framing
factor `a`, `a² z = z − h`, and `c = 1/(a z)`. Then:

1. `hopf_class_mass_indep`: the class mass of the Hopf link is the same from the 2-braid `σ₁²`,
   the 3-braid `σ₁σ₂σ₁ ~ σ₁²σ₂`, and the 4-braid with one negative stabilisation.
2. In convention D (`a = q⁻²`): `electron_mass_split`: `m_e = [4]/q³` is the sum of the rewrite
   part `(q⁴−1)(q²+1)/q⁴ = [2] a h` and the free part `(q²+1)²/q⁶ = [2] a/z`.
3. `rewrite_fraction_eq`: the rewrite fraction is `f = q²(q²−1)/(q⁴+1) = q(q−1)·u`,
   `u = q(q+1)/(q⁴+1)`; `rewrite_fraction_even`: `f` is even; `u_at_one`: `u(1) = 1`.

So E₀ = m_e/(q(q−1)) is `m_e/f` with `u` replaced by its value `1` at `q = 1`.
Reading (not derived): that `m_e/f`, the scale whose rewrite share is `m_e`, is the electron unit.

**Ground ring**: a field `K` for item 1; `ℚ` for items 2–3, away from the poles.
-/

namespace QOU.Observations.E0BraidClassUnit

/-- Class mass of the Hopf link is independent of the braid representative. -/
theorem hopf_class_mass_indep {K : Type*} [Field K] (a h z : K) (ha : a ≠ 0) (hz : z ≠ 0)
    (hrel : a ^ 2 * z = z - h) :
    let c := 1 / (a * z)
    a ^ 2 * c * (h * z + 1) = a ^ 3 * c ^ 2 * (h * z ^ 2 + z) ∧
    a ^ 2 * c * (h * z + 1) = a ^ 2 * c ^ 3 * ((z - h) * (h * z ^ 2 + z)) := by
  intro c
  constructor
  · simp only [c]; field_simp; try ring
  · simp only [c]; rw [← hrel]; field_simp; try ring

/-- The electron's ring mass `[4]/q³` splits into rewrite part `[2] a h = (q⁴−1)/q⁴` and free part
`[2] a/z = (q²+1)²/q⁶` (convention D, `a = q⁻²`, `h = q − q⁻¹`, `z = q³/(q²+1)`). -/
theorem electron_mass_split (x : ℚ) (hx : x ≠ 0) :
    (x ^ 6 + x ^ 4 + x ^ 2 + 1) / x ^ 6 = (x ^ 4 - 1) / x ^ 4 + (x ^ 2 + 1) ^ 2 / x ^ 6 := by
  field_simp
  ring

/-- The rewrite part is `[2]·a·h` and the free part `[2]·a/z` in convention D. -/
theorem split_parts (x : ℚ) (hx : x ≠ 0) :
    (x + x⁻¹) * (x ^ 2)⁻¹ * (x - x⁻¹) = (x ^ 4 - 1) / x ^ 4 ∧
    (x + x⁻¹) * (x ^ 2)⁻¹ / (x ^ 3 / (x ^ 2 + 1)) = (x ^ 2 + 1) ^ 2 / x ^ 6 := by
  have h2 : x ^ 2 + 1 ≠ 0 := by positivity
  constructor
  · field_simp; try ring
  · field_simp; try ring

/-- The rewrite fraction `f = m_rw/m_e` and its factorisation `f = q(q−1)·u`. -/
theorem rewrite_fraction_eq (x : ℚ) (hx : x ≠ 0) :
    ((x ^ 4 - 1) / x ^ 4) / ((x ^ 6 + x ^ 4 + x ^ 2 + 1) / x ^ 6)
      = x * (x - 1) * (x * (x + 1) / (x ^ 4 + 1)) := by
  have h2 : x ^ 2 + 1 ≠ 0 := by positivity
  have h4 : x ^ 4 + 1 ≠ 0 := by positivity
  have h6 : x ^ 6 + x ^ 4 + x ^ 2 + 1 ≠ 0 := by
    have : x ^ 6 + x ^ 4 + x ^ 2 + 1 = (x ^ 2 + 1) * (x ^ 4 + 1) := by ring
    rw [this]; exact mul_ne_zero h2 h4
  field_simp
  ring

/-- The rewrite fraction is even in `q` (θ-homogeneous). -/
theorem rewrite_fraction_even (x : ℚ) :
    (-x) ^ 2 * ((-x) ^ 2 - 1) / ((-x) ^ 4 + 1) = x ^ 2 * (x ^ 2 - 1) / (x ^ 4 + 1) := by ring

/-- `u(1) = 1`: E₀ is `m_e/f` with `u` replaced by its classical value. -/
theorem u_at_one : (1 : ℚ) * (1 + 1) / (1 ^ 4 + 1) = 1 := by norm_num

end QOU.Observations.E0BraidClassUnit

-- Ref: [leitner2026] mass-endomorphism/mass-identity (def:mass-identity)
