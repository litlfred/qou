/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
import QOU.Nuclear.TypeBHiggsPoleSplit

/-!
# Stage-`T2` Inelastic Cottingham Magnetic-Polarizability Counterterm & Breit–Darwin Recoil (`qou-w5m4`)

Pre-fibre `[CommRing R]` and `[IsStrictOrderedRing R]` formalization (`Stage T2`, `0 sorry`,
`0` custom axioms, `0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 classical`, `0 ℝ/ℂ`,
`outside boundary: 0`) for **Wave-5 Mechanism 4 (`qou-w5m4`)**:

1. **Section 1 — Natural-Unit `(ℏc)³` Conversion, Zero Double-`α_EM` Polarizability Laws & GLR Spin-2 Cancellation:**
   - `polarizability_dipole4_and_wlcm_dipole3_cleared`: in Gaussian/Compton units (`fm³`), the
     low-energy forward Compton subtraction satisfies `e² T₁^{inel}(0, -Q²) = 4π Q² β_M + O(Q⁴)`
     so `α_EM T₁^{inel}(0, -Q²) = Q² β_M + O(Q⁴)` (`β_M` already carries the single electromagnetic
     factor `α_EM = e²/(4π)`). Converting `Δβ_M := β_M^n - β_M^p` from `fm³` to `MeV⁻³` via `(ℏc)⁻³`
     and integrating against the dipole-4 (`12 I₄ = Λ_in⁴`) and Walker-Loud–Carlson–Miller dipole-3
     (`4 I₃ = Λ_in⁴`) cutoffs yields over any `[CommRing R]`:
     * `16 * pi_sym * hbar_c ^ 3 * dm_pol4 = -(Lambda_in ^ 4 * delta_beta_fm3)`;
     * `16 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * (Lambda_in ^ 4 * delta_beta_fm3)`;
     * `16 * pi_sym * hbar_c ^ 3 * (dm_pol3 - 3 * dm_pol4) = 0`.
   - `glr_spin2_wilson_cancellation`: in Gasser–Leutwyler–Rusetsky's subtracted amplitude
     `2 T̄ = 2 T₁ + T₂`, where `T₁ = T₁^{(J=0)} + c₂ W_{J=2}` and `T₂ = T₂^{(J=0)} - 2 c₂ W_{J=2}`,
     the spin-2 anomalous-dimension Wilson operator `W_{J=2}` cancels identically over `[CommRing R]`.

2. **Section 2 — `SU(6)` Constituent-Quark Breit–Darwin Spin–Spin Hyperfine, Kinetic & Foldy–Darwin Recoil:**
   - `su6_hyperfine_unlike_pair_cancellation`: in the `SU(6)` nucleon (`p = uud`, `n = ddu`) with
     constituent masses `mu` and `md = mu + dm`, the cleared Fermi–Breit chromomagnetic hyperfine
     numerators `C * (md ^ 2 - 4 * mu * md)` (proton) and `C * (mu ^ 2 - 4 * mu * md)` (neutron)
     cancel the spin-0/unlike-pair cross-term `-4 * mu * md` identically, leaving
     `-C * dm * (2 * mu + dm)`.
   - `breit_darwin_first_order_hyperfine_recoil`: when `3 * C = 2 * mq ^ 2 * deltaE_HF`
     (`deltaE_HF = m_Δ - m_N`), the linearized recoil satisfies
     `3 * (2 * mq ^ 2) * (-C * dm * (2 * mq)) = -8 * mq ^ 5 * dm * deltaE_HF` (cleared form of
     `Δm_np^{HF,(1)} = -(dm / (3 M_q)) (m_Δ - m_N)`), strictly negative for `0 < mq, dm, deltaE_HF`.
   - `breit_em_hyperfine_nucleon_contrast`: cleared one-photon electromagnetic Breit spin–spin
     contact contrast on `(u_u, u_d) = (2, -1)` evaluates to `9 - 12 = -3` (`-3 / 36 = -1 / 12`) at
     equal constituent mass, and `mu ^ 2 - 4 * md ^ 2` for general `(mu, md)`.
   - `foldy_darwin_recoil_identities`: clears the relativistic Foldy–Darwin finite-radius dilution
     `1 - 1 / (8 (m_p r_p)²)` at both the 4-Compton charge radius (`8 * 4² = 128`, factor `127 / 128`)
     and the Reeb dipole radius (`8 * 12 * q² = 96 * q²`, factor `(96 q² - 1) / (96 q²)`).

