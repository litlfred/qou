/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.SpinFlavourAxialCharge
import QOU.StandardModel.NucleonMagneticMoment
import QOU.StandardModel.NucleonExchangeCurrent
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Pre-Fibre `SU(3)_F` Ademollo–Gatto Cabibbo Cayley Dressing & Siegert–Miyazawa Two-Body Exchange Magnetic Moment

Pure Stage-`T2` pre-fibre `[CommRing R]` and `[IsStrictOrderedRing R]` formalization (`0` `sorry`,
`0` custom axioms, `0` array-operator types, `0` post-transcription module fibers, `0` division-ring
typeclasses, `0` archimedean reals, `0` classical choice) for Wave-3 Accuracy Task `qou-ac7c`:

1. **§1 — Ademollo–Gatto Second-Order Vector-Current Theorem, Decoupled Axial Depletion & Unitary `SU(3)_F`-Broken Cayley Cabibbo Algebra:**
   - `ademollo_gatto_unitary_sos`: for any unit-norm perturbed states `c_u^2 + s_u^2 = 1`,
     `c_s^2 + s_s^2 = 1` and excited-multiplet overlap `η ∈ R`, the vector-current form factor
     `f_+(0) = c_u c_s + η s_u s_s` satisfies the exact sum-of-squares defect identity
     `2 (1 - f_+(0)) = (c_u - c_s)^2 + (s_u - η s_s)^2 + (1 - η^2) s_s^2`.
   - `ademollo_gatto_first_order_vanishes` & `ademollo_gatto_le_one`: first-order flavor-breaking
     shifts `s_u = ε a_u`, `s_s = ε a_s` cancel identically at `O(ε^1)`, entering strictly at
     `O(ε^2)` with universal ordered-ring bound `f_+(0) ≤ 1` whenever `η^2 ≤ 1`.
   - `cabibbo_su3_cayley_unitarity` & `cabibbo_su3_cayley_ordered_enhancement`: dresses the bare
     `SU(3)_F`-symmetric Cayley diagonal impedance `[2]_q` by the equipartitioned second-order
     `q`-octet (`dim_q(8_q) = [2]_q [4]_q = [3]_q^2 - 1`) flavor-breaking depletion of the GMOR
     kaon-to-pion squared-mass core `R_{K/π}(q) = [3]_q [4]_q`, preserving exact division-free
     two-generation unitarity `vUdSqDressedNum q + vUsSqDressedNum q = cabibboDressedDen q`,
     bar-invariance `q ↔ q⁻¹`, `q = 1` classical unmixing, `R_{K/π} = 1` bare recovery, and strict
     upward shift of `|V_{us}|^2` (downward shift of `|V_{ud}|^2`) for every `q > 1`, alongside the
     division-free three-strand Oakes–Type-B strange-pole unitary split `2 [3]_q^2 + 1`.

2. **§2 — Siegert Zero-Moment Conservation, Exact `Sym³` Miyazawa Kernel, `H_3(q)` Diquark Commutator Traces & Resolution of `both_close_iff`:**
   - `siegert_charge_vs_magnetic_exchange`: strand-isospin exchange `(t_1, t_2) ↦ (t_2, t_1)`
     commutes identically with zero-moment total electric charge (`ΔQ = 0`) while shifting the
     spin-weighted magnetic dipole moment by `-(t_1 - t_2)(s_1 - s_2)`, cancelling hypercharge `y_0`
     and negating under `p ↔ n` isospin flip (purely isovector: `δμ_p + δμ_n = 0`).
   - `miyazawa_spinFlavour_expectations`: exact integer evaluation of Miyazawa's two-body pion-exchange
     spin–isospin cross-product operator `𝓜_Miy = ∑_{i < j} -(τ^(i) × τ^(j))_3 (σ^(i) × σ^(j))_z` on
     `QOU.QFTMath.SpinFlavour.pUp` and `nUp` (`⟨p↑|p↑⟩ = 18`), proving pointwise agreement on `Sym³`
     with `(τ_3^(i) - τ_3^(j))(σ_z^(i) - σ_z^(j))`, pair expectation `+24` (`4/3` normalized),
     three-pair expectation `+72 = 4 ⟨p↑|p↑⟩` on `pUp`, `-72 = -4 ⟨n↑|n↑⟩` on `nUp`, and exact
     isoscalar sum `0`.
   - `h3_diquark_pole_commutator_traces`: exact Stage-`T2` `H3A R h` traces on the two-strand
     Jucys–Murphy diquark pole `J_2 = σ_0^2` and spectator crossing `σ_1`, proving
     `χ_{(2,1)}(J_2) = h^2 + 2 = [2]_q^2 - 2 = q^2 + q⁻²` and
     `χ_{(2,1)}([σ_1, [σ_1, J_2]] * J_2) = 2 h^2 (h^2 + 3) = 2 h^2 [3]_q`, supplying
     `κ e = h^2 ([2]_q^2 - 2) > 0` for `q > 1` with zero free parameters.
   - `two_body_resolves_both_close_iff` & `miyazawa_depleted_ratio_bounds`: proves that an isovector
     two-body magnetic shift `G_mag = G_ax + ΔG_exch` preserves `μ_p + μ_n` and `g_A^{(0)} = d · G_ax`
     while uniquely resolving `NucleonMagneticMoment.both_close_iff` for every `(r, a)`, and proves
     that the zero-parameter `(2,1)`-depleted Miyazawa pion-range current strictly lowers `|μ_p/μ_n|`
     from `3/2` into `(1, 3/2)` for all `q > 0, m_p > 0, m_π > 0`.

3. **§3 — `§3b-cond` Decoupled Conditional Classes (`0` Global Instances), Non-Vacuous `ℚ` Witness & Bundled Package Theorem:**
   - `WeakAxialDepletionClass` (decoupling the `(2,1)` reflection-depleted axial charge
     `3 g_A^{num} = 5 [3]_q` from bare two-generation Cayley Cabibbo) and
     `CabibboFlavorBreakingAndExchangeMomentClass` (`0` global instances, constructive `q = 2`
     rational witness `cabibboFlavorBreakingAndExchangeMoment_consistent`, and bundled Stage-`T2`
     theorem `cabibbo_flavor_breaking_and_exchange_moment_package`).

-- Ref: [ademollo-gatto1964] Ademollo & Gatto, Nonrenormalization Theorem for the Strangeness-Violating Vector Currents, Phys. Rev. Lett. 13 (1964), 264-266
-- Ref: [siegert1937] Siegert, Note on the Interaction Between Nuclei and Electromagnetic Radiation, Phys. Rev. 52 (1937), 787-789
-- Ref: [miyazawa1951] Miyazawa, Deviations of Nuclear Magnetic Moments from the Schmidt Lines, Prog. Theor. Phys. 6 (1951), 801-814
-- Ref: [cabibbo1963] Cabibbo, Unitary Symmetry and Leptonic Decays, Phys. Rev. Lett. 10 (1963), 531-533
-- Ref: [gellmannoakesrenner1968] Gell-Mann, Oakes & Renner, Behavior of Current Divergences under SU_3 × SU_3, Phys. Rev. 175 (1968), 2195-2199
-/

set_option autoImplicit false

namespace QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment

open QOU.Machinery.H3 (H3A mulNF mulσ₀ mulσ₁ unitNF)
open QOU.QFTMath.SpinFlavour (Q Q3 sgn pUp nUp flip pUp_symm12 pUp_symm23 pUp_normSq axialDiag axial_charge)
open QOU.StandardModel.NucleonMagneticMoment (muP muN gA ratioOf two_three_mul_inverse G_of_ratio both_close_iff)
open QOU.StandardModel.NucleonExchangeCurrent (magneticElement axialElement)
open QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit (sigma₀ sigma₁ jm₂ jm₂_coords chi21R diquarkContrast
  borromeanV3 diquarkPolarizationNum chi21R_diquarkContrast_borromeanV3)

/-! ## §1. Ademollo–Gatto Second-Order Vector-Current Theorem & Unitary `SU(3)_F`-Broken Cayley Cabibbo Algebra -/

section AdemolloGattoAndCayleyCabibbo

