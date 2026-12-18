/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Axial Hexadecapole (`β₄`) Kramers Neck Relaxation, Coupled `(β₂, β₄)` & Prolate–Oblate Deformation Differentials, and Heavy-Shell Otsuka Spin–Isospin Tensor Monopole Laws (`w10a1`)

Stage-`T2` pure natural-number, integer, commutative-ring, and strict-ordered-ring formalization
for Wave-10 Nuclear Accuracy Slice A (`w10a1`), strictly adhering to the three-calibration
anti-fit discipline (`0` fitted parameters, `0` `sorry`, `0` custom axioms, `0` `Matrix`,
`0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`,
`0` decimal literals, `0` division, `0` `noncomputable`):

1. **Cleared Legendre Quadrupole & Hexadecapole Moments, Kramers Polar-Cap Necking Sign Transition,
   and Discrete Racah Tensor Orthogonality (`M1`):**
   For cleared Legendre polynomials `P2_cleared(x) = 3 x² - 1` (`= 2 P₂(x)`) and
   `P4_cleared(x) = 35 x⁴ - 30 x² + 3` (`= 8 P₄(x)`), exact integer-coefficient polynomial
   antiderivatives `antiP4`, `antiP2P4`, and `anti35P2Cube` satisfy division-free first-order
   Taylor derivative laws and exact definite-integral moments on `[-1, 1]`:
   `∫_{-1}^1 P₄ = 0`, `∫_{-1}^1 P₂ P₄ = 0`, and `35 ∫_{-1}^1 (2 P₂)³ = 32 > 0`, together with the
   Clebsch–Gordan rank-decomposition `35 (2 P₂)² = 9 (8 P₄) + 20 (2 P₂) + 28` sourcing both
   prolate–oblate `β₂³` skewness and anharmonic `β₂² β₄` coupling. Integrating `P4_cleared` over
   Kramers polar caps `[x_f, 1]` (`x_f = 1 - f`) yields
   `polarCapP4Cleared(x_f) = x_f (1 - x_f²) (7 x_f² - 3)`, which vanishes at magic closures
   `x_f ∈ {0, 1}`, is strictly positive (`β₄ > 0` polar diamond) for `0 < x_f < 1` with
   `3 < 7 x_f²`, and is strictly negative (`β₄ < 0` upper-shell waist/necking) for `0 < x_f < 1`
   with `7 x_f² < 3`. Across all physical subshell half-degeneracies `Ω ∈ {1, …, 7}`, the discrete
   Racah rank-2 and rank-4 tensors `T₂` and `T₄` have zero trace and zero cross-inner-product,
   with `T₄ ≡ 0` on `Ω ∈ {1, 2}` (`j ∈ {1/2, 3/2}`).
2. **Coupled 2D `(β₂, β₄)` Quadratic Relaxation, Prolate–Oblate Cubic Skewness, and `Q_α` Lift (`M2`):**
   The `2 K₄`-cleared coupled hexadecapole functional
   `(K₄ β₄)² - 2 (f₄ + γ β₂²) (K₄ β₄) = (K₄ β₄ - (f₄ + γ β₂²))² - (f₄ + γ β₂²)²`
   attains its unique non-positive minimum `-(f₄ + γ β₂²)² ≤ 0` at `K₄ β₄ = f₄ + γ β₂²`, vanishes
   at spherical closures `(f₄ = 0, β₂ = 0)`, and contributes strictly positive four-nucleon
   `Q_α` differential `(f₄,dau + γ β₂,dau²)² - (f₄,par + γ β₂,par²)² > 0` whenever the parent lies
   closer to spherical magic closure than the mid-shell daughter. Sign reflection `β₂ ↦ -β₂`
   leaves quadratic stiffness invariant while flipping cubic liquid-drop skewness by `2 c₃ β₂³`.
3. **Heavy-Shell Otsuka Spin–Isospin Tensor Monopole Sum Rule & Sub-Lead `Q_α` Slope (`M3`):**
   For orbital quantum number `ℓ` with aligned (`j_> = ℓ + 1/2`, multiplicity `2 ℓ + 2`) and
   antialigned (`j_< = ℓ - 1/2`, multiplicity `2 ℓ`) spin–orbit partners, the pure tensor monopole
   shifts `ΔV_> = -ℓ c` and `ΔV_< = (ℓ + 1) c` satisfy `(ℓ + 1) ΔV_> + ℓ ΔV_< = 0` and
   `(2 ℓ + 2) ΔV_> + (2 ℓ) ΔV_< = 0` (exact spin-saturated `LS`-closure vanishing), while linear
   depletion of `j_>` proton holes (`h_p + 2 → h_p`) toward `Z = 82` strictly increases four-nucleon
   `Q_α` release by `2 V_Ots u_n > 0` at constant neutron spin polarization `u_n > 0`.

-- Ref: [nilsson1969] S. G. Nilsson et al., Nucl. Phys. A 131 (1969) 1–66.
-- Ref: [otsuka2005] T. Otsuka, T. Suzuki, R. Fujimoto, H. Grawe, Y. Akaishi, Phys. Rev. Lett. 95 (2005) 232502.
-- Ref: [strutinsky1967] V. M. Strutinsky, Nucl. Phys. A 95 (1967) 420–442.
-- Ref: [myers-swiatecki1969] W. D. Myers, W. J. Swiatecki, Ann. Phys. 55 (1969) 395–505.
-/

set_option autoImplicit false

namespace QOU.Nuclear.HexadecapoleAndHeavyMonopoleQAlpha

/-! ## §1. Cleared Legendre Moments, Kramers Polar-Cap Necking, & Racah Tensor Orthogonality (`M1`) -/

/-- Twice-cleared Legendre quadrupole polynomial `2 P₂(x) = 3 x² - 1`. -/
def P2_cleared {R : Type*} [CommRing R] (x : R) : R :=
  3 * x ^ 2 - 1

/-- Eight-times-cleared Legendre hexadecapole polynomial `8 P₄(x) = 35 x⁴ - 30 x² + 3`. -/
def P4_cleared {R : Type*} [CommRing R] (x : R) : R :=
  35 * x ^ 4 - 30 * x ^ 2 + 3

/-- Exact integer-coefficient polynomial antiderivative `7 x⁵ - 10 x³ + 3 x` of `P4_cleared`. -/
def antiP4 {R : Type*} [CommRing R] (x : R) : R :=
  7 * x ^ 5 - 10 * x ^ 3 + 3 * x

/-- Exact integer-coefficient polynomial antiderivative `15 x⁷ - 25 x⁵ + 13 x³ - 3 x` of
`P2_cleared(x) * P4_cleared(x) = 105 x⁶ - 125 x⁴ + 39 x² - 3`. -/
def antiP2P4 {R : Type*} [CommRing R] (x : R) : R :=
  15 * x ^ 7 - 25 * x ^ 5 + 13 * x ^ 3 - 3 * x

/-- Exact integer-coefficient polynomial antiderivative `135 x⁷ - 189 x⁵ + 105 x³ - 35 x` of
`35 * (P2_cleared(x))³`. -/
def anti35P2Cube {R : Type*} [CommRing R] (x : R) : R :=
  135 * x ^ 7 - 189 * x ^ 5 + 105 * x ^ 3 - 35 * x

/-- Cleared Kramers polar-cap hexadecapole integral `∫_{x_f}^1 8 P₄(x) dx = antiP4(1) - antiP4(x_f)`
for polar occupancy threshold `x_f = 1 - f ∈ [0, 1]`. -/
def polarCapP4Cleared {R : Type*} [CommRing R] (xF : R) : R :=
  antiP4 1 - antiP4 xF

/-- Exact division-free Taylor derivative laws, Clebsch–Gordan rank decomposition, and `[-1, 1]`
definite-integral moments of `P2_cleared` and `P4_cleared`:
1. `antiP4(x + h) - antiP4(x) - h P4_cleared(x)` is divisible by `h²`;
2. `antiP2P4(x + h) - antiP2P4(x) - h P2_cleared(x) P4_cleared(x)` is divisible by `h²`;
3. `anti35P2Cube(x + h) - anti35P2Cube(x) - h (35 P2_cleared(x)³)` is divisible by `h²`;
4. Clebsch–Gordan expansion `35 P2_cleared(x)² = 9 P4_cleared(x) + 20 P2_cleared(x) + 28`;
5. `∫_{-1}^1 8 P₄(x) dx = 0`, `∫_{-1}^1 16 P₂(x) P₄(x) dx = 0`, and
   `35 ∫_{-1}^1 (2 P₂(x))³ dx = 32 > 0`. -/
theorem legendre_hexadecapole_moments_and_anharmonic_coupling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (x h : R) :
    antiP4 (x + h) - antiP4 x - h * P4_cleared x =
        h ^ 2 * (70 * x ^ 3 - 30 * x + h * (70 * x ^ 2 - 10 + h * (35 * x + 7 * h))) ∧
      antiP2P4 (x + h) - antiP2P4 x - h * (P2_cleared x * P4_cleared x) =
        h ^ 2 * (315 * x ^ 5 - 250 * x ^ 3 + 39 * x +
          h * (525 * x ^ 4 - 250 * x ^ 2 + 13 +
            h * (525 * x ^ 3 - 125 * x + h * (315 * x ^ 2 - 25 + h * (105 * x + 15 * h))))) ∧
      anti35P2Cube (x + h) - anti35P2Cube x - h * (35 * (P2_cleared x) ^ 3) =
        h ^ 2 * (2835 * x ^ 5 - 1890 * x ^ 3 + 315 * x +
          h * (4725 * x ^ 4 - 1890 * x ^ 2 + 105 +
            h * (4725 * x ^ 3 - 945 * x + h * (2835 * x ^ 2 - 189 + h * (945 * x + 135 * h))))) ∧
      35 * (P2_cleared x) ^ 2 = 9 * P4_cleared x + 20 * P2_cleared x + 28 ∧
      antiP4 (1 : R) - antiP4 (-1 : R) = 0 ∧
      antiP2P4 (1 : R) - antiP2P4 (-1 : R) = 0 ∧
      anti35P2Cube (1 : R) - anti35P2Cube (-1 : R) = 32 ∧
      (0 : R) < anti35P2Cube (1 : R) - anti35P2Cube (-1 : R) := by
  have h_cube32 : anti35P2Cube (1 : R) - anti35P2Cube (-1 : R) = 32 := by
    dsimp only [anti35P2Cube]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, h_cube32, ?_⟩
  · dsimp only [antiP4, P4_cleared]; ring
  · dsimp only [antiP2P4, P2_cleared, P4_cleared]; ring
  · dsimp only [anti35P2Cube, P2_cleared]; ring
  · dsimp only [P2_cleared, P4_cleared]; ring
  · dsimp only [antiP4]; ring
  · dsimp only [antiP2P4]; ring
  · rw [h_cube32]; norm_num

