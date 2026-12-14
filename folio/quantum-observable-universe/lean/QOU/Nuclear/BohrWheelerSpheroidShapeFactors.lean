import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Nuclear.DeformedShellQuadrupole

/-!
# Bohr–Wheeler shape factors of a quadrupole-deformed drop, to second order

A drop whose radius in the direction with `cos θ = x` is

  `r(x) = R₀ (1 + c b² + b P(x))`,  `P(x) = 3x² − 1  (= 2 P₂(x))`,

is the Bohr–Wheeler quadrupole shape with `α₂ = 2b`; the `c b²` term is the
monopole correction that keeps the volume fixed. This file proves, to second
order in `b`:

* **volume:** the `b²` coefficient of the mean of `r³` vanishes iff `5c + 4 = 0`
  (`volume_b2`, `volume_b2_eq_zero_iff`);
* **surface:** at fixed volume the surface area is `S₀ (1 + (8/5) b²)`, i.e.
  `B_s = 1 + (2/5) α₂²` (`surface_shape_factor`);
* **Coulomb:** given the classical decomposition of the second-order Coulomb
  energy of a uniformly charged drop (`coulombJet15`, a cited premise: Newton's
  shell theorem for the ball and the multipole constant `4πR/(2l+1)` for an
  `l`-pole surface layer), the energy is `E_C₀ (1 − (4/5) b²)`, i.e.
  `B_C = 1 − (1/5) α₂²` (`coulomb_shape_factor`);
* **stiffness:** the deformation energy is `(8 E_s − 4 E_C) b² / 5`
  (`deformation_energy_b2`), which is the formula `bwDeformationEnergy` that
  `QOU.Nuclear.DeformedShellQuadrupole` cites from Bohr–Wheeler, now derived
  (`bwDeformationEnergy_from_shape_factors`); its sign law (`E_C < 2 E_s`) is
  `bwDeformationEnergy_pos_iff` there.

## Method (ring first)

Everything here is over a commutative ring `R`, with no fractions.

* **Jets.** An element `b` with `b³ = 0` carries the second-order expansion. The
  square root in the surface integrand is the jet `2r + b² w` of `jet_sqrt`.
* **Angular mean.** After `x = cos θ` every coefficient is an even quartic
  `a₀ + a₂ x² + a₄ x⁴`. A `PolarMean` is any `R`-valued functional `I` on such
  quartics with `15 · I(a₀, a₂, a₄) = 30 a₀ + 10 a₂ + 6 a₄`: the law of
  `∫_{-1}^{1}` on even quartics, cleared of the denominators `3` and `5`. The
  real interval integral is such a functional; that identification is the one
  archimedean step, in `QOU.Transcendental.Nuclear.BohrWheelerSpheroidShapeFactors`.
  The azimuth and the `4π` cancel in every ratio, so `π` never appears.

