import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Nuclear.DeformedShellQuadrupole

/-!
# Bohr–Wheeler shape factors of a quadrupole-deformed drop, to second order

A drop whose radius in the direction with `cos θ = x` is

  `r(x) = R₀ (1 + c b² + b P(x))`,  `P(x) = 3x² − 1  (= 2 P₂(x))`,

is the Bohr–Wheeler quadrupole shape with `α₂ = 2b`; the `c b²` term is the
monopole correction that keeps the volume fixed. This file proves, to second
order in `b`:

* **volume:** the `b²` coefficient of the mean of `r³` vanishes iff `5c + 4 = 0`
  (`volume_b2_eq_zero_iff`);
* **surface:** with that `c`, the surface area is `S₀ (1 + (8/5) b²)`, stated
  without fractions as `5 · ∫ s₂ = 8 · ∫ s₀` (`surface_shape_factor`),
  i.e. `B_s = 1 + (2/5) α₂²`;
* **Coulomb:** given the classical decomposition of the second-order Coulomb
  energy of a uniformly charged drop (definition `coulombJet15`, a cited premise:
  Newton's shell theorem for the ball and the multipole constant `4πR/(2l+1)`
  for an `l`-pole surface layer), the energy is `E_C₀ (1 − (4/5) b²)`,
  i.e. `B_C = 1 − (1/5) α₂²` (`coulomb_shape_factor`);
* **stiffness:** the deformation energy is `(8 E_s − 4 E_C) b² / 5`
  (`deformation_energy_b2`), which is the formula `bwDeformationEnergy` that
  `QOU.Nuclear.DeformedShellQuadrupole` cites from Bohr–Wheeler, now derived
  (`bwDeformationEnergy_from_shape_factors`); its sign law (`E_C < 2 E_s`) is
  `bwDeformationEnergy_pos_iff` there.

## Method

Two layers. The **ring layer** works in any commutative ring with an element
`b` satisfying `b³ = 0` (second-order jets) and needs no fractions: the square
root of the surface integrand is the jet `2r + b² w` of `jet_sqrt`. The
**real layer** integrates the jet coefficients, which are polynomials in `x`,
over `[−1, 1]` (the polar angle, after `x = cos θ`; the azimuth and the `4π`
cancel in every ratio, so `π` never appears). Every integral is computed from an
explicit integer-coefficient antiderivative.

-- Ref: [bohrwheeler1939] N. Bohr and J. A. Wheeler, "The mechanism of nuclear
--   fission", Phys. Rev. 56 (1939) 426, eqs. (9)–(10).
-- Ref: [hassemyers1988] R. W. Hasse and W. D. Myers, "Geometrical Relationships
--   of Macroscopic Nuclear Physics", Springer (1988), ch. 4.
-- Ref: [jackson1999] J. D. Jackson, "Classical Electrodynamics", 3rd ed.,
--   §3.6 (multipole expansion of 1/|x − x'| on a sphere), for `coulombJet15`.
-/

namespace QOU.Nuclear.BohrWheelerSpheroid

/-! ## Ring layer: second-order jets -/

section Jets

variable {R : Type*} [CommRing R]

/-- **Square root of a second-order jet.** If `b³ = 0`, the jet `2(1 + b u) + b² w`
squares to `4(1 + b u)² + 4 b² w`: it is twice the square root of
`(1 + b u)² + b² w`. No `1/2` is needed. -/
theorem jet_sqrt {b : R} (hb : b ^ 3 = 0) (u w : R) :
    (2 * (1 + b * u) + b ^ 2 * w) ^ 2 = 4 * (1 + b * u) ^ 2 + 4 * b ^ 2 * w := by
  linear_combination (w * (b * w + 4 * u)) * hb

/-- **Surface integrand jet.** With `r = 1 + c b² + b P` and `r' = 6 b x`, the
polar surface integrand `r · √(r² + (1 − x²) r'²)` has the doubled jet
`r · (2 r + b² (1 − x²)(6x)²)`, which equals
`2 + 4 b P + b² (4c + 2P² + 36 x² (1 − x²))` when `b³ = 0`. -/
theorem surface_integrand_jet {b : R} (hb : b ^ 3 = 0) (c x P : R) :
    (1 + c * b ^ 2 + b * P) * (2 * (1 + c * b ^ 2 + b * P) + b ^ 2 * ((1 - x ^ 2) * (6 * x) ^ 2))
      = 2 + 4 * b * P + b ^ 2 * (4 * c + 2 * P ^ 2 + 36 * x ^ 2 * (1 - x ^ 2)) := by
  linear_combination
    (-2 * (-2 * P * c + 18 * P * x ^ 4 - 18 * P * x ^ 2 - b * c ^ 2 + 18 * b * c * x ^ 4
      - 18 * b * c * x ^ 2)) * hb

/-- The square of the doubled jet is four times the surface integrand's radicand,
so `surface_integrand_jet` multiplies `r` by the true (doubled) square root. -/
theorem surface_sqrt_jet {b : R} (hb : b ^ 3 = 0) (c x P : R) :
    (2 * (1 + c * b ^ 2 + b * P) + b ^ 2 * ((1 - x ^ 2) * (6 * x) ^ 2)) ^ 2
      = 4 * ((1 + c * b ^ 2 + b * P) ^ 2 + (1 - x ^ 2) * (b * (6 * x)) ^ 2) := by
  have h := jet_sqrt hb (c * b + P) ((1 - x ^ 2) * (6 * x) ^ 2)
  have e : (1 + c * b ^ 2 + b * P) = 1 + b * (c * b + P) := by ring
  rw [e, h]; ring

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

/-! ## Real layer: the angular integrals -/

section Integrals

open intervalIntegral

/-- `P(x) = 3x² − 1 = 2 P₂(x)`. -/
def P (x : ℝ) : ℝ := 3 * x ^ 2 - 1

/-- `∫_{-1}^{1} P = 0`: the quadrupole has no monopole part. -/
theorem integral_P : ∫ x in (-1 : ℝ)..1, P x = 0 := by
  have hd : ∀ x ∈ Set.uIcc (-1 : ℝ) 1, HasDerivAt (fun x : ℝ => x ^ 3 - x) (P x) x := by
    intro x _
    have := ((hasDerivAt_pow 3 x).sub (hasDerivAt_id x))
    convert this using 1
  rw [integral_eq_sub_of_hasDerivAt hd (Continuous.intervalIntegrable (by unfold P; fun_prop) _ _)]
  norm_num

/-- `5 ∫_{-1}^{1} P² = 8` (that is, `∫ P₂² = 2/5`). -/
theorem integral_P_sq : 5 * ∫ x in (-1 : ℝ)..1, P x ^ 2 = 8 := by
  have hd : ∀ x ∈ Set.uIcc (-1 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 9 * x ^ 5 - 10 * x ^ 3 + 5 * x) (5 * P x ^ 2) x := by
    intro x _
    have := ((((hasDerivAt_pow 5 x).const_mul 9).sub ((hasDerivAt_pow 3 x).const_mul 10)).add
      ((hasDerivAt_id x).const_mul 5))
    convert this using 1; simp only [P]; ring
  rw [← integral_const_mul, integral_eq_sub_of_hasDerivAt hd
    (Continuous.intervalIntegrable (by unfold P; fun_prop) _ _)]
  norm_num

/-- `15 ∫_{-1}^{1} x² (1 − x²) = 4`. -/
theorem integral_x_sq_one_sub : 15 * ∫ x in (-1 : ℝ)..1, x ^ 2 * (1 - x ^ 2) = 4 := by
  have hd : ∀ x ∈ Set.uIcc (-1 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 5 * x ^ 3 - 3 * x ^ 5) (15 * (x ^ 2 * (1 - x ^ 2))) x := by
    intro x _
    have := (((hasDerivAt_pow 3 x).const_mul 5).sub ((hasDerivAt_pow 5 x).const_mul 3))
    convert this using 1; ring
  rw [← integral_const_mul, integral_eq_sub_of_hasDerivAt hd
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  norm_num

/-! ### Volume conservation -/

/-- The `b²` coefficient of the volume integrand (`volume_integrand_jet`). -/
def volB2 (c x : ℝ) : ℝ := 3 * c + 3 * P x ^ 2

/-- `5 ∫ v₂ = 6 (5c + 4)`. -/
theorem integral_volB2 (c : ℝ) : 5 * ∫ x in (-1 : ℝ)..1, volB2 c x = 6 * (5 * c + 4) := by
  have hd : ∀ x ∈ Set.uIcc (-1 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 15 * c * x + 27 * x ^ 5 - 30 * x ^ 3 + 15 * x) (5 * volB2 c x) x := by
    intro x _
    have := (((((hasDerivAt_id x).const_mul (15 * c)).add ((hasDerivAt_pow 5 x).const_mul 27)).sub
      ((hasDerivAt_pow 3 x).const_mul 30)).add ((hasDerivAt_id x).const_mul 15))
    convert this using 1; simp only [volB2, P]; ring
  rw [← integral_const_mul, integral_eq_sub_of_hasDerivAt hd
    (Continuous.intervalIntegrable (by unfold volB2 P; fun_prop) _ _)]
  ring

/-- **Volume conservation.** The deformed drop keeps the volume of the sphere to
second order iff `5c + 4 = 0` (Bohr–Wheeler's monopole correction
`α₀ = −α₂²/5`, here `c = −4/5` with `α₂ = 2b`). -/
theorem volume_b2_eq_zero_iff (c : ℝ) :
    (∫ x in (-1 : ℝ)..1, volB2 c x) = 0 ↔ 5 * c + 4 = 0 := by
  have h := integral_volB2 c
  constructor
  · intro h0; rw [h0] at h; linarith
  · intro h0; rw [h0] at h; linarith

/-! ### Surface shape factor -/

/-- The `b⁰` coefficient of the doubled surface integrand. -/
def surfB0 (_x : ℝ) : ℝ := 2

/-- The `b¹` coefficient of the doubled surface integrand. -/
def surfB1 (x : ℝ) : ℝ := 4 * P x

/-- The `b²` coefficient of the doubled surface integrand (`surface_integrand_jet`). -/
def surfB2 (c x : ℝ) : ℝ := 4 * c + 2 * P x ^ 2 + 36 * (x ^ 2 * (1 - x ^ 2))

theorem integral_surfB0 : ∫ x in (-1 : ℝ)..1, surfB0 x = 4 := by
  simp [surfB0]; norm_num

/-- The first-order change of the surface vanishes. -/
theorem integral_surfB1 : ∫ x in (-1 : ℝ)..1, surfB1 x = 0 := by
  simp only [surfB1, integral_const_mul, integral_P, mul_zero]

/-- `5 ∫ s₂ = 8 (5c + 4) + 32`. -/
theorem integral_surfB2 (c : ℝ) :
    5 * ∫ x in (-1 : ℝ)..1, surfB2 c x = 8 * (5 * c + 4) + 32 := by
  have hd : ∀ x ∈ Set.uIcc (-1 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 20 * c * x + 18 * x ^ 5 - 20 * x ^ 3 + 10 * x + 60 * x ^ 3
        - 36 * x ^ 5) (5 * surfB2 c x) x := by
    intro x _
    have := ((((((hasDerivAt_id x).const_mul (20 * c)).add ((hasDerivAt_pow 5 x).const_mul 18)).sub
      ((hasDerivAt_pow 3 x).const_mul 20)).add ((hasDerivAt_id x).const_mul 10)).add
      ((hasDerivAt_pow 3 x).const_mul 60)).sub ((hasDerivAt_pow 5 x).const_mul 36)
    convert this using 1; simp only [surfB2, P]; ring
  rw [← integral_const_mul, integral_eq_sub_of_hasDerivAt hd
    (Continuous.intervalIntegrable (by unfold surfB2 P; fun_prop) _ _)]
  ring

/-- **Bohr–Wheeler surface shape factor.** At fixed volume (`5c + 4 = 0`) the
second-order surface coefficient is `8/5` of the sphere's surface:
`S = S₀ (1 + (8/5) b²) = S₀ (1 + (2/5) α₂²)`. -/
theorem surface_shape_factor (c : ℝ) (hc : 5 * c + 4 = 0) :
    5 * (∫ x in (-1 : ℝ)..1, surfB2 c x) = 8 * ∫ x in (-1 : ℝ)..1, surfB0 x := by
  rw [integral_surfB2, integral_surfB0, hc]; norm_num

/-! ### Coulomb shape factor (conditional on the cited potential-theory premise) -/

/-- **Premise (cited, not proved here).** Fifteen times the second-order Coulomb
energy of a uniformly charged drop, in units of `(4π)² ρ² R₀⁵` with angular
means `⟨·⟩ = ½ ∫_{-1}^{1}`, for a drop that is a ball of radius `R₁` plus a
quadrupole surface layer of thickness `h`:

  `15 Ê = R₁⁵ + 5 R₁⁴ ⟨h⟩ + (5/2 + 3/2) ⟨h²⟩`,

i.e. ball self-energy `R₁⁵/15`, ball–layer interaction to second order
`(R₁⁴/3)⟨h⟩ + ⟨h²⟩/6` (Newton's shell theorem: exterior potential `Q/r`,
`d(φ r²)/dr = Q` at the surface), and the `l = 2` layer self-energy
`⟨h²⟩/(2(2l+1)) = ⟨h²⟩/10` (multipole constant `4πR/(2l+1)`). Cleared of
fractions: `15 Ê = R₁⁵ + 5 R₁⁴ ⟨h⟩ + 4 ⟨h²⟩`.
-- Ref: [jackson1999] §3.6; [bohrwheeler1939] eq. (10).
-/
def coulombJet15 (R₁ meanH meanH2 : ℝ) : ℝ := R₁ ^ 5 + 5 * R₁ ^ 4 * meanH + 4 * meanH2

/-- **Bohr–Wheeler Coulomb shape factor**, conditional on `coulombJet15`. With
`R₁⁵ = 1 + 5c b²` (`ball_radius_pow_five_jet`), `⟨h⟩ = b ⟨P⟩ = 0` and
`⟨h²⟩ = b² ⟨P²⟩`, the `b²` coefficient of `15 Ê` is `5c + 4⟨P²⟩`, and at fixed
volume `5 (2·5c + 4 ∫P²) = −8`, i.e. `5 (5c + 4⟨P²⟩) = −4` with `⟨·⟩ = ½∫`: `E_C = E_C₀ (1 − (4/5) b²) = E_C₀ (1 − (1/5) α₂²)`. -/
theorem coulomb_shape_factor (c : ℝ) (hc : 5 * c + 4 = 0) :
    5 * (2 * (5 * c) + 4 * ∫ x in (-1 : ℝ)..1, P x ^ 2) = -8 := by
  have h := integral_P_sq
  linear_combination 10 * hc + 4 * h

/-- The second-order Coulomb coefficient read off `coulombJet15` directly: for the
drop `R₁ = 1 + c b²`, `h = b P` (in a jet ring, `b³ = 0`), the premise's three
terms give `1 + b² (5c + 4 P²)` pointwise in the direction, whose angular mean
is the coefficient in `coulomb_shape_factor`. -/
theorem coulombJet15_jet {R : Type*} [CommRing R] {b : R} (hb : b ^ 3 = 0) (c Pm Pm2 : R) :
    (1 + c * b ^ 2) ^ 5 + 5 * (1 + c * b ^ 2) ^ 4 * (b * Pm) + 4 * (b ^ 2 * Pm2)
      = 1 + 5 * b * Pm + b ^ 2 * (5 * c + 4 * Pm2) := by
  linear_combination
    (c * (5 * Pm * b ^ 6 * c ^ 3 + 20 * Pm * b ^ 4 * c ^ 2 + 30 * Pm * b ^ 2 * c + 20 * Pm
      + b ^ 7 * c ^ 4 + 5 * b ^ 5 * c ^ 3 + 10 * b ^ 3 * c ^ 2 + 10 * b * c)) * hb

end Integrals

/-! ## Deformation stiffness -/

/-- **Deformation energy to second order.** With the surface and Coulomb energies
of the sphere `E_s`, `E_C`, the shape factors `B_s = 1 + (8/5) b²` and
`B_C = 1 − (4/5) b²` give `5 ΔE = (8 E_s − 4 E_C) b²` (stated as `5 B_s`, `5 B_C`); in `α₂ = 2b`,
`ΔE = (2 E_s − E_C) α₂² / 5 = ((2/5) E_s − (1/5) E_C) α₂²`. -/
theorem deformation_energy_b2 (Es Ec b : ℝ) :
    (Es * (5 + 8 * b ^ 2) + Ec * (5 - 4 * b ^ 2)) - 5 * (Es + Ec)
      = 4 * (2 * Es - Ec) * b ^ 2 := by
  ring

/-- **The cited formula is now derived.** `DeformedShellQuadrupole.bwDeformationEnergy`
(Bohr–Wheeler's `(2/5)E_s α² − (1/5)E_C α²`, cited there) at `α = 2b` is exactly the
deformation energy assembled from the shape factors proved in this file. Its sign law
`E_C < 2 E_s` is `DeformedShellQuadrupole.bwDeformationEnergy_pos_iff`. -/
theorem bwDeformationEnergy_from_shape_factors (Es Ec b : ℝ) :
    5 * QOU.Nuclear.DeformedShellQuadrupole.bwDeformationEnergy Es Ec (2 * b)
      = (Es * (5 + 8 * b ^ 2) + Ec * (5 - 4 * b ^ 2)) - 5 * (Es + Ec) := by
  unfold QOU.Nuclear.DeformedShellQuadrupole.bwDeformationEnergy; ring

end QOU.Nuclear.BohrWheelerSpheroid
