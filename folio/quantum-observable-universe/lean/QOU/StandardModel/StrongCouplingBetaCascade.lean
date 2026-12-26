/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` `SU(3)_c` Two-Loop Beta Cascade, Threshold Suppression, and Upward RG Compression

Formalizes the algebraic core of Wave-6 Sector 2 (`qou-w6s2`, Sector III Ops `#3, #11–#13`:
deriving `α_s(M_Z)` via inverted IR→UV two-loop confinement flow from `m_p / [3]_{q_0}`)
strictly at pre-transcription Stage `T2` (`[CommRing R]`, `0` `sorry`, `0` custom axioms,
`0` `Matrix`, `0` `ModuleCat`, `0` `LinearMap`, `0` `[Field]`, `0` `field_simp`, `0` `Classical`,
`0` `ℝ`/`ℂ`):

1. **Cleared Rational 1-Loop and 2-Loop `SU(3)_c` Beta Cascade (`N_c = 3`):**
   - `qcdBeta0Cleared Nf = 33 - 2 * Nf` (`12 π β₀^(PDG)(N_f)`),
   - `qcdBeta1Cleared Nf = 153 - 19 * Nf` (`24 π² β₁^(PDG)(N_f)`),
   - `qcd_asymptotic_freedom_sm_thresholds`: proves `(27, 96)`, `(25, 77)`, `(23, 58)` for
     `N_f = 3, 4, 5`, and simultaneous 1-loop + 2-loop asymptotic freedom (`β₀ > 0 ∧ β₁ > 0`)
     for every `0 ≤ N_f ≤ 8`.
2. **Cleared 3-Step Additive Upward Log-Running & `2 / 23` Heavy-Quark Threshold Suppression:**
   - `qcd_three_step_upward_log_cascade_decomposition`: over any `[CommRing R]`,
     `27 (L_c − L_IR) + 25 (L_b − L_c) + 23 (L_Z − L_b) = 23 (L_Z − L_IR) + 2 (L_c − L_IR) + 2 (L_b − L_IR)`,
     isolating the bulk `N_f = 5` running `23 (L_Z − L_IR)` from the `2 / 23`-suppressed charm
     and bottom matching-threshold shifts.
3. **Upward IR→UV Asymptotic-Freedom Uncertainty Compression:**
   - `upward_rg_compresses_relative_uncertainty`: over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
     whenever `u₂ = u₁ + ΔL` with `ΔL > 0` (`u = 1 / α_s`) and `δu > 0`, `δu * u₁ < δu * u₂`
     (relative uncertainty `δu / u₂ < δu / u₁`), and if `0 < u₁`, `δu * u₁² < δu * u₂²`
     (quadratic coupling-shift attenuation `δα_s(M_Z) = δu / u₂² < δu / u₁² = δα_s(μ_IR)`).
4. **Baryon `[3]_q` Color-Junction Cell & Type-B Gluon Reflection Identities:**
   - `baryon_color_cell_and_typeB_reflection_identities`: over any `[CommRing R]` with `q * qi = 1`,
     `qDim3 q qi = q² + 1 + qi²` satisfies `(q − qi) [3]_q = q³ − qi³`, `[3]_q − 3 = (q − qi)²`,
     the Type-B reflection factor `1 − qi² = qi (q − qi)`, and the exact denominator-cancellation
     identity `[3]_q + (1 − qi²) = q² + 2`, so the Type-B dressed confinement scale simplifies to
     `[3]_q² Λ_MSbar^(3) = (q² + 2) m_p`.
5. **Cleared Chetyrkin–Kniehl–Steinhauser 2-Loop `MS-bar` Threshold Matching:**
   - `cks_two_loop_upward_matching_diff`: at `μ = m_Q(m_Q)` the 1-loop threshold jump vanishes and
     `72 π² (α_s^(N_f) − α_s^(N_f−1)) = −11 (α_s^(N_f−1))³`.

-- Ref: [caswell1974] W. E. Caswell, Phys. Rev. Lett. 33 (1974), 244–246
-- Ref: [chetyrkin-kniehl-steinhauser1997] K. G. Chetyrkin, B. A. Kniehl & M. Steinhauser, Phys. Rev. Lett. 79 (1997), 2184
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrongCouplingBetaCascade

/-- Cleared 1-loop `SU(3)_c` beta coefficient `12 π β₀^(PDG)(N_f) = 33 − 2 N_f` over `ℤ`. -/
def qcdBeta0Cleared (Nf : ℤ) : ℤ :=
  33 - 2 * Nf

/-- Cleared 2-loop `SU(3)_c` beta coefficient `24 π² β₁^(PDG)(N_f) = 153 − 19 N_f` over `ℤ`. -/
def qcdBeta1Cleared (Nf : ℤ) : ℤ :=
  153 - 19 * Nf

/-- Ring-polymorphic cleared 1-loop `SU(3)_c` beta coefficient `33 − 2 N_f` over `[CommRing R]`. -/
def qcdBeta0ClearedRing {R : Type*} [CommRing R] (Nf : R) : R :=
  33 - 2 * Nf

/-- Ring-polymorphic cleared 2-loop `SU(3)_c` beta coefficient `153 − 19 N_f` over `[CommRing R]`. -/
def qcdBeta1ClearedRing {R : Type*} [CommRing R] (Nf : R) : R :=
  153 - 19 * Nf

/-- Balanced `N_c = 3` quantum dimension `[3]_q = q² + 1 + q⁻²` over `[CommRing R]`. -/
def qDim3 {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 2 + 1 + qi ^ 2

/-- **Asymptotic Freedom Across Active SM Thresholds (`N_f ∈ {3, 4, 5}` and `0 ≤ N_f ≤ 8`):**
`12 π β₀` and `24 π² β₁` evaluate to `(27, 96)`, `(25, 77)`, `(23, 58)` at `N_f = 3, 4, 5`,
and both remain strictly positive for all `0 ≤ N_f ≤ 8`. -/
theorem qcd_asymptotic_freedom_sm_thresholds :
    (qcdBeta0Cleared 3 = 27 ∧ qcdBeta1Cleared 3 = 96) ∧
    (qcdBeta0Cleared 4 = 25 ∧ qcdBeta1Cleared 4 = 77) ∧
    (qcdBeta0Cleared 5 = 23 ∧ qcdBeta1Cleared 5 = 58) ∧
    (∀ Nf : ℤ, 0 ≤ Nf → Nf ≤ 8 → 0 < qcdBeta0Cleared Nf ∧ 0 < qcdBeta1Cleared Nf) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro Nf hlo hhi
  unfold qcdBeta0Cleared qcdBeta1Cleared
  omega

/-- **Cleared 3-Step Upward Log-Running & `2 / 23` Heavy-Quark Threshold Suppression (`[CommRing R]`):**
Across consecutive active flavor regimes `N_f = 3` on `[L_IR, L_c]`, `N_f = 4` on `[L_c, L_b]`,
and `N_f = 5` on `[L_b, L_Z]`, the cleared 1-loop additive log-running decomposes identically into
the `N_f = 5` bulk span `23 (L_Z − L_IR)` plus `2 (L_c − L_IR) + 2 (L_b − L_IR)`. -/
theorem qcd_three_step_upward_log_cascade_decomposition {R : Type*} [CommRing R]
    (L_IR L_c L_b L_Z : R) :
    qcdBeta0ClearedRing (3 : R) * (L_c - L_IR) +
      qcdBeta0ClearedRing (4 : R) * (L_b - L_c) +
      qcdBeta0ClearedRing (5 : R) * (L_Z - L_b) =
    23 * (L_Z - L_IR) + 2 * (L_c - L_IR) + 2 * (L_b - L_IR) := by
  unfold qcdBeta0ClearedRing
  ring

/-- **Cleared 2-Loop Difference Law Across Flavor Thresholds (`[CommRing R]`):**
Each unit increment `N_f ↦ N_f + 1` decreases `12 π β₀` by `2` and `24 π² β₁` by `19`. -/
theorem qcd_beta_flavor_step_decrements {R : Type*} [CommRing R] (Nf : R) :
    qcdBeta0ClearedRing Nf - qcdBeta0ClearedRing (Nf + 1) = 2 ∧
    qcdBeta1ClearedRing Nf - qcdBeta1ClearedRing (Nf + 1) = 19 := by
  unfold qcdBeta0ClearedRing qcdBeta1ClearedRing
  exact ⟨by ring, by ring⟩

/-- **Upward IR→UV Relative & Quadratic Coupling-Uncertainty Compression:**
Over any strictly ordered commutative ring `R`, if `u₂ = u₁ + dL` with `dL > 0` (`u_i = 1 / α_s(μ_i)`)
and `du > 0`, then:
(1) `du * u₁ < du * u₂` (cleared form of `du / u₂ < du / u₁`, relative uncertainty compression);
(2) when `0 < u₁`, `du * u₁² < du * u₂²` (cleared form of `du / u₂² < du / u₁²`, direct coupling
    perturbation attenuation `δα_s(M_Z) < δα_s(μ_IR)`). -/
theorem upward_rg_compresses_relative_uncertainty
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u1 dL du : R) (hdL : 0 < dL) (hdu : 0 < du) :
    let u2 := u1 + dL
    du * u1 < du * u2 ∧ (0 < u1 → du * u1 ^ 2 < du * u2 ^ 2) := by
  dsimp only
  have hprod : 0 < du * dL := mul_pos hdu hdL
  refine ⟨by linarith, ?_⟩
  intro hu1
  have hsum_pos : 0 < 2 * u1 + dL := by linarith
  have hsq_diff : (u1 + dL) ^ 2 - u1 ^ 2 = dL * (2 * u1 + dL) := by ring
  have hdiff_pos : 0 < du * ((u1 + dL) ^ 2 - u1 ^ 2) :=
    mul_pos hdu (by rw [hsq_diff]; exact mul_pos hdL hsum_pos)
  linarith