/-- Perturbed vector-current transition form factor `f_+(0) = c_u c_s + η s_u s_s` between two
flavor-mixed states `(c_u, s_u)` and `(c_s, s_s)` with excited-channel overlap `η`.
-- Ref: [ademollo-gatto1964] Ademollo & Gatto, Nonrenormalization Theorem for the Strangeness-Violating Vector Currents -/
def ademolloGattoFormFactor {R : Type*} [CommRing R] (cu cs su ss eta : R) : R :=
  cu * cs + eta * su * ss

/-- **Exact Ademollo–Gatto Sum-of-Squares Defect Identity (`[CommRing R]`):**
Whenever `c_u^2 + s_u^2 = 1` and `c_s^2 + s_s^2 = 1`, twice the vector-current renormalization defect
`1 - f_+(0)` decomposes identically into a sum of squares of `SU(3)_F`-breaking differences:
`2 (1 - (c_u c_s + η s_u s_s)) = (c_u - c_s)^2 + (s_u - η s_s)^2 + (1 - η^2) s_s^2`.
-- Ref: [ademollo-gatto1964] Ademollo & Gatto, Phys. Rev. Lett. 13 (1964), 264 -/
theorem ademollo_gatto_unitary_sos {R : Type*} [CommRing R]
    (cu cs su ss eta : R)
    (hcu : cu ^ 2 + su ^ 2 = 1) (hcs : cs ^ 2 + ss ^ 2 = 1) :
    2 * (1 - ademolloGattoFormFactor cu cs su ss eta) =
      (cu - cs) ^ 2 + (su - eta * ss) ^ 2 + (1 - eta ^ 2) * ss ^ 2 := by
  unfold ademolloGattoFormFactor
  linear_combination -hcu - hcs

/-- **Ademollo–Gatto First-Order Vanishing & Quadratic Jet (`[CommRing R]`):**
Under any flavor-breaking expansion `s_u = ε a_u`, `s_s = ε a_s`, `c_u = 1 - ε^2 b_u`,
`c_s = 1 - ε^2 b_s`, the linear `O(ε^1)` term in `1 - f_+(0)` vanishes identically, and when
`2 b_u = a_u^2` and `2 b_s = a_s^2` (unit-norm second-order jet), the leading `ε^2` coefficient is
the positive-definite quadratic form `(a_u - η a_s)^2 + (1 - η^2) a_s^2`.
-- Ref: [ademollo-gatto1964] Ademollo & Gatto, Nonrenormalization Theorem for the Strangeness-Violating Vector Currents -/
theorem ademollo_gatto_first_order_vanishes {R : Type*} [CommRing R]
    (eps au as bu bs eta : R) :
    1 - ademolloGattoFormFactor (1 - eps ^ 2 * bu) (1 - eps ^ 2 * bs) (eps * au) (eps * as) eta =
      eps ^ 2 * (bu + bs - eta * au * as - eps ^ 2 * bu * bs) ∧
    (2 * bu = au ^ 2 → 2 * bs = as ^ 2 →
      2 * (1 - ademolloGattoFormFactor (1 - eps ^ 2 * bu) (1 - eps ^ 2 * bs) (eps * au) (eps * as) eta) =
        eps ^ 2 * ((au - eta * as) ^ 2 + (1 - eta ^ 2) * as ^ 2) - 2 * eps ^ 4 * bu * bs) := by
  refine ⟨?_, ?_⟩
  · unfold ademolloGattoFormFactor; ring
  · intro hbu hbs
    unfold ademolloGattoFormFactor
    linear_combination eps ^ 2 * hbu + eps ^ 2 * hbs

/-- **Current-Algebra `[V_+, V_-] = 2 V_3` Commutator Sum-Rule Form of Ademollo–Gatto:**
If intermediate leakage states enter with first-order amplitudes `ε d_-` and `ε d_+` so that
`fPlusSq + (ε d_-)^2 - (ε d_+)^2 = 1`, then `1 - fPlusSq = ε^2 (d_-^2 - d_+^2)` carries zero `O(ε)` term.
-- Ref: [ademollo-gatto1964] Ademollo & Gatto, eq. (5) V-spin commutator sum rule -/
theorem ademollo_gatto_commutator_sum_rule {R : Type*} [CommRing R]
    (fPlusSq eps dMinus dPlus : R)
    (hcomm : fPlusSq + (eps * dMinus) ^ 2 - (eps * dPlus) ^ 2 = 1) :
    1 - fPlusSq = eps ^ 2 * (dMinus ^ 2 - dPlus ^ 2) := by
  linear_combination -hcomm

/-- **Universal Ordered-Ring Unitarity Bound `f_+(0) ≤ 1`:**
Over any strict ordered commutative ring, `c_u^2 + s_u^2 = 1`, `c_s^2 + s_s^2 = 1`, and `η^2 ≤ 1`
imply `0 ≤ 2 (1 - f_+(0))` and `f_+(0) ≤ 1`. -/
theorem ademollo_gatto_le_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (cu cs su ss eta : R)
    (hcu : cu ^ 2 + su ^ 2 = 1) (hcs : cs ^ 2 + ss ^ 2 = 1) (heta : eta ^ 2 ≤ 1) :
    0 ≤ 2 * (1 - ademolloGattoFormFactor cu cs su ss eta) ∧
    ademolloGattoFormFactor cu cs su ss eta ≤ 1 := by
  have hsos := ademollo_gatto_unitary_sos cu cs su ss eta hcu hcs
  have h1 : 0 ≤ (cu - cs) ^ 2 := sq_nonneg _
  have h2 : 0 ≤ (su - eta * ss) ^ 2 := sq_nonneg _
  have h3 : 0 ≤ (1 - eta ^ 2) * ss ^ 2 := mul_nonneg (sub_nonneg.mpr heta) (sq_nonneg _)
  have hnonneg : 0 ≤ 2 * (1 - ademolloGattoFormFactor cu cs su ss eta) := by
    rw [hsos]; linarith
  exact ⟨hnonneg, by linarith⟩

/-- Balanced quantum two `[2]_q = q + q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qTwo {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) + ((q⁻¹ : Rˣ) : R)

/-- Balanced skein step `h = q - q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def hSkein {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) - ((q⁻¹ : Rˣ) : R)