-- Ref: [bohr-wheeler1939] N. Bohr and J. A. Wheeler, "The mechanism of nuclear
--   fission", Phys. Rev. 56 (1939) 426, eqs. (9)–(10).
-- Ref: [hasse-myers1988] R. W. Hasse and W. D. Myers, "Geometrical Relationships
--   of Macroscopic Nuclear Physics", Springer (1988).
-- Ref: [jackson1999] J. D. Jackson, "Classical Electrodynamics", 3rd ed.,
--   §3.6 (multipole expansion of 1/|x − x'| on a sphere), for `coulombJet15`.
-/

namespace QOU.Nuclear.BohrWheelerSpheroid

variable {R : Type*} [CommRing R]

/-! ## Second-order jets -/

section Jets

/-- **Square root of a second-order jet.** If `b³ = 0`, the jet `2(1 + b u) + b² w`
squares to `4(1 + b u)² + 4 b² w`: it is twice the square root of
`(1 + b u)² + b² w`. No `1/2` is needed. -/
theorem jet_sqrt {b : R} (hb : b ^ 3 = 0) (u w : R) :
    (2 * (1 + b * u) + b ^ 2 * w) ^ 2 = 4 * (1 + b * u) ^ 2 + 4 * b ^ 2 * w := by
  linear_combination (w * (b * w + 4 * u)) * hb

/-- The doubled jet `2r + b² (1 − x²)(6x)²` squares to four times the radicand
`r² + (1 − x²) r'²` of the polar surface integrand, with `r = 1 + c b² + b P`
and `r' = 6 b x`. -/
theorem surface_sqrt_jet {b : R} (hb : b ^ 3 = 0) (c x P : R) :
    (2 * (1 + c * b ^ 2 + b * P) + b ^ 2 * ((1 - x ^ 2) * (6 * x) ^ 2)) ^ 2
      = 4 * ((1 + c * b ^ 2 + b * P) ^ 2 + (1 - x ^ 2) * (b * (6 * x)) ^ 2) := by
  have h := jet_sqrt hb (c * b + P) ((1 - x ^ 2) * (6 * x) ^ 2)
  have e : (1 + c * b ^ 2 + b * P) = 1 + b * (c * b + P) := by ring
  rw [e, h]; ring

/-- **Surface integrand jet.** Twice the polar surface integrand,
`r · (2 r + b² (1 − x²)(6x)²)`, equals
`2 + 4 b P + b² (4c + 2P² + 36 x² (1 − x²))` when `b³ = 0`. -/
theorem surface_integrand_jet {b : R} (hb : b ^ 3 = 0) (c x P : R) :
    (1 + c * b ^ 2 + b * P) * (2 * (1 + c * b ^ 2 + b * P) + b ^ 2 * ((1 - x ^ 2) * (6 * x) ^ 2))
      = 2 + 4 * b * P + b ^ 2 * (4 * c + 2 * P ^ 2 + 36 * x ^ 2 * (1 - x ^ 2)) := by
  linear_combination
    (-2 * (-2 * P * c + 18 * P * x ^ 4 - 18 * P * x ^ 2 - b * c ^ 2 + 18 * b * c * x ^ 4
      - 18 * b * c * x ^ 2)) * hb

/-- **Volume integrand jet:** `r³ = 1 + 3 b P + b² (3c + 3P²)` when `b³ = 0`. -/
theorem volume_integrand_jet {b : R} (hb : b ^ 3 = 0) (c P : R) :
    (1 + c * b ^ 2 + b * P) ^ 3 = 1 + 3 * b * P + b ^ 2 * (3 * c + 3 * P ^ 2) := by
  linear_combination
    (P ^ 3 + 3 * P ^ 2 * b * c + 3 * P * b ^ 2 * c ^ 2 + 6 * P * c + b ^ 3 * c ^ 3
      + 3 * b * c ^ 2) * hb

/-- **Ball self-energy jet:** the ball radius is `R₁ = 1 + c b²`, and
`R₁⁵ = 1 + 5 c b²` when `b³ = 0`. -/
theorem ball_radius_pow_five_jet {b : R} (hb : b ^ 3 = 0) (c : R) :
    (1 + c * b ^ 2) ^ 5 = 1 + b ^ 2 * (5 * c) := by
  linear_combination (b * c ^ 2 * (b ^ 6 * c ^ 3 + 5 * b ^ 4 * c ^ 2 + 10 * b ^ 2 * c + 10)) * hb

end Jets

/-! ## The coefficients as even quartics in `x` -/

section Coefficients

/-- With `P = 3x² − 1`: the volume coefficient `3c + 3P²` is the quartic
`(3c + 3) − 18 x² + 27 x⁴`. -/
theorem volB2_quartic (c x : R) :
    3 * c + 3 * (3 * x ^ 2 - 1) ^ 2 = (3 * c + 3) + (-18) * x ^ 2 + 27 * x ^ 4 := by ring

/-- The first-order surface coefficient `4P` is the quartic `−4 + 12 x²`. -/
theorem surfB1_quartic (x : R) : 4 * (3 * x ^ 2 - 1) = (-4) + 12 * x ^ 2 + 0 * x ^ 4 := by ring

/-- The surface coefficient `4c + 2P² + 36x²(1 − x²)` is the quartic
`(4c + 2) + 24 x² − 18 x⁴`. -/
theorem surfB2_quartic (c x : R) :
    4 * c + 2 * (3 * x ^ 2 - 1) ^ 2 + 36 * x ^ 2 * (1 - x ^ 2)
      = (4 * c + 2) + 24 * x ^ 2 + (-18) * x ^ 4 := by ring

/-- `P² = 1 − 6 x² + 9 x⁴`. -/
theorem P_sq_quartic (x : R) : (3 * x ^ 2 - 1) ^ 2 = 1 + (-6) * x ^ 2 + 9 * x ^ 4 := by ring

end Coefficients

/-! ## Angular means -/

/-- A **polar mean** on even quartics: a functional `I (a₀, a₂, a₄)`, standing for
`∫_{-1}^{1} (a₀ + a₂ x² + a₄ x⁴) dx`, obeying the cleared moment law
`15 I = 30 a₀ + 10 a₂ + 6 a₄` (the moments `2`, `2/3`, `2/5`). The real interval
integral is one (`QOU.Transcendental.Nuclear.BohrWheelerSpheroidShapeFactors`). -/
structure PolarMean (R : Type*) [CommRing R] where
  /-- The integral of `a₀ + a₂ x² + a₄ x⁴` over `x ∈ [−1, 1]`. -/
  I : R → R → R → R
  /-- The moment law, cleared of denominators. -/
  law : ∀ a₀ a₂ a₄ : R, 15 * I a₀ a₂ a₄ = 30 * a₀ + 10 * a₂ + 6 * a₄

namespace PolarMean

variable (M : PolarMean R)

/-- `15 ∫ P = 0`: the quadrupole has no monopole part. -/
theorem P_mean : 15 * M.I (-1) 3 0 = 0 := by
  linear_combination M.law (-1) 3 0

/-- `15 ∫ P² = 24` (`∫ P₂² = 2/5`). -/
theorem P_sq_mean : 15 * M.I 1 (-6) 9 = 24 := by
  linear_combination M.law 1 (-6) 9

/-- **Volume.** `15 ∫ (3c + 3P²) = 18 (5c + 4)`. -/
theorem volume_b2 (c : R) : 15 * M.I (3 * c + 3) (-18) 27 = 18 * (5 * c + 4) := by
  linear_combination M.law (3 * c + 3) (-18) 27

/-- **Volume conservation.** Over a domain of characteristic zero, the deformed
drop keeps the sphere's volume to second order iff `5c + 4 = 0` (Bohr–Wheeler's
monopole correction `α₀ = −α₂²/5`, here `c = −4/5` with `α₂ = 2b`). -/
theorem volume_b2_eq_zero_iff [IsDomain R] [CharZero R] (c : R) :
    M.I (3 * c + 3) (-18) 27 = 0 ↔ 5 * c + 4 = 0 := by
  have h := M.volume_b2 c
  have h15 : (15 : R) ≠ 0 := by exact_mod_cast (by norm_num : (15 : ℕ) ≠ 0)
  have h18 : (18 : R) ≠ 0 := by exact_mod_cast (by norm_num : (18 : ℕ) ≠ 0)
  constructor
  · intro h0
    rw [h0, mul_zero] at h
    exact (mul_eq_zero.mp h.symm).resolve_left h18
  · intro h0
    rw [h0, mul_zero] at h
    exact (mul_eq_zero.mp h).resolve_left h15

/-- The sphere: `15 ∫ 2 = 60`. -/
theorem surface_b0 : 15 * M.I 2 0 0 = 60 := by
  linear_combination M.law 2 0 0

/-- The first-order change of the surface vanishes: `15 ∫ 4P = 0`. -/
theorem surface_b1 : 15 * M.I (-4) 12 0 = 0 := by
  linear_combination M.law (-4) 12 0

/-- `15 ∫ (4c + 2P² + 36x²(1 − x²)) = 24 (5c + 4) + 96`. -/
theorem surface_b2 (c : R) : 15 * M.I (4 * c + 2) 24 (-18) = 24 * (5 * c + 4) + 96 := by
  linear_combination M.law (4 * c + 2) 24 (-18)

/-- **Bohr–Wheeler surface shape factor.** At fixed volume (`5c + 4 = 0`) the
second-order surface coefficient is `8/5` of the sphere's:
`5 · (15 ∫ s₂) = 8 · (15 ∫ s₀)`, i.e. `S = S₀ (1 + (8/5) b²) = S₀ (1 + (2/5) α₂²)`. -/
theorem surface_shape_factor (c : R) (hc : 5 * c + 4 = 0) :
    5 * (15 * M.I (4 * c + 2) 24 (-18)) = 8 * (15 * M.I 2 0 0) := by
  rw [M.surface_b2, M.surface_b0, hc]; ring

/-- **Bohr–Wheeler Coulomb shape factor**, conditional on `coulombJet15` (below).
The `b²` coefficient of `15 Ê` is `5c + 4⟨P²⟩` with `⟨·⟩ = ½ ∫`, that is
`5c + 2 ∫ P²`; at fixed volume `15 (5c + 2 ∫ P²) = −12`, i.e. the coefficient is
`−4/5`: `E_C = E_C₀ (1 − (4/5) b²) = E_C₀ (1 − (1/5) α₂²)`. -/
theorem coulomb_shape_factor (c : R) (hc : 5 * c + 4 = 0) :
    15 * (5 * c + 2 * M.I 1 (-6) 9) = -12 := by
  linear_combination 15 * hc + 2 * M.P_sq_mean

end PolarMean

/-! ## Coulomb premise -/

/-- **Premise (cited, not proved here).** Fifteen times the second-order Coulomb
energy of a uniformly charged drop, in units of `(4π)² ρ² R₀⁵` with angular
means `⟨·⟩ = ½ ∫_{-1}^{1}`, for a drop that is a ball of radius `R₁` plus a
quadrupole surface layer of thickness `h`:

  `15 Ê = R₁⁵ + 5 R₁⁴ ⟨h⟩ + 4 ⟨h²⟩`,

from the ball self-energy `R₁⁵/15`, the ball–layer interaction to second order
`(R₁⁴/3)⟨h⟩ + ⟨h²⟩/6` (Newton's shell theorem: exterior potential `Q/r`,
`d(φ r²)/dr = Q` at the surface), and the `l = 2` layer self-energy
`⟨h²⟩/(2(2l+1)) = ⟨h²⟩/10` (multipole constant `4πR/(2l+1)`); `15 (1/6 + 1/10) = 4`.
-- Ref: [jackson1999] §3.6; [bohr-wheeler1939] eq. (10).
-/
def coulombJet15 (R₁ meanH meanH2 : R) : R := R₁ ^ 5 + 5 * R₁ ^ 4 * meanH + 4 * meanH2

/-- The premise evaluated on the drop: `R₁ = 1 + c b²`, `⟨h⟩ = b ⟨P⟩`,
`⟨h²⟩ = b² ⟨P²⟩` give `1 + 5 b ⟨P⟩ + b² (5c + 4 ⟨P²⟩)` when `b³ = 0`; with
`⟨P⟩ = 0` its `b²` coefficient is the one in `PolarMean.coulomb_shape_factor`. -/
theorem coulombJet15_jet {b : R} (hb : b ^ 3 = 0) (c Pm Pm2 : R) :
    coulombJet15 (1 + c * b ^ 2) (b * Pm) (b ^ 2 * Pm2)
      = 1 + 5 * b * Pm + b ^ 2 * (5 * c + 4 * Pm2) := by
  unfold coulombJet15
  linear_combination
    (c * (5 * Pm * b ^ 6 * c ^ 3 + 20 * Pm * b ^ 4 * c ^ 2 + 30 * Pm * b ^ 2 * c + 20 * Pm
      + b ^ 7 * c ^ 4 + 5 * b ^ 5 * c ^ 3 + 10 * b ^ 3 * c ^ 2 + 10 * b * c)) * hb

/-! ## Deformation stiffness -/

/-- **Deformation energy to second order.** With the surface and Coulomb energies
of the sphere `E_s`, `E_C`, the shape factors `5 B_s = 5 + 8 b²` and
`5 B_C = 5 − 4 b²` give `5 ΔE = 4 (2 E_s − E_C) b²`; in `α₂ = 2b`,
`ΔE = ((2/5) E_s − (1/5) E_C) α₂²`. -/
theorem deformation_energy_b2 (Es Ec b : R) :
    (Es * (5 + 8 * b ^ 2) + Ec * (5 - 4 * b ^ 2)) - 5 * (Es + Ec)
      = 4 * (2 * Es - Ec) * b ^ 2 := by
  ring

/-- **The cited formula is now derived.** `DeformedShellQuadrupole.bwDeformationEnergy`
(Bohr–Wheeler's `(2/5)E_s α² − (1/5)E_C α²`, cited there over an ordered field) at
`α = 2b` is exactly the deformation energy assembled from the shape factors above. -/
theorem bwDeformationEnergy_from_shape_factors {F : Type*} [Field F] [LinearOrder F]
    [IsStrictOrderedRing F] (Es Ec b : F) :
    5 * QOU.Nuclear.DeformedShellQuadrupole.bwDeformationEnergy Es Ec (2 * b)
      = (Es * (5 + 8 * b ^ 2) + Ec * (5 - 4 * b ^ 2)) - 5 * (Es + Ec) := by
  unfold QOU.Nuclear.DeformedShellQuadrupole.bwDeformationEnergy; ring

end QOU.Nuclear.BohrWheelerSpheroid