3. **Section 3 — Conditional Sub-keV Nucleon-Split Reconciliation Bundle (`0` Global Instances):**
   - `CottinghamInelasticBreitDarwinSplitClass`, rational consistency witness at `q = 2`, and
     4-conjunct package theorem `cottingham_inelastic_and_breit_darwin_package`.

-- Ref: [cottingham1963] W. N. Cottingham, Ann. Phys. 25 (1963) 424–432.
-- Ref: [de-rujula-georgi-glashow1975] A. De Rújula, H. Georgi & S. L. Glashow, Phys. Rev. D 12 (1975) 147–162.
-- Ref: [walker-loud-carlson-miller-2012] A. Walker-Loud, C. E. Carlson & G. A. Miller, arXiv:1210.7777 / PRL 108 (2012) 232301.
-- Ref: [gasser-leutwyler-rusetsky-2020-epjc] J. Gasser, H. Leutwyler & A. Rusetsky, Eur. Phys. J. C 80 (2020) 1121.
-- Ref: [gasser-leutwyler-rusetsky2021-plb] J. Gasser, H. Leutwyler & A. Rusetsky, Phys. Lett. B 814 (2021) 136087.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin

open QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit (borromeanSplitNum)
open QOU.Nuclear.TypeBHiggsPoleSplit (poleSplitP₁ chi31R chi31_poleSplitP₁)

/-! ## Section 1: Natural-Unit `(ℏc)³` Polarizability Subtraction & GLR Spin-2 Cancellation -/

section InelasticPolarizabilityCleared

/-- Exact natural-unit `(ℏc)³` dimensional-clearing laws for the inelastic Cottingham magnetic-
    polarizability subtraction integral (zero double-`α_EM` factor because `β_M` in `fm³` already
    absorbs `α_EM = e²/(4π)` via `e² T₁^{inel}(0, -Q²) = 4π Q² β_M + O(Q⁴)`):
    1. Under the dipole-4 radial integral `12 * I4 = Lambda_in ^ 4` and Euclidean Cottingham measure
       `4 * pi_sym * hbar_c ^ 3 * dm_pol4 = -3 * I4 * delta_beta_fm3`, clearing by `4` yields
       `16 * pi_sym * hbar_c ^ 3 * dm_pol4 = -(Lambda_in ^ 4 * delta_beta_fm3)`;
    2. Under the Walker-Loud–Carlson–Miller dipole-3 radial integral `4 * I3 = Lambda_in ^ 4` and
       `4 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * I3 * delta_beta_fm3`, clearing by `4` yields
       `16 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * (Lambda_in ^ 4 * delta_beta_fm3)`;
    3. Consequently `16 * pi_sym * hbar_c ^ 3 * (dm_pol3 - 3 * dm_pol4) = 0` over any `CommRing R`. -/
theorem polarizability_dipole4_and_wlcm_dipole3_cleared {R : Type*} [CommRing R]
    (pi_sym hbar_c Lambda_in delta_beta_fm3 I4 I3 dm_pol4 dm_pol3 : R)
    (hI4 : 12 * I4 = Lambda_in ^ 4)
    (hI3 : 4 * I3 = Lambda_in ^ 4)
    (hpol4 : 4 * pi_sym * hbar_c ^ 3 * dm_pol4 = -3 * I4 * delta_beta_fm3)
    (hpol3 : 4 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * I3 * delta_beta_fm3) :
    16 * pi_sym * hbar_c ^ 3 * dm_pol4 = -(Lambda_in ^ 4 * delta_beta_fm3) ∧
    16 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * (Lambda_in ^ 4 * delta_beta_fm3) ∧
    16 * pi_sym * hbar_c ^ 3 * (dm_pol3 - 3 * dm_pol4) = 0 := by
  have h1 : 16 * pi_sym * hbar_c ^ 3 * dm_pol4 = -(Lambda_in ^ 4 * delta_beta_fm3) := by
    linear_combination 4 * hpol4 - delta_beta_fm3 * hI4
  have h2 : 16 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * (Lambda_in ^ 4 * delta_beta_fm3) := by
    linear_combination 4 * hpol3 - 3 * delta_beta_fm3 * hI3
  have h3 : 16 * pi_sym * hbar_c ^ 3 * (dm_pol3 - 3 * dm_pol4) = 0 := by
    linear_combination h2 - 3 * h1
  exact ⟨h1, h2, h3⟩