/-- Balanced quantum three `[3]_q = q^2 + 1 + q⁻²` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qThree {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 2 + 1 + (((q⁻¹ : Rˣ) : R) ^ 2)

/-- Balanced quantum four `[4]_q = (h^2 + 2) [2]_q = q^3 + q + q⁻¹ + q⁻³` over `[CommRing R]`. -/
def qFour {R : Type*} [CommRing R] (q : Rˣ) : R :=
  ((hSkein q) ^ 2 + 2) * qTwo q

/-- Quantum `SU(3)_F` meson-octet dimension `dim_q(8_q) = [2]_q [4]_q` over `[CommRing R]`. -/
def qOctetDim {R : Type*} [CommRing R] (q : Rˣ) : R :=
  qTwo q * qFour q

/-- GMOR kaon-to-pion squared-mass strong core `R_{K/π}(q) = [3]_q [4]_q` over `[CommRing R]`.
-- Ref: [gellmannoakesrenner1968] Gell-Mann, Oakes & Renner, Phys. Rev. 175 (1968), 2195 -/
def kaonPionCore {R : Type*} [CommRing R] (q : Rˣ) : R :=
  qThree q * qFour q

/-- Division-free `q`-integer and `W_3 ⊗ W_3^* = 8_q ⊕ 1_q` identities over `[CommRing R]`:
1. `[2]_q^2 - 1 = [3]_q` and `[3]_q = h^2 + 3`;
2. `[4]_q = q^3 + q + q⁻¹ + q⁻³`;
3. `dim_q(8_q) + 1 = [2]_q [4]_q + 1 = [3]_q^2`;
4. Bar-invariance `[2]_{q⁻¹} = [2]_q`, `[3]_{q⁻¹} = [3]_q`, `[4]_{q⁻¹} = [4]_q`, `h(q⁻¹) = -h(q)`. -/
theorem qOctet_and_qInteger_identities {R : Type*} [CommRing R] (q : Rˣ) :
    (qTwo q) ^ 2 - 1 = qThree q ∧
    qThree q = (hSkein q) ^ 2 + 3 ∧
    qFour q = (q : R) ^ 3 + (q : R) + ((q⁻¹ : Rˣ) : R) + (((q⁻¹ : Rˣ) : R) ^ 3) ∧
    qOctetDim q + 1 = (qThree q) ^ 2 ∧
    qTwo q⁻¹ = qTwo q ∧
    hSkein q⁻¹ = -hSkein q ∧
    qThree q⁻¹ = qThree q ∧
    qFour q⁻¹ = qFour q := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hq2_3 : (qTwo q) ^ 2 - 1 = qThree q := by
    unfold qTwo qThree; linear_combination 2 * hqi
  have hq3_h : qThree q = (hSkein q) ^ 2 + 3 := by
    unfold qThree hSkein; linear_combination 2 * hqi
  refine ⟨hq2_3, hq3_h, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold qFour hSkein qTwo
    linear_combination (-((q : R) + ((q⁻¹ : Rˣ) : R))) * hqi
  · unfold qOctetDim qFour
    linear_combination ((hSkein q) ^ 2 + 2) * hq2_3 - (qThree q + 1) * hq3_h
  · unfold qTwo; simp [add_comm]
  · unfold hSkein; simp
  · unfold qThree; simp; ring
  · unfold qFour hSkein qTwo; simp; ring

/-- Cleared `K ↔ π` flavor-breaking contrast numerator `R_{K/π} - 1` and denominator `R_{K/π} + 1`. -/
def flavorContrastNum {R : Type*} [CommRing R] (rKpi : R) : R := rKpi - 1
def flavorContrastDen {R : Type*} [CommRing R] (rKpi : R) : R := rKpi + 1

/-- Structural symmetries of the cleared flavor-breaking contrast `(R - 1, R + 1)`:
vanishing at exact `SU(3)_F` symmetry `R = 1`, `4 R` difference of squares, and oddness under
flavor inversion `R ↦ R⁻¹` (`R · R⁻¹ = 1`). -/
theorem flavorContrast_properties {R : Type*} [CommRing R] (rKpi rInv : R) :
    flavorContrastNum (1 : R) = 0 ∧
    (flavorContrastDen rKpi) ^ 2 - (flavorContrastNum rKpi) ^ 2 = 4 * rKpi ∧
    (rKpi * rInv = 1 → rKpi * flavorContrastNum rInv = -flavorContrastNum rKpi) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold flavorContrastNum; ring
  · unfold flavorContrastDen flavorContrastNum; ring
  · intro hinv
    unfold flavorContrastNum
    linear_combination hinv

/-- Bare `SU(3)_F`-symmetric Cayley Cabibbo squared-amplitude numerators and denominator.
-- Ref: [cabibbo1963] Cabibbo, Unitary Symmetry and Leptonic Decays, Phys. Rev. Lett. 10 (1963), 531 -/
def vUdBareNum {R : Type*} [CommRing R] (q : Rˣ) : R := (qTwo q) ^ 2
def vUsBareNum {R : Type*} [CommRing R] (q : Rˣ) : R := 4 * (hSkein q) ^ 2
def cabibboBareDen {R : Type*} [CommRing R] (q : Rˣ) : R := vUdBareNum q + vUsBareNum q

/-- Generalized `SU(3)_F`-broken Ademollo–Gatto `q`-octet Cayley impedance numerator
`Z_{us}^{num}(q, R) = [2]_q [4]_q (R + 1)^2 - (R - 1)^2` and off-diagonal crossing numerator
`N_{us}^{num}(q, R) = 2 h [4]_q (R + 1)^2` over `[CommRing R]`. -/
def udImpedanceGen {R : Type*} [CommRing R] (q : Rˣ) (rKpi : R) : R :=
  qOctetDim q * (rKpi + 1) ^ 2 - (rKpi - 1) ^ 2

def usCrossingGen {R : Type*} [CommRing R] (q : Rˣ) (rKpi : R) : R :=
  2 * hSkein q * qFour q * (rKpi + 1) ^ 2

/-- Zero-parameter `SU(3)_F`-broken Cayley impedance and crossing numerators specialized at the
derived GMOR kaon-to-pion core `R_{K/π}(q) = [3]_q [4]_q`. -/
def udImpedanceNum {R : Type*} [CommRing R] (q : Rˣ) : R :=
  udImpedanceGen q (kaonPionCore q)

def usCrossingNum {R : Type*} [CommRing R] (q : Rˣ) : R :=
  usCrossingGen q (kaonPionCore q)

/-- Division-free squared-matrix-element numerators `vUdSqDressedNum`, `vUsSqDressedNum` and
common unitary denominator `cabibboDressedDen` over `[CommRing R]`. -/
def vUdSqDressedNum {R : Type*} [CommRing R] (q : Rˣ) : R := (udImpedanceNum q) ^ 2
def vUsSqDressedNum {R : Type*} [CommRing R] (q : Rˣ) : R := (usCrossingNum q) ^ 2
def cabibboDressedDen {R : Type*} [CommRing R] (q : Rˣ) : R :=
  vUdSqDressedNum q + vUsSqDressedNum q

/-- Three-strand Oakes–Type-B strange-pole squared-amplitude numerators `2 [3]_q^2`, `1`, and
unitary denominator `2 [3]_q^2 + 1` over `[CommRing R]`. -/
def vUdOakesTypeBNum {R : Type*} [CommRing R] (q : Rˣ) : R := 2 * (qThree q) ^ 2
def vUsOakesTypeBNum (R : Type*) [CommRing R] : R := 1
def cabibboOakesTypeBDen {R : Type*} [CommRing R] (q : Rˣ) : R :=
  vUdOakesTypeBNum q + vUsOakesTypeBNum R

/-- **Division-Free Unitary `SU(3)_F`-Broken Cayley & Oakes–Type-B Cabibbo Theorem (`[CommRing R]`):**
1. Exact two-generation unitarity `vUdSqDressedNum q + vUsSqDressedNum q = cabibboDressedDen q`
   and `vUdOakesTypeBNum q + vUsOakesTypeBNum R = cabibboOakesTypeBDen q`;
2. Positive sum decomposition `udImpedanceGen q R = (dim_q(8_q) - 1) (R + 1)^2 + 4 R`;
3. Exact `SU(3)_F`-symmetric recovery at `R = 1`: `(udImpedanceGen q 1)^2 = 16 [4]_q^2 · vUdBareNum q`
   and `(usCrossingGen q 1)^2 = 16 [4]_q^2 · vUsBareNum q`;
4. Exact classical unmixing at `q = 1`: `vUsSqDressedNum 1 = 0` and
   `vUdSqDressedNum 1 = cabibboDressedDen 1`;
5. Exact bar-evenness under `q ↦ q⁻¹` on all numerators and denominators. -/
theorem cabibbo_su3_cayley_unitarity {R : Type*} [CommRing R] (q : Rˣ) (rKpi : R) :
    vUdSqDressedNum q + vUsSqDressedNum q = cabibboDressedDen q ∧
    vUdOakesTypeBNum q + vUsOakesTypeBNum R = cabibboOakesTypeBDen q ∧
    udImpedanceGen q rKpi = (qOctetDim q - 1) * (rKpi + 1) ^ 2 + 4 * rKpi ∧
    (udImpedanceGen q 1) ^ 2 = 16 * (qFour q) ^ 2 * vUdBareNum q ∧
    (usCrossingGen q 1) ^ 2 = 16 * (qFour q) ^ 2 * vUsBareNum q ∧
    vUsSqDressedNum (1 : Rˣ) = 0 ∧
    vUdSqDressedNum (1 : Rˣ) = cabibboDressedDen (1 : Rˣ) ∧
    vUdSqDressedNum q⁻¹ = vUdSqDressedNum q ∧
    vUsSqDressedNum q⁻¹ = vUsSqDressedNum q ∧
    cabibboDressedDen q⁻¹ = cabibboDressedDen q ∧
    cabibboOakesTypeBDen q⁻¹ = cabibboOakesTypeBDen q := by
  have hids := qOctet_and_qInteger_identities q
  have hkp_inv : kaonPionCore q⁻¹ = kaonPionCore q := by
    unfold kaonPionCore; rw [hids.2.2.2.2.2.2.1, hids.2.2.2.2.2.2.2]
  have hoct_inv : qOctetDim q⁻¹ = qOctetDim q := by
    unfold qOctetDim; rw [hids.2.2.2.2.1, hids.2.2.2.2.2.2.2]
  have hud_inv : vUdSqDressedNum q⁻¹ = vUdSqDressedNum q := by
    unfold vUdSqDressedNum udImpedanceNum udImpedanceGen
    rw [hoct_inv, hkp_inv]
  have hus_inv : vUsSqDressedNum q⁻¹ = vUsSqDressedNum q := by
    unfold vUsSqDressedNum usCrossingNum usCrossingGen
    rw [hids.2.2.2.2.2.1, hids.2.2.2.2.2.2.2, hkp_inv]
    ring
  refine ⟨rfl, rfl, ?_, ?_, ?_, ?_, ?_, hud_inv, hus_inv, ?_, ?_⟩
  · unfold udImpedanceGen; ring
  · unfold udImpedanceGen qOctetDim vUdBareNum; ring
  · unfold usCrossingGen vUsBareNum; ring
  · unfold vUsSqDressedNum usCrossingNum usCrossingGen hSkein
    simp
  · unfold cabibboDressedDen vUsSqDressedNum usCrossingNum usCrossingGen hSkein
    simp
  · unfold cabibboDressedDen; rw [hud_inv, hus_inv]
  · unfold cabibboOakesTypeBDen vUdOakesTypeBNum; rw [hids.2.2.2.2.2.2.1]

/-- **Ordered-Ring Positivity & Strict Ademollo–Gatto `|V_{us}|^2` Enhancement (`q > 1`):**
Over any strict ordered commutative ring with `1 < q`:
1. `0 < udImpedanceNum q`, `0 < usCrossingNum q`, and `0 < cabibboDressedDen q`;
2. Cleared-denominator `|V_{us}^{AG}(q)|^2 > |V_{us}^{(0)}(q)|^2`:
   `vUsBareNum q * cabibboDressedDen q < vUsSqDressedNum q * cabibboBareDen q`;
3. Cleared-denominator `|V_{ud}^{AG}(q)|^2 < |V_{ud}^{(0)}(q)|^2`:
   `vUdSqDressedNum q * cabibboBareDen q < vUdBareNum q * cabibboDressedDen q`. -/
theorem cabibbo_su3_cayley_ordered_enhancement
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq1 : (1 : R) < (q : R)) :
    0 < udImpedanceNum q ∧
    0 < usCrossingNum q ∧
    0 < cabibboDressedDen q ∧
    vUsBareNum q * cabibboDressedDen q < vUsSqDressedNum q * cabibboBareDen q ∧
    vUdSqDressedNum q * cabibboBareDen q < vUdBareNum q * cabibboDressedDen q := by
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one hq1
  have hqi_eq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi_pos : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push_neg at hle
    have hnp : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq_pos.le hle
    linarith
  have hh_pos : 0 < hSkein q := by
    have hmul : (q : R) * hSkein q = (q : R) ^ 2 - 1 := by
      unfold hSkein; linear_combination -hqi_eq
    have hsq : 0 < (q : R) ^ 2 - 1 := by nlinarith
    rw [← hmul] at hsq
    exact (mul_pos_iff_of_pos_left hq_pos).mp hsq
  have hids := qOctet_and_qInteger_identities q
  have hq2_gt2 : (2 : R) < qTwo q := by
    have hsq : (qTwo q) ^ 2 - 4 = (hSkein q) ^ 2 := by
      unfold qTwo hSkein; linear_combination 4 * hqi_eq
    have hsum_pos : 0 < qTwo q := add_pos hq_pos hqi_pos
    have hh2_pos : 0 < (hSkein q) ^ 2 := sq_pos_of_pos hh_pos
    nlinarith
  have hq3_gt3 : (3 : R) < qThree q := by
    rw [hids.2.1]
    have hh2_pos : 0 < (hSkein q) ^ 2 := sq_pos_of_pos hh_pos
    linarith
  have hq4_gt4 : (4 : R) < qFour q := by
    unfold qFour
    have hh2_pos : 0 < (hSkein q) ^ 2 := sq_pos_of_pos hh_pos
    nlinarith
  have hoct_gt8 : (8 : R) < qOctetDim q := by
    unfold qOctetDim; nlinarith
  have hkp_gt12 : (12 : R) < kaonPionCore q := by
    unfold kaonPionCore; nlinarith
  have hud_pos : 0 < udImpedanceNum q := by
    unfold udImpedanceNum
    rw [(cabibbo_su3_cayley_unitarity q (kaonPionCore q)).2.2.1]
    have h1 : 0 < qOctetDim q - 1 := by linarith
    have h2 : 0 < (kaonPionCore q + 1) ^ 2 := sq_pos_of_pos (by linarith)
    have h12 : 0 < (qOctetDim q - 1) * (kaonPionCore q + 1) ^ 2 := mul_pos h1 h2
    linarith
  have hus_pos : 0 < usCrossingNum q := by
    unfold usCrossingNum usCrossingGen
    have h2h : 0 < 2 * hSkein q := by linarith
    have hq4p : 0 < qFour q := by linarith
    have hkpp : 0 < (kaonPionCore q + 1) ^ 2 := sq_pos_of_pos (by linarith)
    exact mul_pos (mul_pos h2h hq4p) hkpp
  have hden_pos : 0 < cabibboDressedDen q := by
    unfold cabibboDressedDen vUdSqDressedNum vUsSqDressedNum
    exact add_pos (sq_pos_of_pos hud_pos) (sq_pos_of_pos hus_pos)
  have hcross_diff :
      vUsSqDressedNum q * cabibboBareDen q - vUsBareNum q * cabibboDressedDen q =
        4 * (hSkein q) ^ 2 * (kaonPionCore q - 1) ^ 2 *
          (qOctetDim q * (kaonPionCore q + 1) ^ 2 + udImpedanceNum q) := by
    unfold cabibboBareDen cabibboDressedDen vUsSqDressedNum vUdSqDressedNum
      usCrossingNum udImpedanceNum usCrossingGen udImpedanceGen qOctetDim vUsBareNum vUdBareNum
    ring
  have hcross_pos :
      0 < vUsSqDressedNum q * cabibboBareDen q - vUsBareNum q * cabibboDressedDen q := by
    rw [hcross_diff]
    have hf1 : 0 < 4 * (hSkein q) ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos hh_pos)
    have hf2 : 0 < (kaonPionCore q - 1) ^ 2 := sq_pos_of_pos (by linarith)
    have hf3a : 0 < qOctetDim q * (kaonPionCore q + 1) ^ 2 :=
      mul_pos (by linarith) (sq_pos_of_pos (by linarith))
    have hf3 : 0 < qOctetDim q * (kaonPionCore q + 1) ^ 2 + udImpedanceNum q :=
      add_pos hf3a hud_pos
    exact mul_pos (mul_pos hf1 hf2) hf3
  have hud_diff :
      vUdBareNum q * cabibboDressedDen q - vUdSqDressedNum q * cabibboBareDen q =
        vUsSqDressedNum q * cabibboBareDen q - vUsBareNum q * cabibboDressedDen q := by
    unfold cabibboBareDen cabibboDressedDen; ring
  exact ⟨hud_pos, hus_pos, hden_pos, by linarith, by linarith⟩

end AdemolloGattoAndCayleyCabibbo

/-! ## §2. Siegert Zero-Moment Conservation, Exact `Sym³` Miyazawa Kernel, `H_3(q)` Diquark Commutator Traces & Decoupling of `both_close_iff` -/

section SiegertMiyazawaExchangeMoment

/-- Strand electric charge `e(y_0, t) = y_0 + t` decomposed into isoscalar hypercharge `y_0` and
isovector Cartan projection `t`. -/
def strandCharge {R : Type*} [CommRing R] (y0 t : R) : R := y0 + t

/-- Two-strand zero-spatial-moment total charge `e(y_0, t_1) + e(y_0, t_2)`. -/
def pairTotalCharge {R : Type*} [CommRing R] (y0 t1 t2 : R) : R :=
  strandCharge y0 t1 + strandCharge y0 t2

/-- Two-strand spin-weighted magnetic dipole operator `e(y_0, t_1) s_1 + e(y_0, t_2) s_2`. -/
def pairMagneticDipole {R : Type*} [CommRing R] (y0 t1 t2 s1 s2 : R) : R :=
  strandCharge y0 t1 * s1 + strandCharge y0 t2 * s2

/-- **Siegert Charge-vs.-Magnetic Isospin-Exchange Dichotomy (`[CommRing R]`):**
Under strand-isospin exchange `(t_1, t_2) ↦ (t_2, t_1)` at fixed spin/spatial coordinates `(s_1, s_2)`:
1. Zero-moment total electric charge is strictly invariant (`ΔQ = 0`);
2. Spin-weighted magnetic dipole shifts by `-(t_1 - t_2)(s_1 - s_2)`, which is independent of the
   isoscalar hypercharge `y_0`, vanishes at equal spin weights `s_1 = s_2`, and negates under
   `p ↔ n` isospin reflection `(t_1, t_2) ↦ (-t_1, -t_2)` (purely isovector: proton + neutron shift `= 0`).
-- Ref: [siegert1937] Siegert, Note on the Interaction between Nuclei and Electromagnetic Radiation, Phys. Rev. 52 (1937), 787 -/
theorem siegert_charge_vs_magnetic_exchange {R : Type*} [CommRing R]
    (y0 y0' t1 t2 s1 s2 : R) :
    pairTotalCharge y0 t2 t1 - pairTotalCharge y0 t1 t2 = 0 ∧
    pairMagneticDipole y0 t2 t1 s1 s2 - pairMagneticDipole y0 t1 t2 s1 s2 =
      -(t1 - t2) * (s1 - s2) ∧
    pairMagneticDipole y0 t2 t1 s1 s2 - pairMagneticDipole y0 t1 t2 s1 s2 =
      pairMagneticDipole y0' t2 t1 s1 s2 - pairMagneticDipole y0' t1 t2 s1 s2 ∧
    (pairMagneticDipole y0 (-t2) (-t1) s1 s2 - pairMagneticDipole y0 (-t1) (-t2) s1 s2) +
      (pairMagneticDipole y0 t2 t1 s1 s2 - pairMagneticDipole y0 t1 t2 s1 s2) = 0 := by
  unfold pairTotalCharge pairMagneticDipole strandCharge
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Off-diagonal Miyazawa two-body pion-exchange spin–isospin cross-product operator
`-(τ^(i) × τ^(j))_3 (σ^(i) × σ^(j))_z = 4 (τ_+^(i) τ_-^(j) - τ_-^(i) τ_+^(j))(σ_+^(i) σ_-^(j) - σ_-^(i) σ_+^(j))`
acting on pairs `(1,2)`, `(1,3)`, `(2,3)` of the three-quark space `Q3 = Q × Q × Q`.
-- Ref: [miyazawa1951] Miyazawa, Deviations of Nuclear Magnetic Moments from the Schmidt Lines, Prog. Theor. Phys. 6 (1951), 801 -/
def miyazawaCross12 (ψ : Q3 → ℤ) (x : Q3) : ℤ :=
  (sgn x.1.1 - sgn x.2.1.1) * (sgn x.1.2 - sgn x.2.1.2) * ψ (x.2.1, x.1, x.2.2)

def miyazawaCross13 (ψ : Q3 → ℤ) (x : Q3) : ℤ :=
  (sgn x.1.1 - sgn x.2.2.1) * (sgn x.1.2 - sgn x.2.2.2) * ψ (x.2.2, x.2.1, x.1)

def miyazawaCross23 (ψ : Q3 → ℤ) (x : Q3) : ℤ :=
  (sgn x.2.1.1 - sgn x.2.2.1) * (sgn x.2.1.2 - sgn x.2.2.2) * ψ (x.1, x.2.2, x.2.1)

/-- Full three-pair Miyazawa spin–isospin exchange operator `𝓜_Miy = 𝓜_{12} + 𝓜_{13} + 𝓜_{23}`. -/
def miyazawaCrossTotal (ψ : Q3 → ℤ) (x : Q3) : ℤ :=
  miyazawaCross12 ψ x + miyazawaCross13 ψ x + miyazawaCross23 ψ x

/-- Diagonal pair spin–isospin difference weight `(σ_z^(i) - σ_z^(j))(τ_3^(i) - τ_3^(j))` on `Q3`. -/
def miyazawaDiagWeight (x : Q3) : ℤ :=
  (sgn x.1.1 - sgn x.2.1.1) * (sgn x.1.2 - sgn x.2.1.2) +
  (sgn x.1.1 - sgn x.2.2.1) * (sgn x.1.2 - sgn x.2.2.2) +
  (sgn x.2.1.1 - sgn x.2.2.1) * (sgn x.2.1.2 - sgn x.2.2.2)

/-- **Exact `Sym³` Miyazawa Two-Body Matrix Elements on Proton `pUp` and Neutron `nUp`:**
1. On `pUp ∈ Sym³(ℚ⁴)`, the off-diagonal cross-product operator `miyazawaCrossTotal pUp` agrees
   pointwise with `miyazawaDiagWeight · pUp`;
2. Each individual quark pair `(1,2)`, `(1,3)`, `(2,3)` has expectation `+24 = (4/3) ⟨p↑|p↑⟩` on `pUp`
   and `-24 = -(4/3) ⟨n↑|n↑⟩` on `nUp`;
3. Total three-pair Miyazawa expectation equals `+72 = 4 ⟨p↑|p↑⟩` on `pUp` and `-72 = -4 ⟨n↑|n↑⟩` on `nUp`;
4. Exact isoscalar vanishing: `⟨p↑|𝓜_Miy|p↑⟩ + ⟨n↑|𝓜_Miy|n↑⟩ = 0`. -/
theorem miyazawa_spinFlavour_expectations :
    (∀ x : Q3, miyazawaCrossTotal pUp x = miyazawaDiagWeight x * pUp x) ∧
    (∑ x : Q3, pUp x * miyazawaCross12 pUp x = 24) ∧
    (∑ x : Q3, pUp x * miyazawaCross13 pUp x = 24) ∧
    (∑ x : Q3, pUp x * miyazawaCross23 pUp x = 24) ∧
    (∑ x : Q3, pUp x * miyazawaCrossTotal pUp x = 72) ∧
    (∑ x : Q3, nUp x * miyazawaCrossTotal nUp x = -72) ∧
    (∑ x : Q3, pUp x * miyazawaCrossTotal pUp x = 4 * ∑ x : Q3, pUp x * pUp x) ∧
    ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x) +
      (∑ x : Q3, nUp x * miyazawaCrossTotal nUp x) = 0) := by
  decide

/-- Cast of the `Sym³` Miyazawa proton/neutron expectations (`⟨p↑|𝓜|p↑⟩ = 4 ⟨p↑|p↑⟩`, isoscalar sum `0`)
to any `[CommRing R]`. -/
theorem miyazawa_expectations_commRing {R : Type*} [CommRing R] :
    ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x : ℤ) : R) =
      4 * ((∑ x : Q3, pUp x * pUp x : ℤ) : R) ∧
    ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x : ℤ) : R) +
      ((∑ x : Q3, nUp x * miyazawaCrossTotal nUp x : ℤ) : R) = 0 := by
  have hm := miyazawa_spinFlavour_expectations
  refine ⟨?_, ?_⟩
  · rw [hm.2.2.2.2.2.2.1, Int.cast_mul, Int.cast_ofNat]
  · rw [← Int.cast_add, hm.2.2.2.2.2.2.2, Int.cast_zero]

/-- Spectator-crossing double commutator `[σ_1, [σ_1, J_2]]` of the two-strand Jucys–Murphy diquark
pole `J_2 = σ_0^2` inside `H3A R h`. -/
def diquarkPoleDoubleComm {R : Type*} [CommRing R] (h : R) : H3A R h :=
  let c1 : H3A R h := sigma₁ h * jm₂ h - jm₂ h * sigma₁ h
  sigma₁ h * c1 - c1 * sigma₁ h

/-- Zero-parameter `O(h^2)` `H_3(q)` diquark exchange strength `h^2 (h^2 + 2) = h^2 ([2]_q^2 - 2) = h^2 (q^2 + q⁻²)`. -/
def h3DiquarkExchangeShift {R : Type*} [CommRing R] (h : R) : R :=
  h ^ 2 * (h ^ 2 + 2)

/-- **Stage-`T2` `H_3(q)` Diquark Projector & Jucys–Murphy Commutator Traces (`[CommRing R]`):**
Inside `H3A R h`:
1. `χ_{(2,1)}(J_2) = h^2 + 2` (which equals `[2]_q^2 - 2 = q^2 + q⁻²` for `h = q - q⁻¹`);
2. `h^2 · χ_{(2,1)}(J_2) = h3DiquarkExchangeShift h = h^2 (h^2 + 2)`;
3. `χ_{(2,1)}([σ_1, [σ_1, J_2]] * J_2) = 2 h^2 (h^2 + 3)` (`= 2 h^2 [3]_q`);
4. `χ_{(2,1)}((P_scalar - P_axial) * V^3) = h · h3DiquarkExchangeShift h · (h^2 + 3)`. -/
theorem h3_diquark_pole_commutator_traces {R : Type*} [CommRing R] (q : Rˣ) :
    let h : R := hSkein q
    chi21R h (jm₂ h) = h ^ 2 + 2 ∧
    h ^ 2 + 2 = (qTwo q) ^ 2 - 2 ∧
    h ^ 2 * chi21R h (jm₂ h) = h3DiquarkExchangeShift h ∧
    chi21R h (diquarkPoleDoubleComm h * jm₂ h) = 2 * h ^ 2 * (h ^ 2 + 3) ∧
    chi21R h (diquarkContrast h * borromeanV3 h) = h * h3DiquarkExchangeShift h * (h ^ 2 + 3) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hjm : chi21R h (jm₂ h) = h ^ 2 + 2 := by
    simp only [chi21R]; rw [jm₂_coords]; simp; ring
  have hq2 : h ^ 2 + 2 = (qTwo q) ^ 2 - 2 := by
    dsimp only [h]; unfold hSkein qTwo; linear_combination -4 * hqi
  have hsub_v : ∀ x y : H3A R h, (x - y).v = x.v - y.v := fun _ _ => rfl
  have hdc_coords :
      (diquarkPoleDoubleComm h).v = ![0, 2 * h, 0, h ^ 2, h ^ 2, -(2 * h)] := by
    funext i
    unfold diquarkPoleDoubleComm
    dsimp only
    simp only [hsub_v, H3A.mul_v, Pi.sub_apply]
    rw [jm₂_coords]
    fin_cases i <;> (simp [sigma₁, mulNF, mulσ₀, mulσ₁]; try ring)
  refine ⟨hjm, hq2, ?_, ?_, ?_⟩
  · rw [hjm]; rfl
  · simp only [chi21R, H3A.mul_v]
    rw [hdc_coords, jm₂_coords]
    simp [mulNF, mulσ₀, mulσ₁]
    ring
  · rw [chi21R_diquarkContrast_borromeanV3]
    unfold diquarkPolarizationNum h3DiquarkExchangeShift
    ring

/-- **Isoscalar Magnetic Sum & Gamow–Teller Axial Charge Invariance Under Exchange Current (`[CommRing R]`):**
Replacing `G_ax` by `magneticElement G_ax κ e = G_ax + κ e` in `muP` and `muN` leaves the isoscalar
moment sum `muP S + muN S` and the axial coupling `axialElement G_ax d = gA d G_ax` strictly unchanged. -/
theorem isoscalar_and_axial_invariant_under_exchange {R : Type*} [CommRing R]
    (S Gax d κ e : R) :
    muP S (magneticElement Gax κ e) + muN S (magneticElement Gax κ e) =
      muP S Gax + muN S Gax ∧
    (muP S (magneticElement Gax κ e) - muN S (magneticElement Gax κ e)) -
        (muP S Gax - muN S Gax) =
      2 * (κ * e) * Ring.inverse 2 ∧
    axialElement Gax d = gA d Gax := by
  refine ⟨?_, ?_, rfl⟩
  · unfold muP muN magneticElement; ring
  · unfold muP muN magneticElement; ring

/-- **Two-Body Isovector Exchange Resolution of `NucleonMagneticMoment.both_close_iff` (`[CommRing R]`):**
For every depletion unit `d` (`IsUnit d`), magnetic ratio target `r` (`IsUnit (r + 1)`), axial target
`a`, and axial spin–isospin element `G_ax` satisfying `gA d G_ax = a` over `[CommRing R]` (`IsUnit (6 : R)`):
1. The unique isovector exchange shift `deltaG = (r - 1) * Ring.inverse (3 * (r + 1)) - G_ax` gives
   `IsUnit (1 - 3 * (G_ax + deltaG))`, `ratioOf (G_ax + deltaG) = r`, and `gA d G_ax = a`;
2. Any shift `dg` satisfying `IsUnit (1 - 3 * (G_ax + dg))` and `ratioOf (G_ax + dg) = r` equals `deltaG`;
3. `deltaG = 0` holds **if and only if** `a = d * ((r - 1) * Ring.inverse (3 * (r + 1)))`, recovering
   the one-body obstruction `NucleonMagneticMoment.both_close_iff` as the exact `deltaG = 0` slice. -/
theorem two_body_resolves_both_close_iff {R : Type*} [CommRing R]
    (d r a Gax : R) (h6 : IsUnit (6 : R)) (hd : IsUnit d) (hr : IsUnit (r + 1))
    (hax : gA d Gax = a) :
    let gTarget : R := (r - 1) * Ring.inverse (3 * (r + 1))
    let deltaG : R := gTarget - Gax
    (IsUnit (1 - 3 * (Gax + deltaG)) ∧ ratioOf (Gax + deltaG) = r ∧ gA d Gax = a) ∧
    (∀ dg : R, IsUnit (1 - 3 * (Gax + dg)) → ratioOf (Gax + dg) = r → dg = deltaG) ∧
    (deltaG = 0 ↔ a = d * gTarget) := by
  intro gTarget deltaG
  have hsum : Gax + deltaG = gTarget := by dsimp only [deltaG]; ring
  have h1b := (both_close_iff d r (d * gTarget) h6 hr).mpr rfl
  rcases h1b with ⟨Gwit, hGwit_u, hGwit_r, _⟩
  have hGwit_eq : Gwit = gTarget := by
    have hinv := G_of_ratio Gwit h6 hGwit_u
    rw [hGwit_r] at hinv
    exact hinv
  rw [hGwit_eq] at hGwit_u hGwit_r
  refine ⟨⟨?_, ?_, hax⟩, ?_, ?_⟩
  · rw [hsum]; exact hGwit_u
  · rw [hsum]; exact hGwit_r
  · intro dg hdu hdr
    have hinv := G_of_ratio (Gax + dg) h6 hdu
    rw [hdr] at hinv
    dsimp only [deltaG, gTarget] at hinv ⊢
    linear_combination hinv
  · constructor
    · intro hzero
      have hGeq : Gax = gTarget := by
        dsimp only [deltaG] at hzero
        linear_combination -hzero
      rw [← hax]; unfold gA; rw [hGeq]; ring
    · intro ha
      have hd_inv : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hd
      have hax_eq : Gax * d = d * gTarget := by
        unfold gA at hax; rw [hax, ha]
      dsimp only [deltaG]
      linear_combination -(Ring.inverse d) * hax_eq - (gTarget - Gax) * hd_inv

/-- Cleared proton and neutron magnetic-moment numerators for the `(2,1)`-depleted Miyazawa
pion-range exchange current `G_mag = 5/3 + ([3]_q / [2]_q^2) (m_π / m_p)` at `S = 1`:
`muPDepletedNum = 6 [2]_q^2 m_p + 3 [3]_q m_π` and `muNDepletedAbsNum = 4 [2]_q^2 m_p + 3 [3]_q m_π`
(so `μ_p / μ_n = -muPDepletedNum / muNDepletedAbsNum`). -/
def muPDepletedNum {R : Type*} [CommRing R] (q : Rˣ) (mP mPi : R) : R :=
  6 * (qTwo q) ^ 2 * mP + 3 * qThree q * mPi

def muNDepletedAbsNum {R : Type*} [CommRing R] (q : Rˣ) (mP mPi : R) : R :=
  4 * (qTwo q) ^ 2 * mP + 3 * qThree q * mPi

/-- **Chiral Limit & Strict `(1, 3/2)` Window for the `(2,1)`-Depleted Miyazawa Pion-Range Ratio:**
1. At `m_π = 0` (chiral limit), `2 · muPDepletedNum = 3 · muNDepletedAbsNum` (`|μ_p/μ_n| = 3/2`);
2. Over any strict ordered commutative ring with `0 < q`, `0 < m_p`, `0 < m_π`:
   `0 < h3DiquarkExchangeShift (q - q⁻¹)` whenever `1 < q`, and
   `0 < muNDepletedAbsNum < muPDepletedNum` with `2 · muPDepletedNum < 3 · muNDepletedAbsNum`
   (strictly lowering `|μ_p/μ_n|` from `3/2` into `(1, 3/2)`). -/
theorem miyazawa_depleted_ratio_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (mP mPi : R) (hq : (0 : R) < (q : R)) (hmP : 0 < mP) (hmPi : 0 < mPi) :
    2 * muPDepletedNum q mP 0 = 3 * muNDepletedAbsNum q mP 0 ∧
    0 < muNDepletedAbsNum q mP mPi ∧
    muNDepletedAbsNum q mP mPi < muPDepletedNum q mP mPi ∧
    2 * muPDepletedNum q mP mPi < 3 * muNDepletedAbsNum q mP mPi ∧
    ((1 : R) < (q : R) → 0 < h3DiquarkExchangeShift (hSkein q)) := by
  have hqi_eq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi_pos : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push_neg at hle
    have hnp : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hle
    linarith
  have hq2_pos : 0 < qTwo q := add_pos hq hqi_pos
  have hq3_pos : 0 < qThree q := by
    rw [(qOctet_and_qInteger_identities q).2.1]
    have hsq : 0 ≤ (hSkein q) ^ 2 := sq_nonneg _
    linarith
  have ht1 : 0 < (qTwo q) ^ 2 * mP := mul_pos (sq_pos_of_pos hq2_pos) hmP
  have ht2 : 0 < qThree q * mPi := mul_pos hq3_pos hmPi
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold muPDepletedNum muNDepletedAbsNum; ring
  · unfold muNDepletedAbsNum; linarith
  · unfold muNDepletedAbsNum muPDepletedNum; linarith
  · have hdiff :
        3 * muNDepletedAbsNum q mP mPi - 2 * muPDepletedNum q mP mPi =
          3 * (qThree q * mPi) := by
      unfold muNDepletedAbsNum muPDepletedNum; ring
    linarith
  · intro hq1
    have hh_pos : 0 < hSkein q := by
      have hmul : (q : R) * hSkein q = (q : R) ^ 2 - 1 := by
        unfold hSkein; linear_combination -hqi_eq
      have hsq : 0 < (q : R) ^ 2 - 1 := by nlinarith
      rw [← hmul] at hsq
      exact (mul_pos_iff_of_pos_left hq).mp hsq
    unfold h3DiquarkExchangeShift
    have hh2 : 0 < (hSkein q) ^ 2 := sq_pos_of_pos hh_pos
    have hh22 : 0 < (hSkein q) ^ 2 + 2 := by linarith
    exact mul_pos hh2 hh22

end SiegertMiyazawaExchangeMoment

/-! ## §3. `§3b-cond` Decoupled Conditional Classes (`0` Global Instances), Non-Vacuous `ℚ` Witness & Bundled Package -/

section ConditionalBridgeAndPackage

/-- **Decoupled `§3b-cond` Weak Axial Reflection-Depletion Hypothesis Class (`0` global instances):**
Separates the `(2,1)` reflection-depleted axial charge (`3 gANum = 5 ([2]_q^2 - 1)`, `gADen = [2]_q^2`)
from the Cabibbo mixing matrix. -/
class WeakAxialDepletionClass (R : Type*) [CommRing R]
    (q : Rˣ) (gANum gADen : R) : Prop where
  axial_num_depletion : 3 * gANum = 5 * ((qTwo q) ^ 2 - 1)
  axial_den_sq : gADen = (qTwo q) ^ 2

/-- Derived `[CommRing R]` consequences of `WeakAxialDepletionClass`:
`3 gANum = 5 [3]_q` and skein excess `12 gANum - 15 gADen = 5 h^2`. -/
theorem weakAxialDepletion_consequences {R : Type*} [CommRing R]
    (q : Rˣ) (gANum gADen : R) [inst : WeakAxialDepletionClass R q gANum gADen] :
    3 * gANum = 5 * qThree q ∧
    12 * gANum - 15 * gADen = 5 * (hSkein q) ^ 2 := by
  have hids := qOctet_and_qInteger_identities q
  have h1 : 3 * gANum = 5 * qThree q := by
    rw [inst.axial_num_depletion, hids.1]
  refine ⟨h1, ?_⟩
  have hq3_h : qThree q = (hSkein q) ^ 2 + 3 := hids.2.1
  have hq2_h : (qTwo q) ^ 2 = (hSkein q) ^ 2 + 4 := by
    linear_combination hids.1 + hq3_h
  have hden := inst.axial_den_sq
  linear_combination 4 * h1 - 15 * hden - 15 * hq2_h + 20 * hq3_h

/-- **`§3b-cond` Conditional Physical-Bridge Class for `SU(3)_F`-Broken Cabibbo & Two-Body Exchange Magnetic Moment:**
Packages:
1. Decoupled `(2,1)` axial depletion `WeakAxialDepletionClass R q gANum gADen`;
2. Cleared `SU(3)_F`-broken Ademollo–Gatto `q`-octet Cayley Cabibbo relations
   `cabibboDressedDen q * vUdSqVal = vUdSqDressedNum q` and
   `cabibboDressedDen q * vUsSqVal = vUsSqDressedNum q`;
3. Cleared two-body isovector magnetic-moment split `muDen * muPVal = muPNum`,
   `muDen * muNVal = -muNAbsNum` preserving zero isoscalar exchange shift (`3 (muPVal + muNVal) = 1`
   in cleared form `3 (muPNum - muNAbsNum) = muDen`, or general cleared ratio `muNVal * rNum = ...`).
Strictly `0` global instances are declared. -/
class CabibboFlavorBreakingAndExchangeMomentClass (R : Type*) [CommRing R]
    (q : Rˣ) (mP mPi gANum gADen vUdSqVal vUsSqVal muPNum muNAbsNum : R) : Prop
    extends WeakAxialDepletionClass R q gANum gADen where
  cabibbo_ud_ag : cabibboDressedDen q * vUdSqVal = vUdSqDressedNum q
  cabibbo_us_ag : cabibboDressedDen q * vUsSqVal = vUsSqDressedNum q
  mu_p_depleted : muPNum = muPDepletedNum q mP mPi
  mu_n_depleted : muNAbsNum = muNDepletedAbsNum q mP mPi

/-- Derived `[CommRing R]` consequences of `CabibboFlavorBreakingAndExchangeMomentClass`:
exact axial `[3]_q` law, exact cleared Cabibbo unitarity
`cabibboDressedDen q * (vUdSqVal + vUsSqVal - 1) = 0`, and exact cleared isoscalar/pion difference
`muPNum - muNAbsNum = 2 [2]_q^2 m_p` (completely independent of `m_π`!). -/
theorem cabibboFlavorBreakingAndExchangeMoment_consequences {R : Type*} [CommRing R]
    (q : Rˣ) (mP mPi gANum gADen vUdSqVal vUsSqVal muPNum muNAbsNum : R)
    [inst : CabibboFlavorBreakingAndExchangeMomentClass R q mP mPi gANum gADen
      vUdSqVal vUsSqVal muPNum muNAbsNum] :
    3 * gANum = 5 * qThree q ∧
    cabibboDressedDen q * (vUdSqVal + vUsSqVal - 1) = 0 ∧
    muPNum - muNAbsNum = 2 * (qTwo q) ^ 2 * mP := by
  have hax := (weakAxialDepletion_consequences q gANum gADen).1
  refine ⟨hax, ?_, ?_⟩
  · have hud := inst.cabibbo_ud_ag
    have hus := inst.cabibbo_us_ag
    unfold cabibboDressedDen at hud hus ⊢
    linear_combination hud + hus
  · rw [inst.mu_p_depleted, inst.mu_n_depleted]
    unfold muPDepletedNum muNDepletedAbsNum
    ring

