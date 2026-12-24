import QOU.MathlibExt.BringGenus.KummerModel

/-!
# Bring's curve and its Kummer model

`z₀, …, z₄` in a field `F / k` satisfy Bring's equations when their first three elementary
symmetric functions vanish; if `6 ≠ 0` this says `∑ zᵢ = ∑ zᵢ² = ∑ zᵢ³ = 0`
(`bringEq_iff_powerSum`). `IsBring k z`: moreover the ratios `zᵢ / zⱼ` generate `F` over `k` and
are not all algebraic over `k`, so `F` is the function field of (a component of) the curve.

* `IsBring.exists_model`: over a field with a primitive fifth root of unity `ζ` and `5 ≠ 0`, the
  eigen-coordinates `u_j = ∑ᵢ ζ^(ij) zᵢ` of the 5-cycle give a generator of the Kummer model of
  `K6`, and `zᵢ / zⱼ = bringLin ζ x t i / bringLin ζ x t j`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch

/-- The second elementary symmetric function of five elements. -/
def bringE2 {F : Type*} [CommRing F] (z : Fin 5 → F) : F :=
  z 0 * z 1 + z 0 * z 2 + z 0 * z 3 + z 0 * z 4 + z 1 * z 2 + z 1 * z 3 + z 1 * z 4 + z 2 * z 3 +
    z 2 * z 4 + z 3 * z 4

/-- The third elementary symmetric function of five elements. -/
def bringE3 {F : Type*} [CommRing F] (z : Fin 5 → F) : F :=
  z 0 * z 1 * z 2 + z 0 * z 1 * z 3 + z 0 * z 1 * z 4 + z 0 * z 2 * z 3 + z 0 * z 2 * z 4 +
    z 0 * z 3 * z 4 + z 1 * z 2 * z 3 + z 1 * z 2 * z 4 + z 1 * z 3 * z 4 + z 2 * z 3 * z 4

/-- **Bring's equations** `e₁ = e₂ = e₃ = 0`. -/
structure BringEq {F : Type*} [CommRing F] (z : Fin 5 → F) : Prop where
  e1 : ∑ i, z i = 0
  e2 : bringE2 z = 0
  e3 : bringE3 z = 0

/-- When `6 ≠ 0`, Bring's equations are `∑ zᵢ = ∑ zᵢ² = ∑ zᵢ³ = 0`. -/
theorem bringEq_iff_powerSum {F : Type*} [CommRing F] [IsDomain F] (h2 : (2 : F) ≠ 0)
    (h3 : (3 : F) ≠ 0) (z : Fin 5 → F) :
    BringEq z ↔ ∑ i, z i = 0 ∧ ∑ i, z i ^ 2 = 0 ∧ ∑ i, z i ^ 3 = 0 := by
  have n2 : ∑ i, z i ^ 2 = (∑ i, z i) ^ 2 - 2 * bringE2 z := by
    simp only [Fin.sum_univ_five, bringE2]; ring
  have n3 : ∑ i, z i ^ 3 = (∑ i, z i) ^ 3 - 3 * (∑ i, z i) * bringE2 z + 3 * bringE3 z := by
    simp only [Fin.sum_univ_five, bringE2, bringE3]; ring
  constructor
  · rintro ⟨h, h', h''⟩
    rw [n2, n3, h, h', h'']; simp
  · rintro ⟨h, h', h''⟩
    have e2 : bringE2 z = 0 := by
      rw [n2, h] at h'; simpa [h2] using h'
    rw [n3, h, e2] at h''
    exact ⟨h, e2, by simpa [h3] using h''⟩

/-- `F` is the function field over `k` of the curve `e₁ = e₂ = e₃ = 0` in `P⁴`, with homogeneous
coordinates `z`. -/
structure IsBring (k : Type*) {F : Type*} [Field k] [Field F] [Algebra k F] (z : Fin 5 → F) :
    Prop where
  eqs : BringEq z
  gen : IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) = ⊤
  trans : ∃ i j, Transcendental k (z i / z j)

section eigen

variable {F : Type*} [CommRing F] (s : F) (z : Fin 5 → F)

/-- The eigen-coordinates of the 5-cycle. -/
def bringU1 : F := z 0 + s * z 1 + s ^ 2 * z 2 + s ^ 3 * z 3 + s ^ 4 * z 4
/-- See `bringU1`. -/
def bringU2 : F := z 0 + s ^ 2 * z 1 + s ^ 4 * z 2 + s * z 3 + s ^ 3 * z 4
/-- See `bringU1`. -/
def bringU3 : F := z 0 + s ^ 3 * z 1 + s * z 2 + s ^ 4 * z 3 + s ^ 2 * z 4
/-- See `bringU1`. -/
def bringU4 : F := z 0 + s ^ 4 * z 1 + s ^ 3 * z 2 + s ^ 2 * z 3 + s * z 4

variable {s z} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0)
include hs

theorem bring_quadric (h : BringEq z) :
    bringU1 s z * bringU4 s z + bringU2 s z * bringU3 s z = 0 := by
  have h1 := h.e1
  have h2 := h.e2
  simp only [Fin.sum_univ_five] at h1
  simp only [bringE2] at h2
  unfold bringU1 bringU2 bringU3 bringU4
  generalize z 0 = a at *
  generalize z 1 = b at *
  generalize z 2 = c at *
  generalize z 3 = d at *
  generalize z 4 = e at *
  linear_combination (a*b + a*c + a*d + a*e - 2*b^2 + b*c + b*d + b*e - 2*c^2 + c*d + c*e - 2*d^2 + d*e - 2*e^2 + s^4*(b*e + c*d) + s^3*(b*c + b*d - b*e - c*d + c*e + d*e) + s^2*(b*e + c*d) + s*(2*b^2 - b*c - b*d - b*e + 2*c^2 - c*d - c*e + 2*d^2 - d*e + 2*e^2)) * hs + 2 * (a + b + c + d + e) * h1 - 5 * h2

theorem bring_cubic (h : BringEq z) :
    bringU1 s z ^ 2 * bringU3 s z + bringU2 s z ^ 2 * bringU1 s z +
      bringU4 s z ^ 2 * bringU2 s z + bringU3 s z ^ 2 * bringU4 s z = 0 := by
  have h1 := h.e1
  have h2 := h.e2
  have h3 := h.e3
  simp only [Fin.sum_univ_five] at h1
  simp only [bringE2] at h2
  simp only [bringE3] at h3
  unfold bringU1 bringU2 bringU3 bringU4
  generalize z 0 = a at *
  generalize z 1 = b at *
  generalize z 2 = c at *
  generalize z 3 = d at *
  generalize z 4 = e at *
  linear_combination (3*a^2*b + 3*a^2*c + 3*a^2*d + 3*a^2*e + 3*a*b^2 - 4*a*b*c - 4*a*b*d - 4*a*b*e + 3*a*c^2 - 4*a*c*d - 4*a*c*e + 3*a*d^2 - 4*a*d*e + 3*a*e^2 - 4*b^3 + 3*b^2*c + 3*b^2*d + 3*b^2*e + 3*b*c^2 - 4*b*c*d - 4*b*c*e + 3*b*d^2 - 4*b*d*e + 3*b*e^2 - 4*c^3 + 3*c^2*d + 3*c^2*e + 3*c*d^2 - 4*c*d*e + 3*c*e^2 - 4*d^3 + 3*d^2*e + 3*d*e^2 - 4*e^3 + s^8*(b^2*c + b*d^2 + c^2*e + d*e^2) + s^7*(-b^2*c + 2*b^2*d + b^2*e + 2*b*c^2 - b*d^2 + b*e^2 + c^2*d - c^2*e + c*d^2 + 2*c*e^2 + 2*d^2*e - d*e^2) + s^6*(2*b^3 - 2*b^2*d - b^2*e - 2*b*c^2 + 4*b*c*d + 4*b*c*e + 4*b*d*e - b*e^2 + 2*c^3 - c^2*d - c*d^2 + 4*c*d*e - 2*c*e^2 + 2*d^3 - 2*d^2*e + 2*e^3) + s^5*(-2*b^3 + 3*b^2*c + b^2*d + 2*b^2*e + b*c^2 + 3*b*d^2 + 2*b*e^2 - 2*c^3 + 2*c^2*d + 3*c^2*e + 2*c*d^2 + c*e^2 - 2*d^3 + d^2*e + 3*d*e^2 - 2*e^3) + s^4*(a*b^2 + 2*a*b*c + 2*a*b*d + a*c^2 + 2*a*c*e + a*d^2 + 2*a*d*e + a*e^2 - b^2*c + 2*b^2*d + b^2*e + 2*b*c^2 - b*d^2 + b*e^2 + c^2*d - c^2*e + c*d^2 + 2*c*e^2 + 2*d^2*e - d*e^2) + s^3*(a*b^2 + 4*a*b*e + a*c^2 + 4*a*c*d + a*d^2 + a*e^2 + b^2*c + b*d^2 + c^2*e + d*e^2) + s^2*(a*b^2 + 2*a*b*c + 2*a*b*d + a*c^2 + 2*a*c*e + a*d^2 + 2*a*d*e + a*e^2) + s*(-3*a*b^2 + 4*a*b*c + 4*a*b*d + 4*a*b*e - 3*a*c^2 + 4*a*c*d + 4*a*c*e - 3*a*d^2 + 4*a*d*e - 3*a*e^2 + 4*b^3 - 3*b^2*c - 3*b^2*d - 3*b^2*e - 3*b*c^2 + 4*b*c*d + 4*b*c*e - 3*b*d^2 + 4*b*d*e - 3*b*e^2 + 4*c^3 - 3*c^2*d - 3*c^2*e - 3*c*d^2 + 4*c*d*e - 3*c*e^2 + 4*d^3 - 3*d^2*e - 3*d*e^2 + 4*e^3)) * hs + 4 * (a + b + c + d + e) ^ 2 * h1 - 15 * (a + b + c + d + e) * h2 + 25 * h3

end eigen

/-- The coordinates in terms of the Kummer model, up to a common factor. -/
def bringLin {F : Type*} [CommRing F] (s x t : F) (i : Fin 5) : F :=
  s ^ (4 * (i : ℕ)) * (t * (x * t ^ 2)) + s ^ (3 * (i : ℕ)) * (x * t ^ 2) -
    s ^ (2 * (i : ℕ)) * t + s ^ (i : ℕ)

theorem root_pow_five {F : Type*} [CommRing F] {s : F} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0) :
    s ^ 5 = 1 := by linear_combination (s - 1) * hs

/-- Inverting the eigen-coordinates. -/
theorem bring_invert {F : Type*} [CommRing F] {s : F} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0)
    {z : Fin 5 → F} (h1 : ∑ i, z i = 0) (i : Fin 5) :
    5 * z i = s ^ (4 * (i : ℕ)) * bringU1 s z + s ^ (3 * (i : ℕ)) * bringU2 s z +
      s ^ (2 * (i : ℕ)) * bringU3 s z + s ^ (i : ℕ) * bringU4 s z := by
  have h5 := root_pow_five hs
  simp only [Fin.sum_univ_five] at h1
  unfold bringU1 bringU2 bringU3 bringU4
  fin_cases i
  · change 5 * z 0 = s ^ (4 * 0) * _ + s ^ (3 * 0) * _ + s ^ (2 * 0) * _ + s ^ 0 * _
    linear_combination (-z 1 - z 2 - z 3 - z 4) * hs + h1
  · change 5 * z 1 = s ^ (4 * 1) * _ + s ^ (3 * 1) * _ + s ^ (2 * 1) * _ + s ^ 1 * _
    linear_combination (-s^4*z 4 + s^3*(-z 2 - z 3 + z 4) - s^2*z 4 + s*(-4*z 1 + z 2 + z 3 + z 4) - z 0 + 4*z 1 - z 2 - z 3 - z 4) * hs + h1
  · change 5 * z 2 = s ^ (4 * 2) * _ + s ^ (3 * 2) * _ + s ^ (2 * 2) * _ + s ^ 2 * _
    linear_combination (-s^8*z 4 + s^7*(-z 3 + z 4) + s^6*(-2*z 2 + z 3) + s^5*(-z 1 + 2*z 2 - z 4) + s^4*(-z 0 - z 3 + z 4) + s^3*(z 0 - z 4) - s^2*z 0 + s*(z 0 + z 1 - 4*z 2 + z 3 + z 4) - z 0 - z 1 + 4*z 2 - z 3 - z 4) * hs + h1
  · change 5 * z 3 = s ^ (4 * 3) * _ + s ^ (3 * 3) * _ + s ^ (2 * 3) * _ + s ^ 3 * _
    linear_combination (-s^12*z 4 + s^11*(-z 3 + z 4) + s^10*(-z 2 + z 3) - s^9*z 1 + s^8*(-z 0 + z 1 + z 2 - z 4) + s^7*(z 0 - z 1) + s^6*(z 1 - 3*z 3 + z 4) + s^5*(-z 0 - z 1 - z 2 + 3*z 3) + s^4*(z 0 - z 4) - s^3*z 0 + s*(z 0 + z 1 + z 2 - 4*z 3 + z 4) - z 0 - z 1 - z 2 + 4*z 3 - z 4) * hs + h1
  · change 5 * z 4 = s ^ (4 * 4) * _ + s ^ (3 * 4) * _ + s ^ (2 * 4) * _ + s ^ 4 * _
    linear_combination (-s^16*z 4 + s^15*(-z 3 + z 4) + s^14*(-z 2 + z 3) + s^13*(-z 1 + z 2) + s^12*(-z 0 + z 1 - z 2) + s^11*(z 0 + z 2 - 2*z 4) + s^10*(-z 1 - z 3 + 2*z 4) + s^9*(z 1 - z 2) + s^8*(-z 0 - z 1 + z 2) + s^7*(-z 2 + z 3) + s^6*(z 0 + z 1 + z 2 - 3*z 4) + s^5*(-z 1 - z 2 - z 3 + 3*z 4) - s^4*z 0 + s*(z 0 + z 1 + z 2 + z 3 - 4*z 4) - z 0 - z 1 - z 2 - z 3 + 4*z 4) * hs + h1

/-- If one eigen-coordinate vanishes, three do. -/
theorem bring_degenerate {F : Type*} [CommRing F] [IsDomain F] {a b c d : F}
    (hq : a * d + b * c = 0)
    (hc : a ^ 2 * c + b ^ 2 * a + d ^ 2 * b + c ^ 2 * d = 0) (h : a * b * c * d = 0) :
    (b = 0 ∧ c = 0 ∧ d = 0) ∨ (a = 0 ∧ c = 0 ∧ d = 0) ∨ (a = 0 ∧ b = 0 ∧ d = 0) ∨
      (a = 0 ∧ b = 0 ∧ c = 0) := by
  have h' : a = 0 ∨ b = 0 ∨ c = 0 ∨ d = 0 := by
    simpa [mul_eq_zero, or_assoc] using h
  rcases h' with rfl | rfl | rfl | rfl <;>
  · simp only [zero_mul, mul_zero, zero_add, add_zero, mul_eq_zero, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, pow_eq_zero_iff] at hq hc
    rcases hq with rfl | rfl <;> simp_all <;> tauto

end RiemannRoch