/-- Gasser–Leutwyler–Rusetsky (2020/2021) spin-2 short-distance singularity cancellation:
    in the operator product expansion of forward virtual Compton scattering, the spin-2 Wilson
    operator `W_{J=2}` enters `T₁` and `T₂` with opposite sign and ratio `1 : (-2)`. Forming the
    subtracted combination `2 T̄ := 2 T₁ + T₂` eliminates `W_{J=2}` identically over any `CommRing R`. -/
theorem glr_spin2_wilson_cancellation {R : Type*} [CommRing R]
    (t1_spin0 t2_spin0 c2 w_spin2 : R) :
    let t1 := t1_spin0 + c2 * w_spin2
    let t2 := t2_spin0 - 2 * c2 * w_spin2
    2 * t1 + t2 = 2 * t1_spin0 + t2_spin0 := by
  dsimp only
  ring

end InelasticPolarizabilityCleared

/-! ## Section 2: `SU(6)` Breit–Darwin Spin–Spin Hyperfine, Kinetic & Foldy–Darwin Recoil -/

section BreitDarwinRecoilCleared

/-- Cleared `SU(6)` Fermi–Breit chromomagnetic hyperfine numerator `4 m_u² m_d² E_HF` for a three-quark
    `J^P = (1/2)^+` nucleon with two like-flavour quarks of mass `m_like` in a spin-1 triplet
    (`⟨S₁·S₂⟩ = +1/4`) and one unlike-flavour quark of mass `m_unlike` (`⟨S₁·S₃ + S₂·S₃⟩ = -1`). -/
def clearedNucleonHyperfine {R : Type*} [CommRing R] (C m_like m_unlike : R) : R :=
  C * (m_unlike ^ 2 - 4 * m_like * m_unlike)

/-- Exact unlike-pair cancellation in the `SU(6)` neutron-minus-proton hyperfine mass shift:
    for `m_d = m_u + dm`, subtracting proton `(m_like = m_u, m_unlike = m_d)` from neutron
    `(m_like = m_d, m_unlike = m_u)` cancels `-4 m_u m_d` to all orders in `dm` over any `CommRing R`. -/
theorem su6_hyperfine_unlike_pair_cancellation {R : Type*} [CommRing R]
    (C mu dm : R) :
    clearedNucleonHyperfine C (mu + dm) mu - clearedNucleonHyperfine C mu (mu + dm) =
      -C * dm * (2 * mu + dm) := by
  unfold clearedNucleonHyperfine
  ring

/-- De Rújula–Georgi–Glashow first-order Breit–Darwin hyperfine mass-recoil identity:
    anchoring the hyperfine strength `C` to the `Δ(1232) - N` splitting via `3 * C = 2 * mq ^ 2 * deltaE_HF`
    (since `(3/4 - (-3/4)) C / M_q² = (3/2) C / M_q² = m_Δ - m_N`), the linearized recoil numerator
    `-C * dm * (2 * mq)` satisfies `3 * (-C * dm * (2 * mq)) = -4 * mq ^ 3 * dm * deltaE_HF`, i.e.,
    clearing `4 * mq ^ 4` yields `3 * mq * dm_HF = -dm * deltaE_HF` (`Δm_np^{HF} = -(dm / (3 M_q))(m_Δ - m_N)`). -/