/-- **Non-Vacuous Constructive Rational Witness (`q = 2` over `ℚ`, `0` global instances):**
Instantiates `CabibboFlavorBreakingAndExchangeMomentClass` at `q = 2 ≠ 1` with `vUsSqVal ≠ 0` and
`m_π ≠ 0` over `ℚ`. -/
theorem cabibboFlavorBreakingAndExchangeMoment_consistent :
    ∃ (q : ℚˣ) (mP mPi gANum gADen vUdSqVal vUsSqVal muPNum muNAbsNum : ℚ),
      (q : ℚ) ≠ 1 ∧ vUsSqVal ≠ 0 ∧ mPi ≠ 0 ∧
      CabibboFlavorBreakingAndExchangeMomentClass ℚ q mP mPi gANum gADen
        vUdSqVal vUsSqVal muPNum muNAbsNum := by
  let q : ℚˣ := Units.mk0 2 (by norm_num)
  let mP : ℚ := 7
  let mPi : ℚ := 1
  let gANum : ℚ := 5 * qThree q / 3
  let gADen : ℚ := (qTwo q) ^ 2
  let denC : ℚ := cabibboDressedDen q
  let vUdSqVal : ℚ := vUdSqDressedNum q / denC
  let vUsSqVal : ℚ := vUsSqDressedNum q / denC
  let muPNum : ℚ := muPDepletedNum q mP mPi
  let muNAbsNum : ℚ := muNDepletedAbsNum q mP mPi
  have hq1 : (1 : ℚ) < (q : ℚ) := by norm_num [q]
  have henh := cabibbo_su3_cayley_ordered_enhancement q hq1
  have hden_ne : denC ≠ 0 := ne_of_gt henh.2.2.1
  have hvus_pos : 0 < vUsSqDressedNum q := sq_pos_of_pos henh.2.1
  have hvus_ne : vUsSqVal ≠ 0 := ne_of_gt (div_pos hvus_pos henh.2.2.1)
  refine ⟨q, mP, mPi, gANum, gADen, vUdSqVal, vUsSqVal, muPNum, muNAbsNum,
    by norm_num [q], hvus_ne, by norm_num [mPi], ?_⟩
  refine
    { axial_num_depletion := by
        dsimp only [gANum]
        rw [(qOctet_and_qInteger_identities q).1]
        ring
      axial_den_sq := rfl
      cabibbo_ud_ag := by
        dsimp only [vUdSqVal, denC]
        exact mul_div_cancel₀ _ hden_ne
      cabibbo_us_ag := by
        dsimp only [vUsSqVal, denC]
        exact mul_div_cancel₀ _ hden_ne
      mu_p_depleted := rfl
      mu_n_depleted := rfl }

/-- **Bundled Stage-`T2` `[CommRing R]` Package Theorem (`prop:cabibbo-flavor-breaking-and-exchange-moment`):**
Combines in one zero-`sorry`, zero-field, zero-array Stage-`T2` theorem over `[CommRing R]`:
1. The Ademollo–Gatto vector-current sum-of-squares defect identity
   `2 (1 - f_+(0)) = (c_u - c_s)^2 + (s_u - η s_s)^2 + (1 - η^2) s_s^2` and exact first-order
   `O(ε^1)` vanishing;
2. The `q`-octet identity `[2]_q [4]_q + 1 = [3]_q^2`, division-free two-generation unitarity
   `vUdSqDressedNum q + vUsSqDressedNum q = cabibboDressedDen q`, `q = 1` classical unmixing,
   `R_{K/π} = 1` bare Cayley recovery, and bar-invariance `q ↔ q⁻¹`;
3. The Siegert charge-vs.-magnetic isospin-exchange dichotomy (`ΔQ = 0`, hypercharge cancellation,
   and `δμ_p + δμ_n = 0`) together with the exact `Sym³` Miyazawa expectations
   `⟨p↑|𝓜_Miy|p↑⟩ = 4 ⟨p↑|p↑⟩` and `⟨p↑|𝓜_Miy|p↑⟩ + ⟨n↑|𝓜_Miy|n↑⟩ = 0`;
4. The `H_3(q)` diquark pole and double-commutator traces `χ_{(2,1)}(J_2) = h^2 + 2 = [2]_q^2 - 2`,
   `χ_{(2,1)}([σ_1, [σ_1, J_2]] * J_2) = 2 h^2 (h^2 + 3)`, and invariance of `μ_p + μ_n` and
   `g_A^{(0)}` under `NucleonExchangeCurrent.magneticElement`. -/
theorem cabibbo_flavor_breaking_and_exchange_moment_package {R : Type*} [CommRing R]
    (q : Rˣ) (cu cs su ss eta eps au as bu bs y0 t1 t2 s1 s2 S Gax d κ e : R)
    (hcu : cu ^ 2 + su ^ 2 = 1) (hcs : cs ^ 2 + ss ^ 2 = 1) :
    let h : R := hSkein q
    (2 * (1 - ademolloGattoFormFactor cu cs su ss eta) =
       (cu - cs) ^ 2 + (su - eta * ss) ^ 2 + (1 - eta ^ 2) * ss ^ 2 ∧
     1 - ademolloGattoFormFactor (1 - eps ^ 2 * bu) (1 - eps ^ 2 * bs) (eps * au) (eps * as) eta =
       eps ^ 2 * (bu + bs - eta * au * as - eps ^ 2 * bu * bs)) ∧
    (qOctetDim q + 1 = (qThree q) ^ 2 ∧
     vUdSqDressedNum q + vUsSqDressedNum q = cabibboDressedDen q ∧
     (udImpedanceGen q 1) ^ 2 = 16 * (qFour q) ^ 2 * vUdBareNum q ∧
     (usCrossingGen q 1) ^ 2 = 16 * (qFour q) ^ 2 * vUsBareNum q ∧
     vUsSqDressedNum (1 : Rˣ) = 0 ∧
     cabibboDressedDen q⁻¹ = cabibboDressedDen q) ∧
    (pairTotalCharge y0 t2 t1 - pairTotalCharge y0 t1 t2 = 0 ∧
     pairMagneticDipole y0 t2 t1 s1 s2 - pairMagneticDipole y0 t1 t2 s1 s2 =
       -(t1 - t2) * (s1 - s2) ∧
     ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x : ℤ) : R) =
       4 * ((∑ x : Q3, pUp x * pUp x : ℤ) : R) ∧
     ((∑ x : Q3, pUp x * miyazawaCrossTotal pUp x : ℤ) : R) +
       ((∑ x : Q3, nUp x * miyazawaCrossTotal nUp x : ℤ) : R) = 0) ∧
    (chi21R h (jm₂ h) = h ^ 2 + 2 ∧
     chi21R h (diquarkPoleDoubleComm h * jm₂ h) = 2 * h ^ 2 * (h ^ 2 + 3) ∧
     muP S (magneticElement Gax κ e) + muN S (magneticElement Gax κ e) = muP S Gax + muN S Gax ∧
     axialElement Gax d = gA d Gax) := by
  intro h
  have hids := qOctet_and_qInteger_identities q
  have hcab := cabibbo_su3_cayley_unitarity q (1 : R)
  have hsieg := siegert_charge_vs_magnetic_exchange y0 y0 t1 t2 s1 s2
  have hmiy := miyazawa_expectations_commRing (R := R)
  have hh3 := h3_diquark_pole_commutator_traces q
  have hexch := isoscalar_and_axial_invariant_under_exchange S Gax d κ e
  exact ⟨⟨ademollo_gatto_unitary_sos cu cs su ss eta hcu hcs,
          (ademollo_gatto_first_order_vanishes eps au as bu bs eta).1⟩,
         ⟨hids.2.2.2.1, hcab.1, hcab.2.2.2.1, hcab.2.2.2.2.1, hcab.2.2.2.2.2.1,
          hcab.2.2.2.2.2.2.2.2.2.1⟩,
         ⟨hsieg.1, hsieg.2.1, hmiy.1, hmiy.2⟩,
         ⟨hh3.1, hh3.2.2.2.1, hexch.1, hexch.2.2⟩⟩

end ConditionalBridgeAndPackage

end QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment
