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

/-! Over any commutative ring `K` (the corpus reads `K = ℚ`); `y / w` is `y * Ring.inverse w`
and `w ≠ 0` reads `IsUnit w`. Over `ℚ`, `x² + 1` and `x⁴ + 1` are automatically units. -/

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- Class mass of the Hopf link is independent of the braid representative. -/
theorem hopf_class_mass_indep (a h z : K) (ha : IsUnit a) (hz : IsUnit z)
    (hrel : a ^ 2 * z = z - h) :
    let c := 1 * Ring.inverse (a * z)
    a ^ 2 * c * (h * z + 1) = a ^ 3 * c ^ 2 * (h * z ^ 2 + z) ∧
    a ^ 2 * c * (h * z + 1) = a ^ 2 * c ^ 3 * ((z - h) * (h * z ^ 2 + z)) := by
  intro c
  have ea := Ring.mul_inverse_cancel _ ha
  have ez := Ring.mul_inverse_cancel _ hz
  constructor
  · simp only [c, Ring.mul_inverse_rev]
    linear_combination (-a^2*h*(Ring.inverse a)*(Ring.inverse z)^2*z^2 - a^2*(Ring.inverse a)*(Ring.inverse z)^2*z - a*h*(Ring.inverse z)^2*z^2 +
        a*h*(Ring.inverse z)*z - a*(Ring.inverse z)^2*z + a*(Ring.inverse z)) * ea +
        (-a*h*(Ring.inverse z)*z - a*(Ring.inverse z)) * ez
  · simp only [c, Ring.mul_inverse_rev]
    rw [← hrel]
    linear_combination (-a^3*h*(Ring.inverse a)^2*(Ring.inverse z)^3*z^3 - a^3*(Ring.inverse a)^2*(Ring.inverse z)^3*z^2 - a^2*h*(Ring.inverse a)*(Ring.inverse z)^3*z^3 - a^2*(Ring.inverse a)*(Ring.inverse z)^3*z^2 - a*h*(Ring.inverse z)^3*z^3 +
        a*h*(Ring.inverse z)*z - a*(Ring.inverse z)^3*z^2 + a*(Ring.inverse z)) * ea +
        (-a*h*(Ring.inverse z)^2*z^2 - a*h*(Ring.inverse z)*z - a*(Ring.inverse z)^2*z - a*(Ring.inverse z)) * ez

/-- The electron's ring mass `[4]/q³` splits into rewrite part `[2] a h = (q⁴−1)/q⁴` and free part
`[2] a/z = (q²+1)²/q⁶` (convention D, `a = q⁻²`, `h = q − q⁻¹`, `z = q³/(q²+1)`). -/
theorem electron_mass_split (x : K) (hx : IsUnit x) :
    (x ^ 6 + x ^ 4 + x ^ 2 + 1) * Ring.inverse (x ^ 6) =
      (x ^ 4 - 1) * Ring.inverse (x ^ 4) + (x ^ 2 + 1) ^ 2 * Ring.inverse (x ^ 6) := by
  have ex := Ring.mul_inverse_cancel _ hx
  simp only [← Ring.inverse_pow]
  linear_combination ((Ring.inverse x)^5*x^5 - (Ring.inverse x)^5*x +
      (Ring.inverse x)^4*x^4 - (Ring.inverse x)^4) * ex