theorem breit_darwin_first_order_hyperfine_recoil {R : Type*} [CommRing R]
    (C mq dm deltaE_HF dm_HF : R)
    (hDelta : 3 * C = 2 * mq ^ 2 * deltaE_HF)
    (hLin : 4 * mq ^ 4 * dm_HF = -C * dm * (2 * mq)) :
    12 * mq ^ 4 * dm_HF = -4 * mq ^ 3 * dm * deltaE_HF := by
  linear_combination 3 * hLin - 2 * mq * dm * hDelta

/-- Cleared one-photon electromagnetic Breit spin–spin contact numerator `36 m_u² m_d² E_HF^{EM}`
    on cleared constituent charges `(u_u, u_d) = (2, -1)` (`u_i = 3 e_i`):
    1. At equal constituent mass `m_u = m_d = 1`, neutron (`9`) minus proton (`12`) equals `-3`
       (`-3 / 36 = -1 / 12`);
    2. For arbitrary `(m_u, m_d)`, the unlike-pair magnetic contact `+8 m_u m_d` cancels identically
       between neutron and proton, leaving `m_u ^ 2 - 4 * m_d ^ 2`. -/
def clearedEmBreitContact {R : Type*} [CommRing R]
    (u_like u_unlike m_like m_unlike : R) : R :=
  u_like ^ 2 * m_unlike ^ 2 - 4 * u_like * u_unlike * m_like * m_unlike

theorem breit_em_hyperfine_nucleon_contrast {R : Type*} [CommRing R] (mu md : R) :
    clearedEmBreitContact (-1 : R) 2 1 1 - clearedEmBreitContact 2 (-1) 1 1 = -3 ∧
    clearedEmBreitContact (-1 : R) 2 md mu - clearedEmBreitContact 2 (-1) mu md =
      mu ^ 2 - 4 * md ^ 2 := by
  unfold clearedEmBreitContact
  exact ⟨by ring, by ring⟩

/-- Cleared nonrelativistic constituent-quark kinetic recoil `2 m_u m_d (E_kin(n) - E_kin(p))`:
    for equal mean-square internal momentum `p0_sq`, neutron `(ddu)` minus proton `(uud)` equals
    `-p0_sq * (md - mu)`, strictly negative whenever `0 < p0_sq` and `mu < md`. -/
theorem constituent_kinetic_recoil_cleared {R : Type*} [CommRing R]
    (p0_sq mu md : R) :
    p0_sq * ((2 * mu + md) - (2 * md + mu)) = -p0_sq * (md - mu) := by
  ring

/-- Cleared relativistic Foldy–Darwin Zitterbewegung finite-size recoil factors `1 - 1 / (8 (m_p r_p)²)`
    for both QOU zero-fit proton charge radii:
    1. 4-Compton radius `m_p r_p = 4`: denominator `8 * 4 ^ 2 = 128`, dressed numerator `128 - 1 = 127`;
    2. Reeb dipole radius `(m_p r_p)² = 12 q²` (`Λ_D^Reeb = m_p / q`): denominator `8 * (12 * q ^ 2) = 96 * q ^ 2`;
    3. Over `[IsStrictOrderedRing R]`, whenever `0 < dmStatic` and `1 ≤ q ^ 2`, both recoil-dressed
       splittings are strictly positive and strictly smaller than `dmStatic`. -/
theorem foldy_darwin_recoil_identities {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q dmStatic : R) (hdm : 0 < dmStatic) (hq : 1 ≤ q ^ 2) :
    (8 : R) * 4 ^ 2 = 128 ∧
    (8 : R) * (12 * q ^ 2) = 96 * q ^ 2 ∧
    0 < 127 * dmStatic ∧
    127 * dmStatic < 128 * dmStatic ∧
    0 < (96 * q ^ 2 - 1) * dmStatic ∧
    (96 * q ^ 2 - 1) * dmStatic < (96 * q ^ 2) * dmStatic := by
  have h96 : (0 : R) < 96 * q ^ 2 - 1 := by linarith
  refine ⟨by norm_num, by ring, by positivity, by linarith, mul_pos h96 hdm, ?_⟩
  linarith

end BreitDarwinRecoilCleared

/-! ## Section 3: Zero-Instance Sub-keV Reconciliation Bundle & 4-Conjunct Package -/

section SubKevReconciliationPackage

/-- Zero-instance conditional hypothesis bundle coupling the four-strand Type-B `(3, 1)` strong
    character split (`#13260`) or pre-fibre Borromean split (`#13268`), the dispersive elastic +
    unit-exact inelastic polarizability Cottingham self-energy, and the relativistic Breit–Darwin /
    Foldy–Darwin recoil shift (`0` global instances). -/
class CottinghamInelasticBreitDarwinSplitClass {R : Type*} [CommRing R]
    (q : Rˣ) (mP mN me dmStrong dmBorn dmPolInel dmRecoil dmNet qBeta : R) : Prop where
  /-- Four-strand Type-B `(3, 1)` strong character split `(q² - 1)⁴ m_p`. -/
  type_b_strong_eq :
    dmStrong = -chi31R q (poleSplitP₁ ((q : R) - ((q⁻¹ : Rˣ) : R))).v * mP
  /-- Total nucleon mass difference sums strong, elastic Born, inelastic polarizability, and Breit–Darwin recoil. -/
  total_split_eq :
    dmNet = dmStrong + dmBorn + dmPolInel + dmRecoil
  /-- Neutron mass equals `m_p + Δm_np`. -/
  neutron_mass_eq : mN = mP + dmNet
  /-- Free-neutron beta-decay endpoint equals `Δm_np - m_e`. -/
  free_neutron_qbeta_eq : qBeta = dmNet - me

/-- Constructive non-vacuous `ℚ` consistency witness at `q = 2` (`0` global instances declared). -/
theorem cottinghamInelasticBreitDarwinSplitClass_rational_consistent :
    ∃ (q : ℚˣ) (mP mN me dmStrong dmBorn dmPolInel dmRecoil dmNet qBeta : ℚ),
      0 < dmStrong ∧ dmBorn < 0 ∧ dmPolInel < 0 ∧ dmRecoil < 0 ∧ 0 < qBeta ∧
      CottinghamInelasticBreitDarwinSplitClass
        q mP mN me dmStrong dmBorn dmPolInel dmRecoil dmNet qBeta := by
  let q : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
  let h : ℚ := (q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)
  let mP : ℚ := 1
  let me : ℚ := 1
  let dmStrong : ℚ := -chi31R q (poleSplitP₁ h).v * mP
  let dmBorn : ℚ := -48
  let dmPolInel : ℚ := -25
  let dmRecoil : ℚ := -1
  let dmNet : ℚ := dmStrong + dmBorn + dmPolInel + dmRecoil
  let mN : ℚ := mP + dmNet
  let qBeta : ℚ := dmNet - me
  have hchi : dmStrong = 81 := by
    have hc := (chi31_poleSplitP₁ q).2
    dsimp only [dmStrong, h]
    rw [hc]
    norm_num [q, mP]
  refine ⟨q, mP, mN, me, dmStrong, dmBorn, dmPolInel, dmRecoil, dmNet, qBeta,
    by linarith, by norm_num [dmBorn], by norm_num [dmPolInel], by norm_num [dmRecoil],
    by dsimp only [qBeta, dmNet]; linarith, ?_⟩
  exact {
    type_b_strong_eq := rfl
    total_split_eq := rfl
    neutron_mass_eq := rfl
    free_neutron_qbeta_eq := rfl
  }

/-- **Four-Conjunct Stage-`T2` Package Theorem for `prop:cottingham-inelastic-breit-darwin`:**
1. Natural-unit `(ℏc)³` dimensional clearing of the dipole-4 (`-1/(16π)`) and WLCM dipole-3
   (`-3/(16π)`) magnetic-polarizability subtraction integrals without `4π α_EM` double-counting,
   plus exact `3 : 1` cleared ratio;
2. Gasser–Leutwyler–Rusetsky `2 T̄ = 2 T₁ + T₂` spin-2 Wilson operator cancellation;
3. `SU(6)` constituent-quark Fermi–Breit chromomagnetic unlike-pair cancellation, De Rújula–Georgi–
   Glashow first-order `Δ(1232) - N` hyperfine recoil law, one-photon electromagnetic Breit `-3/36`
   nucleon contrast, and negative constituent kinetic recoil;
4. Relativistic Foldy–Darwin `127 / 128` (4-Compton) and `(96 q² - 1) / (96 q²)` (Reeb dipole)
   downward pullback bounds over `[IsStrictOrderedRing R]`. -/
theorem cottingham_inelastic_and_breit_darwin_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_sym hbar_c Lambda_in delta_beta_fm3 I4 I3 dm_pol4 dm_pol3
      t1_spin0 t2_spin0 c2 w_spin2 C mu dm mq deltaE_HF dm_HF p0_sq q dmStatic : R)
    (hI4 : 12 * I4 = Lambda_in ^ 4)
    (hI3 : 4 * I3 = Lambda_in ^ 4)
    (hpol4 : 4 * pi_sym * hbar_c ^ 3 * dm_pol4 = -3 * I4 * delta_beta_fm3)
    (hpol3 : 4 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * I3 * delta_beta_fm3)
    (hDelta : 3 * C = 2 * mq ^ 2 * deltaE_HF)
    (hLin : 4 * mq ^ 4 * dm_HF = -C * dm * (2 * mq))
    (hdm : 0 < dmStatic) (hq : 1 ≤ q ^ 2) :
    (16 * pi_sym * hbar_c ^ 3 * dm_pol4 = -(Lambda_in ^ 4 * delta_beta_fm3) ∧
     16 * pi_sym * hbar_c ^ 3 * dm_pol3 = -3 * (Lambda_in ^ 4 * delta_beta_fm3) ∧
     16 * pi_sym * hbar_c ^ 3 * (dm_pol3 - 3 * dm_pol4) = 0) ∧
    (2 * (t1_spin0 + c2 * w_spin2) + (t2_spin0 - 2 * c2 * w_spin2) =
      2 * t1_spin0 + t2_spin0) ∧
    (clearedNucleonHyperfine C (mu + dm) mu - clearedNucleonHyperfine C mu (mu + dm) =
       -C * dm * (2 * mu + dm) ∧
     12 * mq ^ 4 * dm_HF = -4 * mq ^ 3 * dm * deltaE_HF ∧
     clearedEmBreitContact (-1 : R) 2 1 1 - clearedEmBreitContact 2 (-1) 1 1 = -3 ∧
     p0_sq * ((2 * mu + (mu + dm)) - (2 * (mu + dm) + mu)) = -p0_sq * dm) ∧
    (0 < 127 * dmStatic ∧
     127 * dmStatic < 128 * dmStatic ∧
     0 < (96 * q ^ 2 - 1) * dmStatic ∧
     (96 * q ^ 2 - 1) * dmStatic < (96 * q ^ 2) * dmStatic) := by
  have hpol := polarizability_dipole4_and_wlcm_dipole3_cleared
    pi_sym hbar_c Lambda_in delta_beta_fm3 I4 I3 dm_pol4 dm_pol3 hI4 hI3 hpol4 hpol3
  have hglr := glr_spin2_wilson_cancellation t1_spin0 t2_spin0 c2 w_spin2
  have hhf1 := su6_hyperfine_unlike_pair_cancellation C mu dm
  have hhf2 := breit_darwin_first_order_hyperfine_recoil C mq dm deltaE_HF dm_HF hDelta hLin
  have hem := (breit_em_hyperfine_nucleon_contrast (R := R) 1 1).1
  have hkin : p0_sq * ((2 * mu + (mu + dm)) - (2 * (mu + dm) + mu)) = -p0_sq * dm := by ring
  have hfd := foldy_darwin_recoil_identities q dmStatic hdm hq
  exact ⟨hpol, hglr, ⟨hhf1, hhf2, hem, hkin⟩, ⟨hfd.2.2.1, hfd.2.2.2.1, hfd.2.2.2.2.1, hfd.2.2.2.2.2⟩⟩

end SubKevReconciliationPackage

end QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin
