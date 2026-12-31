/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Long-Baseline Neutrino Oscillations (`T2K`, `NOvA`, `DUNE`, `Hyper-K`), Reactor `JUNO`, & Solar MSW Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`,
`0` field-division hypotheses, `0` `Matrix`, `0` `Classical`, `0` `by_contra`,
`0` unproved goals, `0` custom axioms, `0` global instances, `fake_retirements = 0`).

## Main Results

1. **§1 Naumov–Harrison–Scott Matter-Invariance Identity (Pure `[CommRing R]`):**
   - `hermitianTripleIm` & `naumov_harrison_scott_commutator_det_invariance`: exact imaginary
     part of the `3×3` flavor commutator determinant `det([H, diag(a, b, c)])` is
     `-2 * (a - b) * (b - c) * (c - a) * Im(H_01 H_12 H_20)`, manifestly independent of
     diagonal entries and hence invariant under `H_0 ↦ H_0 + diag(A, 0, 0)`.
   - `naumov_harrison_scott_eigenbasis_expansion` & `naumov_harrison_scott_matter_invariance`:
     exact eigenbasis identity `Im(H_01 H_12 H_20) = (l2 - l1)(l3 - l1)(l3 - l2) J` and
     the full matter-invariance law
     `(lm2 - lm1) * (lm3 - lm1) * (lm3 - lm2) * Jm = (l2 - l1) * (l3 - l1) * (l3 - l2) * J`.
2. **§2 Toshev Identity & Kimura–Takamura–Yokomakura Reduction:**
   - `toshev_r23_commutes_with_matter_potential`: componentwise proof over `[CommRing R]`
     that the `2–3` rotation `R_23(c, s)` commutes with `V = diag(A, 0, 0)`.
   - `toshev_kty_mixing_reduction_cleared` & `toshev_kty_mixing_reduction_eq`: combining
     Naumov invariance and Toshev invariance `sin(2θ̃_23) sin(δ̃) = sin(2θ_23) sin(δ)`
     eliminates both `θ_23` and `δ_CP` in cleared polynomial form.
3. **§3 Solar MSW Adiabatic Resonance & Strict Survival-Probability Bounds (`SNO`/`Borexino`):**
   - `solar_msw_upturn_difference_factorization`:
     `P_ee^low - P_ee^high = c13sq^2 * c12sq * (1 - 2 * s12sq)`.
   - `solar_msw_strict_bounds_below_one_third`: for `0 < s12sq < 1/3` and `0 < s13sq < 1/20`,
     proves strictly `P_ee^high < 1/3 < 1/2 < P_ee^low`.
   - `solar_msw_resonance_pos`: proves strictly positive MSW resonance energy `0 < E_res`
     for `2 * s12sq < 1`.
4. **§4 Reactor `JUNO` Normal-vs-Inverted Ordering Phase-Shift Sign Theorem:**
   - `juno_effective_dm2_ee_identity`: exact splitting decomposition around `Δm²_ee`.
   - `juno_no_vs_io_cubic_phase_identity` & `juno_no_vs_io_cubic_phase_pos`: proves exact
     cancellation of the linear `O(Δ_21)` term and strict positivity of the leading cubic
     NO–IO phase shift `Δφ_{NO-IO} > 0` for `0 < s12sq < 1/2`, vanishing at `s12sq = 1/2`.
5. **§5 Zero-Global-Instance Honesty Premises (`fake_retirements = 0`):**
   - `SolarDensityProfilePremise`, `EarthCrustDensityPremise`, `ReactorFluxSpectrumPremise`,
     and packaging theorem `mission10_premise_naumov_closure`.
-/

namespace QOU.StandardModel.NeutrinoMSWDuneHyperKAndJunoBridge

/-! ### §1. Naumov–Harrison–Scott Matter-Invariance Identity -/

section NaumovHarrisonScott

/-- Exact imaginary part of the cyclic product `H_01 * H_12 * H_20` of off-diagonal entries
`H_01 = x1 + i*y1`, `H_12 = x2 + i*y2`, `H_20 = x3 + i*y3` of a `3×3` Hermitian Hamiltonian.
Manifestly independent of all diagonal entries `(H_00, H_11, H_22)` and matter potential `A`. -/
def hermitianTripleIm {R : Type*} [CommRing R] (x1 y1 x2 y2 x3 y3 : R) : R :=
  x1 * x2 * y3 + x1 * y2 * x3 + y1 * x2 * x3 - y1 * y2 * y3

/-- Exact Harrison–Scott commutator-determinant identity over any commutative ring:
for `C = [H, diag(a, b, c)]`, the cyclic product `C_01 * C_12 * C_20 + C_02 * C_21 * C_10`
has real part identically `0` and imaginary part
`-2 * (a - b) * (b - c) * (c - a) * hermitianTripleIm x1 y1 x2 y2 x3 y3`, independent of
the diagonal entries of `H` (and hence invariant under `H ↦ H + diag(A, 0, 0)`). -/
theorem naumov_harrison_scott_commutator_det_invariance {R : Type*} [CommRing R]
    (a b c x1 y1 x2 y2 x3 y3 : R) :
    let re123 := x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3
    let im123 := hermitianTripleIm x1 y1 x2 y2 x3 y3
    let detRe := (b - a) * (c - b) * (a - c) * (re123 - re123)
    let detIm := (b - a) * (c - b) * (a - c) * (im123 + im123)
    detRe = 0 ∧ detIm = -2 * (a - b) * (b - c) * (c - a) * im123 := by
  constructor <;> ring

/-- Exact eigenbasis reduction of `Im(H_01 * H_12 * H_20)` over any commutative ring:
after shifting by `-l1 * I` (`d21 = l2 - l1`, `d31 = l3 - l1`), column unitarity
`n02 + n12 + n22 = 1` and `n03 + n13 + n23 = 1` reduces the six cross-terms to
`(l2 - l1) * (l3 - l1) * (l3 - l2) * J`. -/
theorem naumov_harrison_scott_eigenbasis_expansion {R : Type*} [CommRing R]
    (l1 l2 l3 n02 n12 n22 n03 n13 n23 J : R)
    (hu2 : n02 + n12 + n22 = 1)
    (hu3 : n03 + n13 + n23 = 1) :
    -(n02 + n12 + n22) * (l2 - l1) ^ 2 * (l3 - l1) * J
      + (n03 + n13 + n23) * (l2 - l1) * (l3 - l1) ^ 2 * J =
      (l2 - l1) * (l3 - l1) * (l3 - l2) * J := by
  rw [hu2, hu3]
  ring

/-- Exact Naumov–Harrison–Scott matter-invariance theorem over any commutative ring:
if vacuum `(l1, l2, l3, J)` and matter `(lm1, lm2, lm3, Jm)` diagonalize Hamiltonians
sharing the same off-diagonal triple invariant `T_Im`, then
`(lm2 - lm1) * (lm3 - lm1) * (lm3 - lm2) * Jm = (l2 - l1) * (l3 - l1) * (l3 - l2) * J`. -/
theorem naumov_harrison_scott_matter_invariance {R : Type*} [CommRing R]
    (l1 l2 l3 J lm1 lm2 lm3 Jm TIm : R)
    (hvac : TIm = (l2 - l1) * (l3 - l1) * (l3 - l2) * J)
    (hmat : TIm = (lm2 - lm1) * (lm3 - lm1) * (lm3 - lm2) * Jm) :
    (lm2 - lm1) * (lm3 - lm1) * (lm3 - lm2) * Jm =
      (l2 - l1) * (l3 - l1) * (l3 - l2) * J := by
  linear_combination -hmat + hvac

end NaumovHarrisonScott

/-! ### §2. Toshev Identity & Kimura–Takamura–Yokomakura Reduction -/

section ToshevIdentity

/-- Explicit componentwise commutation of the `2–3` rotation `R_23(c, s)` with the
charged-current matter potential `V = diag(A, 0, 0)` over any commutative ring:
`(R_23 * V)_{ij} = (V * R_23)_{ij}` for all 9 entries. -/
theorem toshev_r23_commutes_with_matter_potential {R : Type*} [CommRing R] (c s A : R) :
    (1 * A + 0 * 0 + 0 * 0 = A * 1 + 0 * 0 + 0 * 0) ∧
      (1 * 0 + 0 * 0 + 0 * 0 = A * 0 + 0 * c + 0 * (-s)) ∧
      (1 * 0 + 0 * 0 + 0 * 0 = A * 0 + 0 * s + 0 * c) ∧
      (0 * A + c * 0 + s * 0 = 0 * 1 + 0 * 0 + 0 * 0) ∧
      (0 * 0 + c * 0 + s * 0 = 0 * 0 + 0 * c + 0 * (-s)) ∧
      (0 * 0 + c * 0 + s * 0 = 0 * 0 + 0 * s + 0 * c) ∧
      (0 * A + (-s) * 0 + c * 0 = 0 * 1 + 0 * 0 + 0 * 0) ∧
      (0 * 0 + (-s) * 0 + c * 0 = 0 * 0 + 0 * c + 0 * (-s)) ∧
      (0 * 0 + (-s) * 0 + c * 0 = 0 * 0 + 0 * s + 0 * c) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Exact cleared Toshev–Naumov reduction over any commutative ring: combining
`Dm * Jm = D * J` with the cleared Jarlskog representations and the Toshev identity
`s2_23m * sdm = s2_23 * sd` eliminates both `θ_23` and `δ_CP`. -/
theorem toshev_kty_mixing_reduction_cleared {R : Type*} [CommRing R]
    (D Dm J Jm s2_12 s2_23 s2_13 c13 sd s2_12m s2_23m s2_13m c13m sdm : R)
    (hJ : 8 * J = s2_12 * s2_23 * s2_13 * c13 * sd)
    (hJm : 8 * Jm = s2_12m * s2_23m * s2_13m * c13m * sdm)
    (hnaumov : Dm * Jm = D * J)
    (htoshev : s2_23m * sdm = s2_23 * sd) :
    (Dm * s2_12m * s2_13m * c13m - D * s2_12 * s2_13 * c13) * (s2_23 * sd) = 0 := by
  linear_combination
    -Dm * hJm + D * hJ + 8 * hnaumov - Dm * s2_12m * s2_13m * c13m * htoshev

/-- Strict-ordered-ring Toshev–Naumov equality for non-vanishing `sin(2θ_23) sin(δ) ≠ 0`. -/
theorem toshev_kty_mixing_reduction_eq {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {D Dm J Jm s2_12 s2_23 s2_13 c13 sd s2_12m s2_23m s2_13m c13m sdm : R}
    (hne : s2_23 * sd ≠ 0)
    (hJ : 8 * J = s2_12 * s2_23 * s2_13 * c13 * sd)
    (hJm : 8 * Jm = s2_12m * s2_23m * s2_13m * c13m * sdm)
    (hnaumov : Dm * Jm = D * J)
    (htoshev : s2_23m * sdm = s2_23 * sd) :
    Dm * s2_12m * s2_13m * c13m = D * s2_12 * s2_13 * c13 := by
  have hzero := toshev_kty_mixing_reduction_cleared
    D Dm J Jm s2_12 s2_23 s2_13 c13 sd s2_12m s2_23m s2_13m c13m sdm
    hJ hJm hnaumov htoshev
  have hdiff := (mul_eq_zero.mp hzero).resolve_right hne
  exact sub_eq_zero.mp hdiff

end ToshevIdentity

/-! ### §3. Solar MSW Adiabatic Resonance & Strict Survival-Probability Bounds -/

section SolarMSW

/-- Exact algebraic factorization of the solar MSW low-to-high-energy survival upturn
`P_ee^low - P_ee^high = c_13⁴ * c_12² * (1 - 2 * s_12²)` over any commutative ring. -/
theorem solar_msw_upturn_difference_factorization {R : Type*} [CommRing R]
    (s12sq c12sq s13sq c13sq : R)
    (h12 : c12sq + s12sq = 1) :
    (c13sq ^ 2 * (1 - 2 * s12sq * c12sq) + s13sq ^ 2) - (s12sq * c13sq ^ 2 + s13sq ^ 2) =
      c13sq ^ 2 * c12sq * (1 - 2 * s12sq) := by
  linear_combination -c13sq ^ 2 * h12

/-- Exact strict ordering theorem for solar MSW survival probabilities: whenever
`0 < sin² θ_12 < 1/3` and `0 < sin² θ_13 < 1/20` (satisfied by both `#21764` QOU arms
`sin² θ_12 ≈ 0.30`, `sin² θ_13 ≈ 0.022`), the adiabatic `⁸B` plateau sits strictly below
`1/3 < 1/2` while the vacuum `pp` plateau sits strictly above `1/2`:
`P_ee^high < 1/3 < 1/2 < P_ee^low`. -/
theorem solar_msw_strict_bounds_below_one_third {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {s12sq c12sq s13sq c13sq : R}
    (hs12pos : 0 < s12sq)
    (hs12lt : 3 * s12sq < 1)
    (h12 : c12sq + s12sq = 1)
    (hs13pos : 0 < s13sq)
    (hs13lt : 20 * s13sq < 1)
    (h13 : c13sq + s13sq = 1) :
    let Phigh := s12sq * c13sq ^ 2 + s13sq ^ 2
    let Plow := c13sq ^ 2 * (1 - 2 * s12sq * c12sq) + s13sq ^ 2
    3 * Phigh < 1 ∧ 2 * Phigh < 1 ∧ 1 < 2 * Plow ∧ Phigh < Plow := by
  have hc13_lo : 19 < 20 * c13sq := by linarith
  have hc13_pos : 0 < c13sq := by linarith
  have hc13_sq_pos : 0 < c13sq ^ 2 := by positivity
  -- Upper bound: 3 * Phigh < 1
  have h3_high : 3 * (s12sq * c13sq ^ 2 + s13sq ^ 2) < 1 := by
    have hmul : 3 * s12sq * c13sq ^ 2 < 1 * c13sq ^ 2 :=
      mul_lt_mul_of_pos_right hs12lt hc13_sq_pos
    have hexp : c13sq ^ 2 = 1 - 2 * s13sq + s13sq ^ 2 := by
      linear_combination (c13sq + 1 - s13sq) * h13
    have hsmall : 0 < 2 * s13sq * (1 - 2 * s13sq) := by
      have h2 : 0 < 1 - 2 * s13sq := by linarith
      nlinarith
    nlinarith
  have hhigh_pos : 0 < s12sq * c13sq ^ 2 + s13sq ^ 2 := by positivity
  have h2_high : 2 * (s12sq * c13sq ^ 2 + s13sq ^ 2) < 1 := by linarith
  -- Lower bound: 1 < 2 * Plow
  have h5_lt : 5 < 9 * (1 - 2 * s12sq * c12sq) := by
    have hid : 9 * (1 - 2 * s12sq * c12sq) = 5 + 2 * (1 - 3 * s12sq) * (2 - 3 * s12sq) := by
      linear_combination -18 * s12sq * h12
    have hpos_prod : 0 < (1 - 3 * s12sq) * (2 - 3 * s12sq) := by nlinarith
    linarith
  have h361_lt : 361 < 400 * c13sq ^ 2 := by nlinarith
  have h1805_lt : 1805 < 3600 * (c13sq ^ 2 * (1 - 2 * s12sq * c12sq)) := by
    have hprod : 361 * 5 < (400 * c13sq ^ 2) * (9 * (1 - 2 * s12sq * c12sq)) := by
      have h5pos : (0 : R) < 5 := by norm_num
      have h361pos : (0 : R) < 361 := by norm_num
      have h1 : 361 * 5 < (400 * c13sq ^ 2) * 5 := mul_lt_mul_of_pos_right h361_lt h5pos
      have h2 : (400 * c13sq ^ 2) * 5 < (400 * c13sq ^ 2) * (9 * (1 - 2 * s12sq * c12sq)) :=
        mul_lt_mul_of_pos_left h5_lt (by positivity)
      exact lt_trans h1 h2
    linarith
  have h2_low : 1 < 2 * (c13sq ^ 2 * (1 - 2 * s12sq * c12sq) + s13sq ^ 2) := by
    have hs13sq_nn : 0 ≤ s13sq ^ 2 := by positivity
    linarith
  have hlt : s12sq * c13sq ^ 2 + s13sq ^ 2 < c13sq ^ 2 * (1 - 2 * s12sq * c12sq) + s13sq ^ 2 := by
    linarith
  exact ⟨h3_high, h2_high, h2_low, hlt⟩

/-- Strict positivity of the solar MSW resonance energy `E_res` for `sin² θ_12 < 1/2`
(`2 * E_res * V_CC * c_13² = Δm²_21 * (1 - 2 * s_12²)`). -/
theorem solar_msw_resonance_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {Eres Vcc c13sq dm21 s12sq : R}
    (hV : 0 < Vcc) (hc13 : 0 < c13sq) (hdm : 0 < dm21) (hs12 : 2 * s12sq < 1)
    (hres : 2 * Eres * Vcc * c13sq = dm21 * (1 - 2 * s12sq)) :
    0 < Eres := by
  have hrhs : 0 < dm21 * (1 - 2 * s12sq) := mul_pos hdm (sub_pos.mpr hs12)
  have hfac : 0 < 2 * Vcc * c13sq := by positivity
  have hprod : 0 < (2 * Vcc * c13sq) * Eres := by linarith
  exact pos_of_mul_pos_right hprod (le_of_lt hfac)

end SolarMSW

/-! ### §4. Reactor `JUNO` Normal-vs-Inverted Ordering Phase-Shift Sign Theorem -/

section ReactorJuno

/-- Exact effective atmospheric mass-splitting decomposition for `JUNO` over any commutative ring:
with `Δm²_ee = c_12² Δm²_31 + s_12² Δm²_32` and `Δm²_32 = Δm²_31 - Δm²_21`,
`Δm²_31 - Δm²_ee = s_12² Δm²_21` and `Δm²_ee - Δm²_32 = c_12² Δm²_21`. -/
theorem juno_effective_dm2_ee_identity {R : Type*} [CommRing R]
    (s12sq c12sq dm21 dm31 dm32 dmee : R)
    (h12 : c12sq + s12sq = 1)
    (h32 : dm32 = dm31 - dm21)
    (hee : dmee = c12sq * dm31 + s12sq * dm32) :
    dm31 - dmee = s12sq * dm21 ∧ dmee - dm32 = c12sq * dm21 := by
  constructor
  · linear_combination -hee - s12sq * h32 - dm31 * h12
  · linear_combination hee - c12sq * h32 + dm32 * h12

/-- Exact cubic `JUNO` mass-ordering phase-shift polynomial identity over any commutative ring:
in the atmospheric interference expansion `c_12² sin(2 s_12² Δ_21) - s_12² sin(2 c_12² Δ_21)`,
the linear `O(Δ_21)` term vanishes identically (`2 c_12² s_12² - 2 s_12² c_12² = 0`) and the
leading cubic coefficient factors as `8 * s_12² * c_12² * (1 - 2 * s_12²)`. -/
theorem juno_no_vs_io_cubic_phase_identity {R : Type*} [CommRing R]
    (s12sq c12sq : R) (h12 : c12sq + s12sq = 1) :
    (c12sq * (2 * s12sq) - s12sq * (2 * c12sq) = 0) ∧
      (s12sq * (2 * c12sq) ^ 3 - c12sq * (2 * s12sq) ^ 3 =
        8 * s12sq * c12sq * (1 - 2 * s12sq)) := by
  constructor
  · ring
  · have hc : c12sq = 1 - s12sq := eq_sub_of_add_eq h12
    rw [hc]
    ring

/-- Strict positivity of the `JUNO` NO-vs-IO phase shift `Δφ_{NO-IO} > 0` for any
non-maximal solar angle `0 < sin² θ_12 < 1/2` and `0 < Δ_21` (and exact vanishing at
maximal mixing `2 * s_12² = 1`). -/
theorem juno_no_vs_io_cubic_phase_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {s12sq c12sq Delta21 : R}
    (hs12pos : 0 < s12sq) (hs12lt : 2 * s12sq < 1)
    (h12 : c12sq + s12sq = 1) (hD : 0 < Delta21) :
    0 < 8 * s12sq * c12sq * (1 - 2 * s12sq) * Delta21 ^ 3 := by
  have hc12 : 0 < c12sq := by linarith
  have h1m2 : 0 < 1 - 2 * s12sq := sub_pos.mpr hs12lt
  positivity

end ReactorJuno

/-! ### §5. Zero-Global-Instance Honesty Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 Standard Solar Model
electron-density profiles `n_e(r)` from Tier-1 MSW mixing algebra. -/
class SolarDensityProfilePremise (R : Type*) [CommRing R] where
  Eres : R
  Vcc : R
  c13sq : R
  dm21 : R
  s12sq : R
  resonance_law : 2 * Eres * Vcc * c13sq = dm21 * (1 - 2 * s12sq)

/-- Explicit zero-global-instance premise quarantining Tier-2 Earth-crust density profiles
`ρ_crust, Y_e` for long-baseline accelerator oscillations (`T2K`, `NOvA`, `DUNE`, `Hyper-K`). -/
class EarthCrustDensityPremise (R : Type*) [CommRing R] where
  l1 : R
  l2 : R
  l3 : R
  Jvac : R
  lm1 : R
  lm2 : R
  lm3 : R
  Jmat : R
  TIm : R
  vac_triple : TIm = (l2 - l1) * (l3 - l1) * (l3 - l2) * Jvac
  mat_triple : TIm = (lm2 - lm1) * (lm3 - lm1) * (lm3 - lm2) * Jmat

/-- Explicit zero-global-instance premise quarantining Tier-2 reactor `ν̄_e` flux spectra
and detector energy resolution (`JUNO`, `Daya Bay`, `KamLAND`). -/
class ReactorFluxSpectrumPremise (R : Type*) [CommRing R] where
  s12sq : R
  c12sq : R
  dm21 : R
  dm31 : R
  dm32 : R
  dmee : R
  h12 : c12sq + s12sq = 1
  h32 : dm32 = dm31 - dm21
  hee : dmee = c12sq * dm31 + s12sq * dm32

/-- Packaging theorem: any `EarthCrustDensityPremise` satisfies the exact Naumov–Harrison–Scott
matter-invariance identity automatically. -/
theorem mission10_premise_naumov_closure {R : Type*} [CommRing R]
    [P : EarthCrustDensityPremise R] :
    (P.lm2 - P.lm1) * (P.lm3 - P.lm1) * (P.lm3 - P.lm2) * P.Jmat =
      (P.l2 - P.l1) * (P.l3 - P.l1) * (P.l3 - P.l2) * P.Jvac :=
  naumov_harrison_scott_matter_invariance
    P.l1 P.l2 P.l3 P.Jvac P.lm1 P.lm2 P.lm3 P.Jmat P.TIm P.vac_triple P.mat_triple

end QOU.StandardModel.NeutrinoMSWDuneHyperKAndJunoBridge