/-- The rewrite part is `[2]·a·h` and the free part `[2]·a/z` in convention D. -/
theorem split_parts (x : K) (hx : IsUnit x) (hA : IsUnit (x ^ 2 + 1)) :
    (x + Ring.inverse x) * Ring.inverse (x ^ 2) * (x - Ring.inverse x) =
        (x ^ 4 - 1) * Ring.inverse (x ^ 4) ∧
      (x + Ring.inverse x) * Ring.inverse (x ^ 2) *
          Ring.inverse (x ^ 3 * Ring.inverse (x ^ 2 + 1)) =
        (x ^ 2 + 1) ^ 2 * Ring.inverse (x ^ 6) := by
  have ex := Ring.mul_inverse_cancel _ hx
  have eA := Ring.mul_inverse_cancel _ hA
  have hi : Ring.inverse (x ^ 3 * Ring.inverse (x ^ 2 + 1)) = (x ^ 2 + 1) * Ring.inverse x ^ 3 :=
    inverse_eq_of_mul_eq_one <| by
      linear_combination ((Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*x^4 +
          (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*x^2 + (Ring.inverse x)*(Ring.inverse (x ^ 2 +
          1))*x^3 + (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*x + (Ring.inverse (x ^ 2 + 1))*x^2 +
          (Ring.inverse (x ^ 2 + 1))) * ex + (1) * eA
  rw [hi]
  simp only [← Ring.inverse_pow]
  constructor
  ·
    linear_combination (-(Ring.inverse x)^3*x^3 - (Ring.inverse x)^2*x^2) * ex
  ·
    linear_combination (-(Ring.inverse x)^5*x^3 - (Ring.inverse x)^5*x) * ex

/-- The rewrite fraction `f = m_rw/m_e` and its factorisation `f = q(q−1)·u`. -/
theorem rewrite_fraction_eq (x : K) (hx : IsUnit x) (hA : IsUnit (x ^ 2 + 1))
    (hB : IsUnit (x ^ 4 + 1)) :
    ((x ^ 4 - 1) * Ring.inverse (x ^ 4)) *
        Ring.inverse ((x ^ 6 + x ^ 4 + x ^ 2 + 1) * Ring.inverse (x ^ 6))
      = x * (x - 1) * (x * (x + 1) * Ring.inverse (x ^ 4 + 1)) := by
  have ex := Ring.mul_inverse_cancel _ hx
  have eA := Ring.mul_inverse_cancel _ hA
  have eB := Ring.mul_inverse_cancel _ hB
  have hi : Ring.inverse ((x ^ 6 + x ^ 4 + x ^ 2 + 1) * Ring.inverse (x ^ 6)) =
      x ^ 6 * Ring.inverse (x ^ 2 + 1) * Ring.inverse (x ^ 4 + 1) :=
    inverse_eq_of_mul_eq_one <| by
      rw [← Ring.inverse_pow]
      linear_combination ((Ring.inverse x)^5*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 +
          1))*x^11 + (Ring.inverse x)^5*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^9 +
          (Ring.inverse x)^5*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^7 +
          (Ring.inverse x)^5*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^5 +
          (Ring.inverse x)^4*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^10 +
          (Ring.inverse x)^4*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^8 +
          (Ring.inverse x)^4*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^6 +
          (Ring.inverse x)^4*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^4 +
          (Ring.inverse x)^3*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^9 +
          (Ring.inverse x)^3*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^7 +
          (Ring.inverse x)^3*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^5 +
          (Ring.inverse x)^3*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^3 +
          (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^8 +
          (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^6 +
          (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^4 +
          (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^2 +
          (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^7 +
          (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^5 +
          (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^3 +
          (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x +
          (Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^6 + (Ring.inverse (x ^ 2 +
          1))*(Ring.inverse (x ^ 4 + 1))*x^4 + (Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 +
          1))*x^2 + (Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))) * ex +
          ((Ring.inverse (x ^ 4 + 1))*x^4 + (Ring.inverse (x ^ 4 + 1))) * eA + (1) * eB
  rw [hi]
  simp only [← Ring.inverse_pow]
  linear_combination ((Ring.inverse x)^3*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 +
      1))*x^9 - (Ring.inverse x)^3*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^5 +
      (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 +
      1))*x^8 - (Ring.inverse x)^2*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^4 +
      (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 +
      1))*x^7 - (Ring.inverse x)*(Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^3 +
      (Ring.inverse (x ^ 2 + 1))*(Ring.inverse (x ^ 4 + 1))*x^6 - (Ring.inverse (x ^ 2 +
      1))*(Ring.inverse (x ^ 4 + 1))*x^2) * ex + ((Ring.inverse (x ^ 4 +
      1))*x^4 - (Ring.inverse (x ^ 4 + 1))*x^2) * eA

/-- The rewrite fraction is even in `q` (θ-homogeneous). -/
theorem rewrite_fraction_even (x : K) :
    (-x) ^ 2 * ((-x) ^ 2 - 1) * Ring.inverse ((-x) ^ 4 + 1) =
      x ^ 2 * (x ^ 2 - 1) * Ring.inverse (x ^ 4 + 1) := by
  rw [neg_sq, Even.neg_pow (by decide)]

/-- `u(1) = 1`: E₀ is `m_e/f` with `u` replaced by its classical value. -/
theorem u_at_one : (1 : ℚ) * (1 + 1) / (1 ^ 4 + 1) = 1 := by norm_num

end QOU.Observations.E0BraidClassUnit

-- Ref: [leitner2026] mass-endomorphism/mass-identity (def:mass-identity)