/-- **Baryon `[3]_q` Color-Junction Cell & Type-B Gluon Reflection Identities (`[CommRing R]`):**
For any `q * qi = 1` in `[CommRing R]`:
(1) `(q − qi) [3]_q = q³ − qi³` (balanced quantum-integer numerator);
(2) `[3]_q − 3 = (q − qi)²` (positive `h_A²` deformation above `N_c = 3`);
(3) `1 − qi² = qi (q − qi)` (Type-B boundary reflection factor);
(4) `[3]_q + (1 − qi²) = q² + 2`, so `[3]_q² Λ_MSbar^(3) = [3]_q m_p + (1 − qi²) m_p = (q² + 2) m_p`. -/
theorem baryon_color_cell_and_typeB_reflection_identities {R : Type*} [CommRing R]
    (q qi mp : R) (hq : q * qi = 1) :
    (q - qi) * qDim3 q qi = q ^ 3 - qi ^ 3 ∧
    qDim3 q qi - 3 = (q - qi) ^ 2 ∧
    1 - qi ^ 2 = qi * (q - qi) ∧
    qDim3 q qi + (1 - qi ^ 2) = q ^ 2 + 2 ∧
    qDim3 q qi * mp + (1 - qi ^ 2) * mp = (q ^ 2 + 2) * mp := by
  unfold qDim3
  refine ⟨?_, ?_, ?_, by ring, by ring⟩
  · linear_combination -(q - qi) * hq
  · linear_combination 2 * hq
  · linear_combination -hq

/-- **Cleared Chetyrkin–Kniehl–Steinhauser 2-Loop `MS-bar` Upward Threshold Jump (`[CommRing R]`):**
At `μ = m_Q(m_Q)`, the 1-loop flavor-threshold jump vanishes identically and the cleared 2-loop
upward shift `72 π² α_s^(N_f) = 72 π² α_s^(N_f−1) − 11 (α_s^(N_f−1))³` satisfies
`72 π² (α_s^(N_f) − α_s^(N_f−1)) = −11 (α_s^(N_f−1))³`. -/
theorem cks_two_loop_upward_matching_diff {R : Type*} [CommRing R]
    (as_lo as_hi pi_sq : R)
    (hmatch : 72 * pi_sq * as_hi = 72 * pi_sq * as_lo - 11 * as_lo ^ 3) :
    72 * pi_sq * (as_hi - as_lo) = -(11 * as_lo ^ 3) := by
  linear_combination hmatch

/-- **Cleared Reflection-Dressed Three-Flavour Scale (`[CommRing R]`):**
If the bare colour-junction scale `μ` satisfies `μ [3]_q = m_p` (cleared form of
`μ_cell = m_p / [3]_q`) and the dressed scale `Λ` satisfies
`Λ [3]_q = μ ([3]_q + (1 − qi²))` (cleared form of `Λ = μ (1 + (1 − qi²)/[3]_q)`), then
`Λ [3]_q² = (q² + 2) m_p`, the cleared form of `Λ^(3) = (q² + 2) m_p / [3]_q²`. -/
theorem dressed_scale_cleared_quotient {R : Type*} [CommRing R]
    (q qi mp mu Lam : R)
    (hmu : mu * qDim3 q qi = mp)
    (hLam : Lam * qDim3 q qi = mu * (qDim3 q qi + (1 - qi ^ 2))) :
    Lam * qDim3 q qi ^ 2 = (q ^ 2 + 2) * mp := by
  unfold qDim3 at *
  linear_combination (q ^ 2 + 1 + qi ^ 2) * hLam + (q ^ 2 + 1 + qi ^ 2 + (1 - qi ^ 2)) * hmu

/-- **Master Stage-`T2` Theorem for `prop:exact-two-loop-qcd-upward-compression`:**
Combines (1) simultaneous 1-loop and 2-loop `SU(3)_c` asymptotic freedom `(27, 96)`, `(25, 77)`,
`(23, 58)` across `N_f = 3, 4, 5`, positivity of both cleared coefficients for every integer
`0 ≤ N_f ≤ 8`, and the unit-flavour decrements `2` and `19`; (2) the cleared 3-step `23 + 2 + 2`
upward log-cascade decomposition and the cleared two-loop CKS threshold step (from the matching
relation `hmatch`, a cited input); (3) strict upward relative and quadratic uncertainty
compression; and (4) the baryon `[3]_q` colour-junction cell and Type-B reflection identities
`1 − qi² = qi (q − qi)`, `[3]_q + (1 − q⁻²) = q² + 2`, the cleared numerator identity, and the
cleared dressed-scale quotient `Λ [3]_q² = (q² + 2) m_p`.

The Archimedean step of item (3) (`Φ' (u) = u / (u + r)`) is
`qcdTwoLoopExactPotential_hasDerivAt`; the integrated identity
(`qcdTwoLoopExactPotential_integrated_mu`) and the Lambert-`W₋₁` inversion
(`qcdTwoLoop_lambert`, `qcdTwoLoop_branch_unique`), cited to Gardi–Grunberg–Karliner 1998,
are proved in the same T3 file. -/
theorem strong_coupling_beta_cascade_master
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi mp mu Lam L_IR L_c L_b L_Z u1 dL du Nf as_lo as_hi pi_sq : R)
    (hq : q * qi = 1) (hdL : 0 < dL) (hdu : 0 < du)
    (hmatch : 72 * pi_sq * as_hi = 72 * pi_sq * as_lo - 11 * as_lo ^ 3)
    (hmu : mu * qDim3 q qi = mp)
    (hLam : Lam * qDim3 q qi = mu * (qDim3 q qi + (1 - qi ^ 2))) :
    (((qcdBeta0Cleared 3 = 27 ∧ qcdBeta1Cleared 3 = 96) ∧
      (qcdBeta0Cleared 4 = 25 ∧ qcdBeta1Cleared 4 = 77) ∧
      (qcdBeta0Cleared 5 = 23 ∧ qcdBeta1Cleared 5 = 58) ∧
      (∀ n : ℤ, 0 ≤ n → n ≤ 8 → 0 < qcdBeta0Cleared n ∧ 0 < qcdBeta1Cleared n)) ∧
      (qcdBeta0ClearedRing Nf - qcdBeta0ClearedRing (Nf + 1) = 2 ∧
        qcdBeta1ClearedRing Nf - qcdBeta1ClearedRing (Nf + 1) = 19)) ∧
    ((qcdBeta0ClearedRing (3 : R) * (L_c - L_IR) +
      qcdBeta0ClearedRing (4 : R) * (L_b - L_c) +
      qcdBeta0ClearedRing (5 : R) * (L_Z - L_b) =
      23 * (L_Z - L_IR) + 2 * (L_c - L_IR) + 2 * (L_b - L_IR)) ∧
      72 * pi_sq * (as_hi - as_lo) = -(11 * as_lo ^ 3)) ∧
    (du * u1 < du * (u1 + dL) ∧ (0 < u1 → du * u1 ^ 2 < du * (u1 + dL) ^ 2)) ∧
    (1 - qi ^ 2 = qi * (q - qi) ∧
      qDim3 q qi + (1 - qi ^ 2) = q ^ 2 + 2 ∧
      qDim3 q qi * mp + (1 - qi ^ 2) * mp = (q ^ 2 + 2) * mp ∧
      Lam * qDim3 q qi ^ 2 = (q ^ 2 + 2) * mp) := by
  have haf := qcd_asymptotic_freedom_sm_thresholds
  have hdec := qcd_beta_flavor_step_decrements Nf
  have hlog := qcd_three_step_upward_log_cascade_decomposition L_IR L_c L_b L_Z
  have hcks := cks_two_loop_upward_matching_diff as_lo as_hi pi_sq hmatch
  have hcomp := upward_rg_compresses_relative_uncertainty u1 dL du hdL hdu
  have hcell := baryon_color_cell_and_typeB_reflection_identities q qi mp hq
  have hquot := dressed_scale_cleared_quotient q qi mp mu Lam hmu hLam
  exact ⟨⟨haf, hdec⟩, ⟨hlog, hcks⟩, hcomp,
    ⟨hcell.2.2.1, hcell.2.2.2.1, hcell.2.2.2.2, hquot⟩⟩

end QOU.StandardModel.StrongCouplingBetaCascade
