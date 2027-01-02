import QOU.Nuclear.BohrWheelerSpheroidShapeFactors

/-!
# The hexadecapole cost of a deformed drop, to second order

`BohrWheelerSpheroidShapeFactors` proves the quadrupole case. This file does the same for the next even shape,

  `r(x) = R₀ (1 + c b² + b P(x))`,  `P(x) = 35 x⁴ − 30 x² + 3  (= 8 P₄(x))`,

so that `α₄ = 8 b`. Over a commutative ring, with no fractions:

* **volume** is kept to second order iff `9 c + 64 = 0` (`volume_b2_eq_zero_iff`);
* **surface:** then `S = S₀ (1 + 64 b²) = S₀ (1 + α₄²)` (`surface_shape_factor`);
* **Coulomb:** with the cited decomposition into a ball and an `l = 4` surface layer (`coulombJet45`),
  `E_C = E_C₀ (1 − (320/27) b²) = E_C₀ (1 − (5/27) α₄²)` (`coulomb_shape_factor`);
* **cost:** `27 ΔE = (27 E_s − 5 E_C) α₄²` (`deformation_energy_b2`), positive iff `5 E_C < 27 E_s`
  (`deformation_energy_pos_iff`);
* **no mixing:** the quadrupole and hexadecapole costs add, because both cross means vanish
  (`quadrupole_cross_mean`, `quadrupole_cross_gradient_mean`).

The coefficients `1` and `5/27` are the `l = 4` case of the general Bohr–Wheeler formula.

-- Ref: [bohr-wheeler1939], [hasse-myers1988], [jackson1999] §3.6.
-/

namespace QOU.Nuclear.HexadecapoleShapeCost

open QOU.Nuclear.BohrWheelerSpheroid

variable {R : Type*} [CommRing R]

/-- Twice the polar surface integrand, for any profile `P` with derivative `P'`, when `b³ = 0`. The factor
`2 r + b² (1 − x²) P'²` is twice the root of `r² + (1 − x²) (b P')²` by `surface_root`. -/
theorem surface_integrand_jet {b : R} (hb : b ^ 3 = 0) (c x P P' : R) :
    (1 + c * b ^ 2 + b * P) * (2 * (1 + c * b ^ 2 + b * P) + b ^ 2 * ((1 - x ^ 2) * P' ^ 2))
      = 2 + 4 * b * P + b ^ 2 * (4 * c + 2 * P ^ 2 + (1 - x ^ 2) * P' ^ 2) := by
  linear_combination (4 * P * c + 2 * b * c ^ 2 + (c * b + P) * ((1 - x ^ 2) * P' ^ 2)) * hb

/-- The root used in `surface_integrand_jet`, squared. -/
theorem surface_root {b : R} (hb : b ^ 3 = 0) (c x P P' : R) :
    (2 * (1 + c * b ^ 2 + b * P) + b ^ 2 * ((1 - x ^ 2) * P' ^ 2)) ^ 2
      = 4 * ((1 + c * b ^ 2 + b * P) ^ 2 + (1 - x ^ 2) * (b * P') ^ 2) := by
  have h := jet_sqrt hb (c * b + P) ((1 - x ^ 2) * P' ^ 2)
  have e : (1 + c * b ^ 2 + b * P) = 1 + b * (c * b + P) := by ring
  rw [e, h]; ring

/-- `P² = (35 x⁴ − 30 x² + 3)²` as an even octic. -/
theorem P_sq_octic (x : R) :
    (35 * x ^ 4 - 30 * x ^ 2 + 3) ^ 2
      = 9 + (-180) * x ^ 2 + 1110 * x ^ 4 + (-2100) * x ^ 6 + 1225 * x ^ 8 := by ring

/-- The volume coefficient `3 c + 3 P²` as an even octic. -/
theorem volB2_octic (c x : R) :
    3 * c + 3 * (35 * x ^ 4 - 30 * x ^ 2 + 3) ^ 2
      = (3 * c + 27) + (-540) * x ^ 2 + 3330 * x ^ 4 + (-6300) * x ^ 6 + 3675 * x ^ 8 := by ring

/-- The surface coefficient, with `P' = 140 x³ − 60 x`, as an even octic. -/
theorem surfB2_octic (c x : R) :
    4 * c + 2 * (35 * x ^ 4 - 30 * x ^ 2 + 3) ^ 2 + (1 - x ^ 2) * (140 * x ^ 3 - 60 * x) ^ 2
      = (4 * c + 18) + 3240 * x ^ 2 + (-18180) * x ^ 4 + 32200 * x ^ 6 + (-17150) * x ^ 8 := by ring

/-- A polar mean on even octics: `∫_{-1}^{1}` with its moments `2/(2k+1)`, cleared of the denominator `315`. -/
structure OcticMean (R : Type*) [CommRing R] where
  /-- The integral of `a₀ + a₂ x² + a₄ x⁴ + a₆ x⁶ + a₈ x⁸` over `[−1, 1]`. -/
  I : R → R → R → R → R → R
  /-- The moment law. -/
  law : ∀ a₀ a₂ a₄ a₆ a₈ : R,
    315 * I a₀ a₂ a₄ a₆ a₈ = 630 * a₀ + 210 * a₂ + 126 * a₄ + 90 * a₆ + 70 * a₈

namespace OcticMean

variable (M : OcticMean R)

/-- The hexadecapole has no monopole part. -/
theorem P_mean : 315 * M.I 3 (-30) 35 0 0 = 0 := by
  linear_combination M.law 3 (-30) 35 0 0

/-- `∫ P² = 128/9`. -/
theorem P_sq_mean : 315 * M.I 9 (-180) 1110 (-2100) 1225 = 4480 := by
  linear_combination M.law 9 (-180) 1110 (-2100) 1225

/-- The second-order volume change is a multiple of `9 c + 64`. -/
theorem volume_b2 (c : R) :
    315 * M.I (3 * c + 27) (-540) 3330 (-6300) 3675 = 210 * (9 * c + 64) := by
  linear_combination M.law (3 * c + 27) (-540) 3330 (-6300) 3675

/-- Over a domain of characteristic zero the volume is kept iff `9 c + 64 = 0`. -/
theorem volume_b2_eq_zero_iff [IsDomain R] [CharZero R] (c : R) :
    M.I (3 * c + 27) (-540) 3330 (-6300) 3675 = 0 ↔ 9 * c + 64 = 0 := by
  have h := M.volume_b2 c
  have h1 : (315 : R) ≠ 0 := by exact_mod_cast (by norm_num : (315 : ℕ) ≠ 0)
  have h2 : (210 : R) ≠ 0 := by exact_mod_cast (by norm_num : (210 : ℕ) ≠ 0)
  constructor
  · intro h0
    rw [h0, mul_zero] at h
    exact (mul_eq_zero.mp h.symm).resolve_left h2
  · intro h0
    rw [h0, mul_zero] at h
    exact (mul_eq_zero.mp h).resolve_left h1

/-- **Surface.** At fixed volume the `b²` coefficient is `64` times the sphere's: `S = S₀ (1 + α₄²)`. -/
theorem surface_shape_factor (c : R) (hc : 9 * c + 64 = 0) :
    315 * M.I (4 * c + 18) 3240 (-18180) 32200 (-17150) = 64 * (315 * M.I 2 0 0 0 0) := by
  linear_combination M.law (4 * c + 18) 3240 (-18180) 32200 (-17150) - 64 * M.law 2 0 0 0 0 + 280 * hc

/-- **Coulomb**, for the decomposition `coulombJet45`. Its `b²` coefficient is `15 c + 10 ⟨P²⟩ = 15 c + 5 ∫ P²`; at
fixed volume nine times this is `−320`, against `3` for the sphere: `E_C = E_C₀ (1 − (5/27) α₄²)`. -/
theorem coulomb_shape_factor (c : R) (hc : 9 * c + 64 = 0) :
    315 * (9 * (15 * c + 5 * M.I 9 (-180) 1110 (-2100) 1225)) = 315 * (-320) := by
  linear_combination 4725 * hc + 45 * M.P_sq_mean

/-- The quadrupole and the hexadecapole have no cross term in the volume and the Coulomb energy:
`∫ (3x² − 1)(35x⁴ − 30x² + 3) = 0`. -/
theorem quadrupole_cross_mean : 315 * M.I (-3) 39 (-125) 105 0 = 0 := by
  linear_combination M.law (-3) 39 (-125) 105 0

/-- Nor in the surface: `∫ (1 − x²)(6x)(140x³ − 60x) = 0`. -/
theorem quadrupole_cross_gradient_mean : 315 * M.I 0 (-360) 1200 (-840) 0 = 0 := by
  linear_combination M.law 0 (-360) 1200 (-840) 0

end OcticMean

/-- The integrands of the two cross means. -/
theorem cross_octics (x : R) :
    (3 * x ^ 2 - 1) * (35 * x ^ 4 - 30 * x ^ 2 + 3) = (-3) + 39 * x ^ 2 + (-125) * x ^ 4 + 105 * x ^ 6 ∧
      (1 - x ^ 2) * (6 * x) * (140 * x ^ 3 - 60 * x) = (-360) * x ^ 2 + 1200 * x ^ 4 + (-840) * x ^ 6 := by
  constructor <;> ring

/-- **Premise (cited, not proved here).** Forty-five times the second-order Coulomb energy of a ball of radius `R₁`
with an `l = 4` surface layer of thickness `h`: the ball–layer term `⟨h²⟩/6` does not depend on `l`, the layer's own
energy is `⟨h²⟩/(2(2l+1)) = ⟨h²⟩/18`, and `45 (1/6 + 1/18) = 10`. -/
def coulombJet45 (R₁ meanH meanH2 : R) : R := 3 * R₁ ^ 5 + 15 * R₁ ^ 4 * meanH + 10 * meanH2

/-- The premise on the drop, when `b³ = 0`. -/
theorem coulombJet45_jet {b : R} (hb : b ^ 3 = 0) (c Pm Pm2 : R) :
    coulombJet45 (1 + c * b ^ 2) (b * Pm) (b ^ 2 * Pm2)
      = 3 + 15 * b * Pm + b ^ 2 * (15 * c + 10 * Pm2) := by
  have h4 : (1 + c * b ^ 2) ^ 4 * b = b := by
    linear_combination (c * (4 + 6 * c * b ^ 2 + 4 * c ^ 2 * b ^ 4 + c ^ 3 * b ^ 6)) * hb
  unfold coulombJet45
  linear_combination 3 * ball_radius_pow_five_jet hb c + 15 * Pm * h4

/-- **The hexadecapole cost.** With `B_s = 1 + α²` and `27 B_C = 27 − 5 α²`. -/
theorem deformation_energy_b2 (Es Ec a : R) :
    (Es * (27 + 27 * a ^ 2) + Ec * (27 - 5 * a ^ 2)) - 27 * (Es + Ec) = (27 * Es - 5 * Ec) * a ^ 2 := by
  ring

/-- It is a cost exactly when `5 E_C < 27 E_s`. -/
theorem deformation_energy_pos_iff [LinearOrder R] [IsStrictOrderedRing R] (Es Ec : R) {a : R} (ha : a ≠ 0) :
    0 < (27 * Es - 5 * Ec) * a ^ 2 ↔ 5 * Ec < 27 * Es := by
  rw [mul_pos_iff_of_pos_right ((sq_nonneg a).lt_of_ne' (pow_ne_zero 2 ha)), sub_pos]

end QOU.Nuclear.HexadecapoleShapeCost