/-- Kramers polar-cap hexadecapole drive factorization and diamond-to-waist sign transition:
`polarCapP4Cleared(x_f) = x_f (1 - x_f²) (7 x_f² - 3)` vanishes at empty (`x_f = 1`) and full
(`x_f = 0`) shell closures, is strictly positive (`β₄ > 0` lower-shell polar diamond) when
`0 < x_f < 1` and `3 < 7 x_f²`, and is strictly negative (`β₄ < 0` upper-shell waist/necking)
when `0 < x_f < 1` and `7 x_f² < 3`. -/
theorem kramers_polar_cap_p4_sign_transition
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x_low x_high : R)
    (h_low0 : 0 < x_low) (h_low1 : x_low < 1) (h_diamond : 3 < 7 * x_low ^ 2)
    (h_high0 : 0 < x_high) (h_high1 : x_high < 1) (h_waist : 7 * x_high ^ 2 < 3) :
    (∀ xF : R, polarCapP4Cleared xF = xF * (1 - xF ^ 2) * (7 * xF ^ 2 - 3)) ∧
      polarCapP4Cleared (1 : R) = 0 ∧
      polarCapP4Cleared (0 : R) = 0 ∧
      0 < polarCapP4Cleared x_low ∧
      polarCapP4Cleared x_high < 0 := by
  have h_fac : ∀ xF : R, polarCapP4Cleared xF = xF * (1 - xF ^ 2) * (7 * xF ^ 2 - 3) := by
    intro xF
    dsimp only [polarCapP4Cleared, antiP4]
    ring
  have h_one_sub_low : 0 < 1 - x_low ^ 2 := by
    have h1 : 0 < 1 - x_low := by linarith
    have h2 : 0 < 1 + x_low := by linarith
    have heq : 1 - x_low ^ 2 = (1 - x_low) * (1 + x_low) := by ring
    rw [heq]
    exact mul_pos h1 h2
  have h_one_sub_high : 0 < 1 - x_high ^ 2 := by
    have h1 : 0 < 1 - x_high := by linarith
    have h2 : 0 < 1 + x_high := by linarith
    have heq : 1 - x_high ^ 2 = (1 - x_high) * (1 + x_high) := by ring
    rw [heq]
    exact mul_pos h1 h2
  have h_pos_low : 0 < polarCapP4Cleared x_low := by
    rw [h_fac x_low]
    have h12 : 0 < x_low * (1 - x_low ^ 2) := mul_pos h_low0 h_one_sub_low
    have h3 : 0 < 7 * x_low ^ 2 - 3 := by linarith
    exact mul_pos h12 h3
  have h_neg_high : polarCapP4Cleared x_high < 0 := by
    have h12 : 0 < x_high * (1 - x_high ^ 2) := mul_pos h_high0 h_one_sub_high
    have h3 : 0 < 3 - 7 * x_high ^ 2 := by linarith
    have hpos : 0 < -polarCapP4Cleared x_high := by
      have heq : -polarCapP4Cleared x_high = x_high * (1 - x_high ^ 2) * (3 - 7 * x_high ^ 2) := by
        rw [h_fac x_high]; ring
      rw [heq]
      exact mul_pos h12 h3
    linarith
  refine ⟨h_fac, ?_, ?_, h_pos_low, h_neg_high⟩
  · dsimp only [polarCapP4Cleared, antiP4]; ring
  · dsimp only [polarCapP4Cleared, antiP4]; ring

/-- Discrete Racah Wigner–Eckart rank-2 quadrupole weight `3 u² - (4 Ω² - 1)` on odd doubled
magnetic projections `u = 2 r + 1` (`r = 0, …, Ω - 1`). -/
def racahT2Int (om : ℕ) (u : ℤ) : ℤ :=
  3 * u ^ 2 - (4 * (om : ℤ) ^ 2 - 1)

/-- Discrete Racah Wigner–Eckart rank-4 hexadecapole weight
`35 u⁴ - 10 (12 Ω² - 13) u² + 3 (4 Ω² - 1) (4 Ω² - 9)` on odd doubled magnetic projections
`u = 2 r + 1` (`r = 0, …, Ω - 1`). -/
def racahT4Int (om : ℕ) (u : ℤ) : ℤ :=
  35 * u ^ 4 - 10 * (12 * (om : ℤ) ^ 2 - 13) * u ^ 2 +
    3 * (4 * (om : ℤ) ^ 2 - 1) * (4 * (om : ℤ) ^ 2 - 9)

/-- Finite integer summation `∑_{r=0}^{n-1} f(r)` by structural recursion on `n : ℕ`. -/
def sumRangeInt : ℕ → (ℕ → ℤ) → ℤ
  | 0, _ => 0
  | n + 1, f => sumRangeInt n f + f n

/-- Boolean predicate checking discrete trace-zero and rank-2/rank-4 orthogonality on a subshell
of Kramers half-degeneracy `om`. -/
def checkRacahSubshellOrthogonality (om : ℕ) : Bool :=
  let s2 := sumRangeInt om (fun r => racahT2Int om (2 * (r : ℤ) + 1))
  let s4 := sumRangeInt om (fun r => racahT4Int om (2 * (r : ℤ) + 1))
  let s24 := sumRangeInt om (fun r =>
    racahT2Int om (2 * (r : ℤ) + 1) * racahT4Int om (2 * (r : ℤ) + 1))
  decide (s2 = 0 ∧ s4 = 0 ∧ s24 = 0)

/-- Exact discrete Racah trace-zero and quadrupole–hexadecapole orthogonality across all physical
Mayer–Jensen subshell half-degeneracies `Ω ∈ {1, 2, 3, 4, 5, 6, 7}` (`s_{1/2}` through `i_{13/2}`),
plus identical Wigner–Eckart vanishing of rank-4 hexadecapole moments on `j = 1/2` (`Ω = 1`) and
`j = 3/2` (`Ω = 2`). -/
theorem racah_discrete_quadrupole_hexadecapole_orthogonality :
    (List.all [1, 2, 3, 4, 5, 6, 7] checkRacahSubshellOrthogonality) = true ∧
      racahT4Int 1 1 = 0 ∧
      racahT4Int 2 1 = 0 ∧
      racahT4Int 2 3 = 0 := by
  decide

/-! ## §2. Coupled 2D `(β₂, β₄)` Quadratic Relaxation, Prolate–Oblate Skewness, & `Q_α` Lift (`M2`) -/

/-- `2 K₄`-cleared coupled 2D `(β₂, β₄)` hexadecapole deformation energy functional
`(K₄ β₄)² - 2 (f₄ + γ β₂²) (K₄ β₄)` with positive stiffness `K₄`, linear shell hexadecapole drive
`f₄`, and anharmonic liquid-drop `β₂² β₄` coupling `γ`. -/
def cleared2K4HexadecapoleEnergy {R : Type*} [CommRing R] (K4 f4 gamma b2 b4 : R) : R :=
  (K4 * b4) ^ 2 - 2 * (f4 + gamma * b2 ^ 2) * (K4 * b4)

/-- `2 K₄`-cleared relaxed minimum energy `-(f₄ + γ β₂²)² ≤ 0` attained at `K₄ β₄ = f₄ + γ β₂²`. -/
def cleared2K4RelaxedMinEnergy {R : Type*} [CommRing R] (f4 gamma b2 : R) : R :=
  -(f4 + gamma * b2 ^ 2) ^ 2

/-- `2 K₄`-cleared positive binding-energy gain `(f₄ + γ β₂²)² ≥ 0` from hexadecapole relaxation. -/
def cleared2K4RelaxedBindingGain {R : Type*} [CommRing R] (f4 gamma b2 : R) : R :=
  (f4 + gamma * b2 ^ 2) ^ 2

/-- Cleared cubic quadrupole potential `K₂ β₂² - c₃ β₂³` comparing prolate (`+β₂`) and oblate
(`-β₂`) deformation minima. -/
def cubicQuadrupoleSkewEnergy {R : Type*} [CommRing R] (K2 c3 b2 : R) : R :=
  K2 * b2 ^ 2 - c3 * b2 ^ 3

/-- Coupled `(β₂, β₄)` relaxation lowering, spherical closure vanishing, strictly positive
four-nucleon `Q_α` differential shift, and prolate–oblate cubic skewness difference:
1. Complete-the-square identity `E_{2 K₄}(β₂, β₄) = (K₄ β₄ - f_{4,eff})² - f_{4,eff}²`;
2. Non-positivity of relaxed energy `ΔE_{β₄} ≤ 0` and optimality `ΔE_{β₄} ≤ E_{2 K₄}(β₂, β₄)`;
3. Exact vanishing at spherical closures `f₄ = 0, β₂ = 0`;
4. Strictly positive four-nucleon `Q_α` shift `ΔE_{β₄}(parent) - ΔE_{β₄}(daughter) > 0` whenever
   parent effective hexadecapole drive is smaller in square than daughter's (`f_{4,par}² < f_{4,dau}²`,
   e.g. parent closer to doubly-magic `²⁰⁸Pb` than mid-shell daughter);
5. Quadratic invariance `(-β₂)² = β₂²` and cubic skewness gap `E(-β₂) - E(+β₂) = 2 c₃ β₂³ > 0`. -/
theorem coupled_beta2_beta4_relaxation_and_qalpha_lift
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (K4 f4 gamma b2 b4 f4_par b2_par f4_dau b2_dau K2 c3 : R)
    (h_closer_to_closure :
      (f4_par + gamma * b2_par ^ 2) ^ 2 < (f4_dau + gamma * b2_dau ^ 2) ^ 2)
    (hc3_pos : 0 < c3) (hb2_pos : 0 < b2) :
    cleared2K4HexadecapoleEnergy K4 f4 gamma b2 b4 =
        (K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 + cleared2K4RelaxedMinEnergy f4 gamma b2 ∧
      cleared2K4RelaxedMinEnergy f4 gamma b2 ≤ 0 ∧
      cleared2K4RelaxedMinEnergy f4 gamma b2 ≤
        cleared2K4HexadecapoleEnergy K4 f4 gamma b2 b4 ∧
      cleared2K4RelaxedBindingGain (0 : R) gamma (0 : R) = 0 ∧
      cleared2K4RelaxedMinEnergy f4_par gamma b2_par -
          cleared2K4RelaxedMinEnergy f4_dau gamma b2_dau =
        cleared2K4RelaxedBindingGain f4_dau gamma b2_dau -
          cleared2K4RelaxedBindingGain f4_par gamma b2_par ∧
      0 < cleared2K4RelaxedMinEnergy f4_par gamma b2_par -
          cleared2K4RelaxedMinEnergy f4_dau gamma b2_dau ∧
      (-b2) ^ 2 = b2 ^ 2 ∧
      cubicQuadrupoleSkewEnergy K2 c3 (-b2) - cubicQuadrupoleSkewEnergy K2 c3 b2 =
        2 * c3 * b2 ^ 3 ∧
      0 < cubicQuadrupoleSkewEnergy K2 c3 (-b2) - cubicQuadrupoleSkewEnergy K2 c3 b2 := by
  have h_sq_id :
      cleared2K4HexadecapoleEnergy K4 f4 gamma b2 b4 =
        (K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 + cleared2K4RelaxedMinEnergy f4 gamma b2 := by
    dsimp only [cleared2K4HexadecapoleEnergy, cleared2K4RelaxedMinEnergy]; ring
  have h_min_nonpos : cleared2K4RelaxedMinEnergy f4 gamma b2 ≤ 0 := by
    dsimp only [cleared2K4RelaxedMinEnergy]
    have hsq : 0 ≤ (f4 + gamma * b2 ^ 2) ^ 2 := sq_nonneg (f4 + gamma * b2 ^ 2)
    linarith
  have h_min_opt :
      cleared2K4RelaxedMinEnergy f4 gamma b2 ≤
        cleared2K4HexadecapoleEnergy K4 f4 gamma b2 b4 := by
    rw [h_sq_id]
    have hsq : 0 ≤ (K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 :=
      sq_nonneg (K4 * b4 - (f4 + gamma * b2 ^ 2))
    linarith
  have h_qalpha_eq :
      cleared2K4RelaxedMinEnergy f4_par gamma b2_par -
          cleared2K4RelaxedMinEnergy f4_dau gamma b2_dau =
        cleared2K4RelaxedBindingGain f4_dau gamma b2_dau -
          cleared2K4RelaxedBindingGain f4_par gamma b2_par := by
    dsimp only [cleared2K4RelaxedMinEnergy, cleared2K4RelaxedBindingGain]; ring
  have h_qalpha_pos :
      0 < cleared2K4RelaxedMinEnergy f4_par gamma b2_par -
          cleared2K4RelaxedMinEnergy f4_dau gamma b2_dau := by
    rw [h_qalpha_eq]
    dsimp only [cleared2K4RelaxedBindingGain]
    linarith
  have h_cubic_eq :
      cubicQuadrupoleSkewEnergy K2 c3 (-b2) - cubicQuadrupoleSkewEnergy K2 c3 b2 =
        2 * c3 * b2 ^ 3 := by
    dsimp only [cubicQuadrupoleSkewEnergy]; ring
  have h_cubic_pos :
      0 < cubicQuadrupoleSkewEnergy K2 c3 (-b2) - cubicQuadrupoleSkewEnergy K2 c3 b2 := by
    rw [h_cubic_eq]
    have h2c : 0 < 2 * c3 := by linarith
    have hb3 : 0 < b2 ^ 3 := pow_pos hb2_pos 3
    exact mul_pos h2c hb3
  refine ⟨h_sq_id, h_min_nonpos, h_min_opt, ?_, h_qalpha_eq, h_qalpha_pos, by ring,
    h_cubic_eq, h_cubic_pos⟩
  dsimp only [cleared2K4RelaxedBindingGain]; ring

/-! ## §3. Cleared Otsuka `j_> / j_<` Spin-Orbit Tensor-Monopole Sum Rule & `Q_α` Slope (`M3`) -/

/-- Cleared Otsuka tensor-monopole shift `-ℓ c` on a spin-aligned `j_> = ℓ + 1/2` partner. -/
def otsukaDeltaVAligned {R : Type*} [CommRing R] (l c : R) : R :=
  -l * c

/-- Cleared Otsuka tensor-monopole shift `(ℓ + 1) c` on a spin-antialigned `j_< = ℓ - 1/2` partner. -/
def otsukaDeltaVAntialigned {R : Type*} [CommRing R] (l c : R) : R :=
  (l + 1) * c

/-- Cross-shell proton-hole × neutron-particle Otsuka monopole binding contribution
`V_Ots * h_p * u_n` across filling of a `j_>` proton subshell (`h_p = Z_magic - Z` holes). -/
def otsukaCrossShellHoleBinding {R : Type*} [CommRing R] (vOts h_p u_n : R) : R :=
  vOts * h_p * u_n

/-- Exact Otsuka `j_> / j_<` spin-weighted tensor-monopole sum rules (`(ℓ + 1) ΔV_> + ℓ ΔV_< = 0`
and `(2 ℓ + 2) ΔV_> + 2 ℓ ΔV_< = 0`, guaranteeing zero central shift across any spin-saturated
`LS` shell closure) together with closed-shell `h_p = 0` vanishing and strictly positive linear
four-nucleon `Q_α` lift `2 V_Ots u_n > 0` across filling of a `j_>` proton subshell (`h_p + 2 → h_p`
as `Z : 64 → 82`). -/
theorem otsuka_spin_orbit_monopole_sum_rule_and_qalpha_slope
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (l c vOts h_p u_n u_n_dau : R)
    (hv_pos : 0 < vOts) (hh_nonneg : 0 ≤ h_p) (hu_pos : 0 < u_n) (hu_le : u_n ≤ u_n_dau) :
    (l + 1) * otsukaDeltaVAligned l c + l * otsukaDeltaVAntialigned l c = 0 ∧
      (2 * l + 2) * otsukaDeltaVAligned l c + (2 * l) * otsukaDeltaVAntialigned l c = 0 ∧
      otsukaCrossShellHoleBinding vOts (0 : R) u_n = 0 ∧
      otsukaCrossShellHoleBinding vOts (h_p + 2) u_n -
          otsukaCrossShellHoleBinding vOts h_p u_n = 2 * vOts * u_n ∧
      0 < otsukaCrossShellHoleBinding vOts (h_p + 2) u_n -
          otsukaCrossShellHoleBinding vOts h_p u_n ∧
      0 < otsukaCrossShellHoleBinding vOts (h_p + 2) u_n_dau -
          otsukaCrossShellHoleBinding vOts h_p u_n := by
  have h_const_diff :
      otsukaCrossShellHoleBinding vOts (h_p + 2) u_n -
          otsukaCrossShellHoleBinding vOts h_p u_n = 2 * vOts * u_n := by
    dsimp only [otsukaCrossShellHoleBinding]; ring
  have h_const_pos : 0 < 2 * vOts * u_n := by
    have h2v : 0 < 2 * vOts := by linarith
    exact mul_pos h2v hu_pos
  have h_gen_pos :
      0 < otsukaCrossShellHoleBinding vOts (h_p + 2) u_n_dau -
          otsukaCrossShellHoleBinding vOts h_p u_n := by
    have h_decomp :
        otsukaCrossShellHoleBinding vOts (h_p + 2) u_n_dau -
            otsukaCrossShellHoleBinding vOts h_p u_n =
          2 * vOts * u_n + vOts * (h_p + 2) * (u_n_dau - u_n) := by
      dsimp only [otsukaCrossShellHoleBinding]; ring
    rw [h_decomp]
    have h_hp2 : 0 ≤ h_p + 2 := by linarith
    have h_du : 0 ≤ u_n_dau - u_n := by linarith
    have h_vh : 0 ≤ vOts * (h_p + 2) := mul_nonneg (le_of_lt hv_pos) h_hp2
    have h_extra : 0 ≤ vOts * (h_p + 2) * (u_n_dau - u_n) := mul_nonneg h_vh h_du
    linarith
  refine ⟨?_, ?_, ?_, h_const_diff, ?_, h_gen_pos⟩
  · dsimp only [otsukaDeltaVAligned, otsukaDeltaVAntialigned]; ring
  · dsimp only [otsukaDeltaVAligned, otsukaDeltaVAntialigned]; ring
  · dsimp only [otsukaCrossShellHoleBinding]; ring
  · rw [h_const_diff]; exact h_const_pos

/-! ## §3b. Plan Step 3 Negative Theorem: Deformed `(β₂*, β₄*)` Shell Energy Does Not Factor Through Spherical `δE(0) · d(θ)` Damping -/

/-- General polynomial deformed `(β₂, β₄)` shell functional over `[CommRing R]` whose spherical
evaluation at `(β₂, β₄) = (0, 0)` equals `dE0`. -/
def deformedShellFunctional {R : Type*} [CommRing R]
    (dE0 f2 f4 c22 c44 gamma b2 b4 : R) : R :=
  dE0 - f2 * b2 - f4 * b4 + c22 * b2 ^ 2 + c44 * b4 ^ 2 - gamma * b2 ^ 2 * b4

/-- **Plan Step 3 Negative Theorem (General `[CommRing R]` Non-Factorization):**
1. At spherical shape `(0, 0)`, `deformedShellFunctional` evaluates identically to `dE0`.
2. Whenever the deformed shift at `(b2_star, b4_star)` is non-zero (i.e.
   `deformedShellFunctional 0 f2 f4 c22 c44 gamma b2_star b4_star ≠ 0`), there exists **no**
   spherical damping function `d : R → R` (standing for `exp(-θ²)` or any function of `(b2_star, b4_star)`)
   such that `deformedShellFunctional dE0 ... b2_star b4_star = dE0 * d (b2_star ^ 2)` for all `dE0`.
3. Concrete `ℤ` counterexample at `(dE0, f2, f4, c22, c44, gamma, b2_star, b4_star) = (0, 2, 1, 1, 1, 1, 1, 1)`:
   spherical shell energy is `0`, every `0 * d_theta = 0`, yet deformed evaluation equals `-2 ≠ 0`. -/
theorem deformed_shell_not_spherical_damping_over_ring
    {R : Type*} [CommRing R]
    (f2 f4 c22 c44 gamma b2_star b4_star : R)
    (h_nontriv : deformedShellFunctional (0 : R) f2 f4 c22 c44 gamma b2_star b4_star ≠ 0) :
    (∀ dE0 : R, deformedShellFunctional dE0 f2 f4 c22 c44 gamma 0 0 = dE0) ∧
      (∀ d_theta : R,
        deformedShellFunctional (0 : R) f2 f4 c22 c44 gamma b2_star b4_star ≠ (0 : R) * d_theta) ∧
      (¬ ∃ d : R → R, ∀ dE0 : R,
        deformedShellFunctional dE0 f2 f4 c22 c44 gamma b2_star b4_star = dE0 * d (b2_star ^ 2)) ∧
      deformedShellFunctional (0 : ℤ) 2 1 1 1 1 0 0 = 0 ∧
      deformedShellFunctional (0 : ℤ) 2 1 1 1 1 1 1 = -2 := by
  have h_sph : ∀ dE0 : R, deformedShellFunctional dE0 f2 f4 c22 c44 gamma 0 0 = dE0 := by
    intro dE0
    dsimp only [deformedShellFunctional]; ring
  have h_point : ∀ d_theta : R,
      deformedShellFunctional (0 : R) f2 f4 c22 c44 gamma b2_star b4_star ≠ (0 : R) * d_theta := by
    intro d_theta
    rw [zero_mul]
    exact h_nontriv
  have h_no_factor : ¬ ∃ d : R → R, ∀ dE0 : R,
      deformedShellFunctional dE0 f2 f4 c22 c44 gamma b2_star b4_star = dE0 * d (b2_star ^ 2) := by
    rintro ⟨d, hd⟩
    have h0 := hd 0
    rw [zero_mul] at h0
    exact h_nontriv h0
  refine ⟨h_sph, h_point, h_no_factor, ?_, ?_⟩
  · decide
  · decide

/-- **Plan Step 3 Ordered-Ring Specialization (Equilibrium `(β₂*, β₄*)` Stabilization & Sign-Flip Obstruction):**
1. At spherical shell node `dE0 = 0` with non-zero effective hexadecapole drive
   `f4 + gamma * b2_star ^ 2 ≠ 0`, `2 K₄`-cleared equilibrium shell+hexadecapole energy
   `(0 : R) + cleared2K4RelaxedMinEnergy f4 gamma b2_star = -(f4 + gamma * b2_star ^ 2)² < 0` is
   strictly negative (strictly binding), whereas `0 * d_theta = 0` for every spherical damping factor
   `d_theta : R`.
2. Furthermore, for any non-negative damping factor `0 ≤ d_theta` (such as `exp(-θ²) > 0`) and
   anti-binding spherical mid-shell shell-binding value `dB_sph ≤ 0`, `dB_sph * d_theta ≤ 0` cannot
   attain positive deformed shell binding `0 < dB_def`. -/
theorem equilibrium_beta2_beta4_stabilization_and_sign_flip_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (f4 gamma b2_star d_theta dB_sph : R)
    (h_drive_nz : f4 + gamma * b2_star ^ 2 ≠ 0)
    (hd_nonneg : 0 ≤ d_theta) (h_midshell_anti : dB_sph ≤ 0) :
    (0 : R) + cleared2K4RelaxedMinEnergy f4 gamma b2_star < 0 ∧
      (0 : R) + cleared2K4RelaxedMinEnergy f4 gamma b2_star ≠ (0 : R) * d_theta ∧
      dB_sph * d_theta ≤ 0 := by
  have h_sq_pos : 0 < (f4 + gamma * b2_star ^ 2) ^ 2 := by
    rcases lt_or_gt_of_ne h_drive_nz with hneg | hpos
    · have hpos' : 0 < -(f4 + gamma * b2_star ^ 2) := by linarith
      have heq : (f4 + gamma * b2_star ^ 2) ^ 2 = (-(f4 + gamma * b2_star ^ 2)) ^ 2 := by ring
      rw [heq]
      exact pow_pos hpos' 2
    · exact pow_pos hpos 2
  have h_eq_neg : (0 : R) + cleared2K4RelaxedMinEnergy f4 gamma b2_star < 0 := by
    dsimp only [cleared2K4RelaxedMinEnergy]
    linarith
  have h_ne_damp : (0 : R) + cleared2K4RelaxedMinEnergy f4 gamma b2_star ≠ (0 : R) * d_theta := by
    rw [zero_mul]
    exact ne_of_lt h_eq_neg
  have h_anti : dB_sph * d_theta ≤ 0 := by
    have h_neg_nonneg : 0 ≤ (-dB_sph) * d_theta :=
      mul_nonneg (by linarith) hd_nonneg
    linarith
  exact ⟨h_eq_neg, h_ne_damp, h_anti⟩

/-- **Brack–Strutinsky Variational Ground-State Envelope (`max sh_sph sh_def`):**
Under ground-state shape minimization (`DeformedShellQuadrupole.DeformedShellSelectionHypothesis`),
total deformed shell-plus-stiffness binding `max sh_sph sh_def` never drops below spherical binding
`sh_sph`, strictly retains spherical magic-adjacent stability when candidate damping would lose
binding (`sh_def < sh_sph`), strictly selects deformed stabilization when `sh_sph < sh_def`, and
thereby lifts daughter binding relative to unprojected damping by `sh_sph - sh_def > 0`. -/
theorem brack_variational_deformed_floor_and_qalpha_repair
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (sh_sph_dau sh_def_dau sh_open_sph sh_open_def : R)
    (h_magic_adj : sh_def_dau < sh_sph_dau)
    (h_midshell_gain : sh_open_sph < sh_open_def) :
    sh_sph_dau ≤ max sh_sph_dau sh_def_dau ∧
      max sh_sph_dau sh_def_dau = sh_sph_dau ∧
      0 < max sh_sph_dau sh_def_dau - sh_def_dau ∧
      max sh_open_sph sh_open_def = sh_open_def ∧
      sh_open_sph < max sh_open_sph sh_open_def := by
  have h1 : max sh_sph_dau sh_def_dau = sh_sph_dau := max_eq_left (le_of_lt h_magic_adj)
  have h2 : max sh_open_sph sh_open_def = sh_open_def := max_eq_right (le_of_lt h_midshell_gain)
  refine ⟨le_max_left _ _, h1, ?_, h2, ?_⟩
  · rw [h1]; linarith
  · rw [h2]; exact h_midshell_gain

/-! ## §4. Zero-Instance Conditional Nuclear Realization Class & Master Theorem Package -/

/-- Zero-instance (`0` global `instance` declarations) Stage-`T2` premise class formalizing the
conditional physical realization hypotheses (`conj:hexadecapole-and-heavy-monopole-qalpha-hypothesis`):
positive hexadecapole macroscopic stiffness `0 < K₄`, positive liquid-drop anharmonic `β₂² β₄`
coupling `0 < γ₂₂₄`, positive prolate–oblate cubic skewness scale `0 < c₃`, and positive zero-fit
pion-exchange Otsuka tensor-monopole scale `0 < V_Ots(q₀)`. -/
class HexadecapoleAndHeavyMonopoleQAlphaPremises
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Cleared hexadecapole macroscopic stiffness `K₄ > 0`. -/
  hexadecapoleStiffness : R
  /-- Cleared anharmonic `β₂² β₄` liquid-drop coupling `γ₂₂₄ > 0`. -/
  anharmonicCoupling224 : R
  /-- Cleared prolate–oblate cubic quadrupole skewness coefficient `c₃ > 0`. -/
  cubicSkewnessScale : R
  /-- Cleared pion-exchange Otsuka spin–isospin tensor monopole scale `V_Ots(q₀) > 0`. -/
  otsukaMonopoleScale : R
  h_k4_pos : 0 < hexadecapoleStiffness
  h_gamma_pos : 0 < anharmonicCoupling224
  h_c3_pos : 0 < cubicSkewnessScale
  h_otsuka_pos : 0 < otsukaMonopoleScale

/-- Constructive `ℤ` consistency witness (`def`, NOT a global `instance`) certifying non-vacuity
of `HexadecapoleAndHeavyMonopoleQAlphaPremises`. -/
def trivialModelHexadecapoleAndHeavyMonopoleQAlpha :
    HexadecapoleAndHeavyMonopoleQAlphaPremises ℤ where
  hexadecapoleStiffness := 10
  anharmonicCoupling224 := 3
  cubicSkewnessScale := 2
  otsukaMonopoleScale := 12
  h_k4_pos := by decide
  h_gamma_pos := by decide
  h_c3_pos := by decide
  h_otsuka_pos := by decide

/-- **Master Stage-`T2` Package Theorem (`thm:hexadecapole-and-heavy-monopole-qalpha`):**
Bundles cleared Legendre `P₂, P₄` integral moments, Kramers polar-cap diamond-to-waist sign flip,
and discrete Racah rank-2/rank-4 subshell orthogonality (`M1`); coupled 2D `(β₂, β₄)` quadratic
relaxation lowering, prolate–oblate cubic skewness, and four-nucleon `Q_α` differential lift (`M2`);
the cleared Otsuka `j_> / j_<` spin–orbit tensor-monopole sum rule with sub-lead `Z : 64 → 82`
linear `Q_α` slope enhancement (`M3`); and the Plan Step 3 negative theorem proving that deformed
`(β₂*, β₄*)` equilibrium shell energy does not factor through spherical `δE(0) · d(θ)` damping. -/
theorem hexadecapole_and_heavy_monopole_qalpha_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x x_low x_high K4 f4 gamma b2 b4 f4_par b2_par f4_dau b2_dau K2 c3 l c vOts h_p u_n u_n_dau : R)
    (h_low0 : 0 < x_low) (h_low1 : x_low < 1) (h_diamond : 3 < 7 * x_low ^ 2)
    (h_high0 : 0 < x_high) (h_high1 : x_high < 1) (h_waist : 7 * x_high ^ 2 < 3)
    (h_closer : (f4_par + gamma * b2_par ^ 2) ^ 2 < (f4_dau + gamma * b2_dau ^ 2) ^ 2)
    (hc3_pos : 0 < c3) (hb2_pos : 0 < b2)
    (hv_pos : 0 < vOts) (hh_nonneg : 0 ≤ h_p) (hu_pos : 0 < u_n) (hu_le : u_n ≤ u_n_dau) :
    (35 * (P2_cleared x) ^ 2 = 9 * P4_cleared x + 20 * P2_cleared x + 28 ∧
      antiP4 (1 : R) - antiP4 (-1 : R) = 0 ∧
      antiP2P4 (1 : R) - antiP2P4 (-1 : R) = 0 ∧
      anti35P2Cube (1 : R) - anti35P2Cube (-1 : R) = 32 ∧
      0 < polarCapP4Cleared x_low ∧
      polarCapP4Cleared x_high < 0 ∧
      (List.all [1, 2, 3, 4, 5, 6, 7] checkRacahSubshellOrthogonality) = true) ∧
    (cleared2K4RelaxedMinEnergy f4 gamma b2 ≤ 0 ∧
      cleared2K4RelaxedMinEnergy f4 gamma b2 ≤
        cleared2K4HexadecapoleEnergy K4 f4 gamma b2 b4 ∧
      0 < cleared2K4RelaxedMinEnergy f4_par gamma b2_par -
          cleared2K4RelaxedMinEnergy f4_dau gamma b2_dau ∧
      cubicQuadrupoleSkewEnergy K2 c3 (-b2) - cubicQuadrupoleSkewEnergy K2 c3 b2 =
        2 * c3 * b2 ^ 3) ∧
    ((l + 1) * otsukaDeltaVAligned l c + l * otsukaDeltaVAntialigned l c = 0 ∧
      (2 * l + 2) * otsukaDeltaVAligned l c + (2 * l) * otsukaDeltaVAntialigned l c = 0 ∧
      otsukaCrossShellHoleBinding vOts (h_p + 2) u_n -
          otsukaCrossShellHoleBinding vOts h_p u_n = 2 * vOts * u_n ∧
      0 < otsukaCrossShellHoleBinding vOts (h_p + 2) u_n_dau -
          otsukaCrossShellHoleBinding vOts h_p u_n) ∧
    (¬ ∃ d : ℤ → ℤ, ∀ dE0 : ℤ,
      deformedShellFunctional dE0 2 1 1 1 1 1 1 = dE0 * d (1 ^ 2)) := by
  have hm := legendre_hexadecapole_moments_and_anharmonic_coupling x (0 : R)
  have hp := kramers_polar_cap_p4_sign_transition x_low x_high
    h_low0 h_low1 h_diamond h_high0 h_high1 h_waist
  have hr := racah_discrete_quadrupole_hexadecapole_orthogonality
  have hc := coupled_beta2_beta4_relaxation_and_qalpha_lift K4 f4 gamma b2 b4
    f4_par b2_par f4_dau b2_dau K2 c3 h_closer hc3_pos hb2_pos
  have ho := otsuka_spin_orbit_monopole_sum_rule_and_qalpha_slope l c vOts h_p u_n u_n_dau
    hv_pos hh_nonneg hu_pos hu_le
  have hneg := deformed_shell_not_spherical_damping_over_ring (2 : ℤ) 1 1 1 1 1 1 (by decide)
  exact ⟨⟨hm.2.2.2.1, hm.2.2.2.2.1, hm.2.2.2.2.2.1, hm.2.2.2.2.2.2.1, hp.2.2.2.1, hp.2.2.2.2, hr.1⟩,
    ⟨hc.2.1, hc.2.2.1, hc.2.2.2.2.2.1, hc.2.2.2.2.2.2.2.1⟩,
    ⟨ho.1, ho.2.1, ho.2.2.2.1, ho.2.2.2.2.2⟩,
    hneg.2.2.1⟩

end QOU.Nuclear.HexadecapoleAndHeavyMonopoleQAlpha
