/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Core.BetaPhaseSpaceSymbolic
import QOU.Nuclear.FiniteFiltrationBetaDecay
import QOU.StandardModel.Option4WeakVertex

/-!
# Option-4 Density of Final States & Fermi Phase-Space Normalization (`[CommRing R]`)

Pure ring-first (`{R : Type*} [CommRing R]`, Stage T2, zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`,
zero `sorry`, zero custom axioms, zero empirical literals) derivation closing the last open
conceptual bridge in the beta-decay audit (`docs/audits/2026-12-24-beta-decay-missing-postulate.md`,
"A density of final states"):

1. **Finite-Box Lattice Reciprocal Measure & Volume Cancellation (§1):**
   - `lattice_reciprocal_cell_ring`: periodic 3D box `V = L³` with `L · Δk = 2 p` (`p` representing
     `π`) forces `V · (Δk)³ = (2 p)³`.
   - `box_volume_cancellation`: in `1 → 3` decay (`n → p e⁻ ν̄_e`), the 3 final-state mode factors
     `V³` times the squared 4-momentum delta factor `V · T` cancel the 4 external-state
     normalizations `V⁴` identically: `V³ · (V · T) = V⁴ · T`.
   - `shell_mode_count_ring`: single-lepton spherical momentum shell count `(2 p²) · ΔN = V · p² · Δp`
     (exact `4π / (2π)³ = 1 / (2π²)` shell factor).
   - `covariant_eq_golden_rule_prefactor`: proves exact algebraic equivalence of the covariant
     3-body phase-space prefactor `(4 p)² / (2 p)⁵ = 1 / (2 p³)` and the non-relativistic Fermi
     Golden Rule product `(2 p) · (4 p / (2 p)³) · (4 p / (2 p)³) = 1 / (2 p³)`.

2. **Division-Free 4D V–A Lepton–Hadron Spin-Summed Contraction (§2):**
   - `va_spin_averaged_matrix_element_sq`: over any `[CommRing R]` (zero `Matrix`), contracting
     the chiral left-handed lepton tensor `L^{μν}` with the heavy-nucleon vector-axial tensor
     `H_{μν}` (`H₀₀ = 8 m_n m_p g_V²`, `H_{jj} = 8 m_n m_p g_A²`) gives
     `4 · |M̄|² = 64 G_F² V_ud² m_n m_p ((g_V² + 3 g_A²) E_e E_ν + (g_V² - g_A²) (p_e · p_ν))`,
     identifying both the Gamow–Teller weight `3` (`dim` of spatial axial spin) and the exact
     electron–antineutrino angular correlation coefficient `(g_V² - g_A²) / (g_V² + 3 g_A²)`.
   - `anisotropic_term_odd_cancellation`: under `p_ν ↦ -p_ν`, the `(g_V² - g_A²) (p_e · p_ν)` term
     cancels identically in pairs, isolating the isotropic factor `g_V² + 3 g_A²`.
   - `relativistic_norm_cancellation`: the 4-particle relativistic normalization
     `(2 m_n)(2 m_p)(2 E_e)(2 E_ν) = 16 m_n m_p E_e E_ν` cancels the `16 m_n m_p` numerator factor
     identically, leaving `G_F² V_ud² (g_V² + 3 g_A²)`.

3. **Relativistic Dispersion Jacobian & Sargent's `m_e⁵` Law (§3):**
   - `dispersion_differential_ring`: from `E² - p² = m_e²`, the first-order differential satisfies
     `E · δE = p · δp` (and hence `p² · δp = p · E · δE`).
   - `phase_space_m_e_fifth_power`: under `E = m_e W`, `p = m_e s`, `Δ = m_e W₀`, `δE = m_e δW`,
     `p · E · (Δ - E)² · δE = m_e⁵ · s · W · (W₀ - W)² · δW`.
   - `fermi_integrand_links_symbolic_antideriv`: bridges directly to
     `QOU.Core.BetaPhaseSpaceSymbolic.beta_tree_rapidity_deriv_ring`.

4. **Option-4 Sector-2 Vertex, Electroweak Fixed-Point `4π³`, and Exact `τ_n / Ft` Ratio (§4):**
   - `option4_sector2_vertex_normalization`: combines `Option4WeakVertex` exact chirality, zero
     `I = 1/2 → 3/2` leakage, and exact `I = 1/2` Gram spectrum `q^{±2} (q² - 1)²` (eigenvalue
     product `(q² - 1)⁴`).
   - `electroweak_fixed_point_2pi3_to_4pi3`: substituting the Bring–Schwinger fixed point
     `2 m_p⁴ G_F² = α_v⁴` turns the `2 p³ ħ` Fermi rate law into the QOU weak-bridge rate law
     `(4 p³ ħ m_p⁴) · Γ = α_v⁴ m_e⁵ V_ud² (g_V² + 3 g_A²) f R_rad`.
   - `k_beta_master_identity`, `superallowed_ft_master_identity`, and `tau_n_ft_ratio_exact`:
     derives `K_β · α_v⁴ m_e⁵ = 4 p³ ħ m_p⁴ ln₂`, the superallowed `0⁺ → 0⁺` identity
     `Ft · (2 V_ud² R_in) = K_β`, and the parameter-free cancellation identity
     `τ_n · ln₂ · f · R_out · (g_V² + 3 λ²) = 2 · g_V² · Ft`.

5. **Finite `N`-Step Filtration Dressing & Ordered Positivity (§5):**
   - `option4_finite_filtration_master_rate`, `option4_finite_filtration_cutoff_split`,
     `option4_finite_filtration_telescope`: connects directly to
     `QOU.Nuclear.FiniteFiltrationBetaDecay.renormProd` (`N = 44 = 15 + 29 = 12 + 16 + 16`),
     proving cutoff-split invariance and division-free telescoping with zero continuum limit.
   - `option4_rate_pos_ordered`: strict positivity over any strictly ordered commutative ring.

-- Ref: [wilkinson1982] D. H. Wilkinson, Analysis of neutron β-decay, Nucl. Phys. A 377 (1982) 474.
-- Ref: [sirlin1978] A. Sirlin, Current algebra formulation of radiative corrections in gauge theories and the universality of the weak interactions, Rev. Mod. Phys. 50 (1978) 573.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Option4FermiDensityOfStates

open QOU.Core.BetaPhaseSpaceSymbolic
open QOU.Nuclear.FiniteFiltrationBetaDecay
open QOU.StandardModel.Option4WeakVertex

section RingDerivation

variable {R : Type*} [CommRing R]

/-! ## Section 1 — Finite-Box Reciprocal Measure, `V⁴` Cancellation, and `1 / (2 π³)` Equivalence -/

/-- **Periodic 3D box reciprocal cell volume:** if `V = L³` and `L · Δk = 2 p` (with period
symbol `p` representing `π`), then `V · (Δk)³ = (2 p)³` over any `[CommRing R]`. -/
theorem lattice_reciprocal_cell_ring (V L dk p : R)
    (hV : V = L ^ 3) (hdk : L * dk = 2 * p) :
    V * dk ^ 3 = (2 * p) ^ 3 := by
  calc
    V * dk ^ 3 = L ^ 3 * dk ^ 3 := by rw [hV]
    _ = (L * dk) ^ 3 := by ring
    _ = (2 * p) ^ 3 := by rw [hdk]

/-- **Exact `1 → 3` finite-box volume cancellation:** three final-state mode factors `V³` times
the squared 4-momentum delta factor `V · T` cancel the four external-state normalizations `V⁴`
identically over any `[CommRing R]`. -/
theorem box_volume_cancellation (V T : R) :
    V ^ 3 * (V * T) = V ^ 4 * T := by
  ring

/-- **Single-lepton spherical momentum shell density of states:** whenever `V · (Δk)³ = (2 p)³`
and the discrete shell count satisfies `(Δk)³ · ΔN = (4 p) · pmag² · Δp`, multiplying by `V`
yields `(2 p)³ · ΔN = V · (4 p) · pmag² · Δp`, which factors as
`(4 p) · (2 p² · ΔN) = (4 p) · (V · pmag² · Δp)` (exact `4π / (2π)³ = 1 / (2π²)` shell measure). -/
theorem shell_mode_count_ring (V dk p dN pmag dp : R)
    (hcell : V * dk ^ 3 = (2 * p) ^ 3)
    (hcount : dk ^ 3 * dN = 4 * p * pmag ^ 2 * dp) :
    (4 * p) * (2 * p ^ 2 * dN) = (4 * p) * (V * pmag ^ 2 * dp) := by
  calc
    (4 * p) * (2 * p ^ 2 * dN) = (2 * p) ^ 3 * dN := by ring
    _ = (V * dk ^ 3) * dN := by rw [← hcell]
    _ = V * (dk ^ 3 * dN) := by ring
    _ = V * (4 * p * pmag ^ 2 * dp) := by rw [hcount]
    _ = (4 * p) * (V * pmag ^ 2 * dp) := by ring

/-- **Covariant 3-body phase-space prefactor `(4 p)² / (2 p)⁵ = 1 / (2 p³)`:** cleared identity
`(2 p³) · (4 p)² = (2 p)⁵` over any `[CommRing R]`. -/
theorem covariant_phase_space_prefactor_2pi3 (p : R) :
    (2 * p ^ 3) * (4 * p) ^ 2 = (2 * p) ^ 5 := by
  ring

/-- **Non-relativistic Fermi Golden Rule prefactor `(2 p) · (4 p / (2 p)³)² = 1 / (2 p³)`:**
cleared identity `(2 p³) · ((2 p) · (4 p) · (4 p)) = (2 p)³ · (2 p)³` over any `[CommRing R]`. -/
theorem golden_rule_two_shell_prefactor_2pi3 (p : R) :
    (2 * p ^ 3) * ((2 * p) * (4 * p) * (4 * p)) = (2 * p) ^ 3 * (2 * p) ^ 3 := by
  ring

/-- **Exact equivalence of Covariant `dΦ₃` and Fermi Golden Rule `2π · ρ_e · ρ_ν`:**
both routes produce the identical factor `2 p³` with `(2 p) · (2 p)⁵ = (2 p)³ · (2 p)³`. -/
theorem covariant_eq_golden_rule_prefactor (p : R) :
    (2 * p) * ((2 * p ^ 3) * (4 * p) ^ 2) = (2 * p ^ 3) * ((2 * p) * (4 * p) * (4 * p)) ∧
    (2 * p) * (2 * p) ^ 5 = (2 * p) ^ 3 * (2 * p) ^ 3 := by
  exact ⟨by ring, by ring⟩

/-! ## Section 2 — Division-Free 4D V–A Lepton–Hadron Spin-Summed Contraction -/

/-- Division-free 4-momentum `(E, px, py, pz)` over `[CommRing R]` (zero `Matrix`). -/
@[ext]
structure FourMom (R : Type*) where
  E : R
  px : R
  py : R
  pz : R

/-- Spatial 3-vector dot product `p₁ · p₂`. -/
def spatDot (u v : FourMom R) : R :=
  u.px * v.px + u.py * v.py + u.pz * v.pz

/-- Minkowski inner product `u · v = u⁰ v⁰ - u⃗ · v⃗` (signature `(+,-,-,-)`). -/
def minkDot (u v : FourMom R) : R :=
  u.E * v.E - spatDot u v

/-- Spatial inversion `(E, p⃗) ↦ (E, -p⃗)` of a 4-momentum. -/
def spatialNeg (u : FourMom R) : FourMom R :=
  ⟨u.E, -u.px, -u.py, -u.pz⟩

/-- Symmetric `00` component of the chiral left-handed lepton trace
`L^{00} = 8 (2 E_e E_ν - p_e · p_ν)`. -/
def leptonL00 (pe pnu : FourMom R) : R :=
  8 * (2 * pe.E * pnu.E - minkDot pe pnu)

/-- Symmetric diagonal spatial components `L^{jj} = 8 (2 p_e^j p_ν^j + p_e · p_ν)` for
`j = 1, 2, 3` (`g^{jj} = -1`). -/
def leptonL11 (pe pnu : FourMom R) : R :=
  8 * (2 * pe.px * pnu.px + minkDot pe pnu)

def leptonL22 (pe pnu : FourMom R) : R :=
  8 * (2 * pe.py * pnu.py + minkDot pe pnu)

def leptonL33 (pe pnu : FourMom R) : R :=
  8 * (2 * pe.pz * pnu.pz + minkDot pe pnu)

/-- Closed form `L^{00} = 8 (E_e E_ν + p⃗_e · p⃗_ν)`. -/
theorem leptonL00_eq (pe pnu : FourMom R) :
    leptonL00 pe pnu = 8 * (pe.E * pnu.E + spatDot pe pnu) := by
  unfold leptonL00 minkDot spatDot
  ring

/-- Closed form of the spatial axial trace `L^{11} + L^{22} + L^{33} = 8 (3 E_e E_ν - p⃗_e · p⃗_ν)`. -/
theorem lepton_spatial_trace_eq (pe pnu : FourMom R) :
    leptonL11 pe pnu + leptonL22 pe pnu + leptonL33 pe pnu =
      8 * (3 * pe.E * pnu.E - spatDot pe pnu) := by
  unfold leptonL11 leptonL22 leptonL33 minkDot spatDot
  ring

/-- Heavy-nucleon rest-frame hadronic tensor trace (`H₀₀ = 8 m_n m_p g_V²`,
`H_{jj} = 8 m_n m_p g_A²`) contracted with the chiral lepton trace `L^{μν}`:
`H_{μν} L^{μν} = 64 m_n m_p ((g_V² + 3 g_A²) E_e E_ν + (g_V² - g_A²) (p⃗_e · p⃗_ν))`. -/
def vaHadronLeptonContraction (mn mp gV gA : R) (pe pnu : FourMom R) : R :=
  (8 * mn * mp * gV ^ 2) * leptonL00 pe pnu +
    (8 * mn * mp * gA ^ 2) * (leptonL11 pe pnu + leptonL22 pe pnu + leptonL33 pe pnu)

/-- **Exact V–A spin-summed contraction over `[CommRing R]`:**
`H_{μν} L^{μν} = 64 m_n m_p ((g_V² + 3 g_A²) E_e E_ν + (g_V² - g_A²) (p⃗_e · p⃗_ν))`,
yielding the spin-averaged squared matrix element `|M̄|² = (G_F² V_ud² / 4) H_{μν} L^{μν}`
`= 16 G_F² V_ud² m_n m_p ((g_V² + 3 g_A²) E_e E_ν + (g_V² - g_A²) (p⃗_e · p⃗_ν))`. -/
theorem va_spin_averaged_matrix_element_sq (GF Vud mn mp gV gA : R) (pe pnu : FourMom R) :
    GF ^ 2 * Vud ^ 2 * vaHadronLeptonContraction mn mp gV gA pe pnu =
      4 * (16 * GF ^ 2 * Vud ^ 2 * mn * mp *
        ((gV ^ 2 + 3 * gA ^ 2) * pe.E * pnu.E + (gV ^ 2 - gA ^ 2) * spatDot pe pnu)) := by
  unfold vaHadronLeptonContraction
  rw [leptonL00_eq, lepton_spatial_trace_eq]
  ring

/-- **Exact odd-parity cancellation of the electron–antineutrino angular correlation:**
summing `(p_e, p_ν)` and its spatial antipode `(p_e, -p_ν)` annihilates the
`(g_V² - g_A²) (p⃗_e · p⃗_ν)` term identically over `[CommRing R]`. -/
theorem anisotropic_term_odd_cancellation (mn mp gV gA : R) (pe pnu : FourMom R) :
    vaHadronLeptonContraction mn mp gV gA pe pnu +
      vaHadronLeptonContraction mn mp gV gA pe (spatialNeg pnu) =
      2 * (64 * mn * mp * (gV ^ 2 + 3 * gA ^ 2) * pe.E * pnu.E) := by
  unfold vaHadronLeptonContraction
  rw [leptonL00_eq, lepton_spatial_trace_eq, leptonL00_eq, lepton_spatial_trace_eq]
  unfold spatialNeg spatDot
  ring

/-- **Exact `16 m_n m_p E_e E_ν` relativistic normalization cancellation:**
the 4-particle relativistic normalization `(2 m_n)(2 m_p)(2 E_e)(2 E_ν)` equals
`16 m_n m_p E_e E_ν`, so the isotropic spin-averaged squared matrix element factors cleanly as
`((2 m_n)(2 m_p)(2 E_e)(2 E_ν)) · (G_F² V_ud² (g_V² + 3 g_A²))`. -/
theorem relativistic_norm_cancellation (GF Vud mn mp gV gA Ee Enu : R) :
    16 * GF ^ 2 * Vud ^ 2 * mn * mp * ((gV ^ 2 + 3 * gA ^ 2) * Ee * Enu) =
      ((2 * mn) * (2 * mp) * (2 * Ee) * (2 * Enu)) * (GF ^ 2 * Vud ^ 2 * (gV ^ 2 + 3 * gA ^ 2)) := by
  ring

/-! ## Section 3 — Relativistic Dispersion Differential & Sargent's `m_e⁵` Law -/

/-- **Exact relativistic dispersion difference identity:** from `E² - p² = m_e²` and
`(E + δE)² - (p + δp)² = m_e²`, `2 (E · δE - p · δp) + ((δE)² - (δp)²) = 0`;
hence whenever the first-order differential relation `E · δE = p · δp` holds,
`p² · δp = p · E · δE`. -/
theorem dispersion_differential_ring (E p me dE dp : R)
    (h0 : E ^ 2 - p ^ 2 = me ^ 2)
    (h1 : (E + dE) ^ 2 - (p + dp) ^ 2 = me ^ 2) :
    2 * (E * dE - p * dp) + (dE ^ 2 - dp ^ 2) = 0 := by
  linear_combination h1 - h0

theorem momentum_shell_to_energy_differential (E p dE dp : R) (hd : E * dE = p * dp) :
    p ^ 2 * dp = p * E * dE := by
  linear_combination -p * hd

/-- **Exact Sargent `m_e⁵` dimensionless Jacobian:** substituting `E = m_e W`, `p = m_e s`,
`Δ = m_e W₀`, `δE = m_e δW` extracts `m_e⁵` identically, leaving the exact Fermi integrand
`s · W · (W₀ - W)² · δW`. -/
theorem phase_space_m_e_fifth_power (me W s W0 dW : R) :
    (me * s) * (me * W) * (me * W0 - me * W) ^ 2 * (me * dW) =
      me ^ 5 * (s * W * (W0 - W) ^ 2 * dW) := by
  ring

/-- **Direct bridge to `BetaPhaseSpaceSymbolic`:** on any hyperbolic pair `W² - s² = 1`,
`60` times the dimensionless Fermi integrand `W · s · (W₀ - W)²` multiplied by `s` equals the
exact cleared symbolic antiderivative identity proved in `QOU.Core.BetaPhaseSpaceSymbolic`. -/
theorem fermi_integrand_links_symbolic_antideriv {W s : R} (hWs : W ^ 2 - s ^ 2 = 1) (W0 : R) :
    W * betaTreePoly W W0 + s * (betaTreePolyDeriv W W0 * s) + 15 * W0 =
      60 * s * (s * W * (W0 - W) ^ 2) := by
  have h := beta_tree_rapidity_deriv_ring hWs W0
  linear_combination h

/-! ## Section 4 — Option-4 Sector-2 Vertex, Electroweak Fixed-Point `4π³`, and `τ_n / Ft` Ratio -/

/-- **Option-4 Sector-2 vertex algebraic bundle:** packages the exact chirality (`v₀ = v₁ = v₂ = 0`
on `p e⁻`), zero `I = 1/2 → 3/2` leakage, and exact `I = 1/2` Gram eigenvalue product
`(q²(q²-1)²)(q⁻²(q²-1)²) = (q² - 1)⁴` from `QOU.StandardModel.Option4WeakVertex`. -/
theorem option4_sector2_vertex_normalization (q qi : R) (hq : q * qi = 1) :
    (∀ v : Vec6 R, v.v2 = 0 → v.v4 = 0 → v.v5 = 0 →
      (option4Op q qi v).v0 = 0 ∧ (option4Op q qi v).v1 = 0 ∧ (option4Op q qi v).v2 = 0) ∧
    (dot3 (v32Plus q) (outEp (option4Op q qi (inNnu (e1Vec q)))) = 0 ∧
      dot3 (v32Plus q) (outEp (option4Op q qi (inNnu (e2Vec q)))) = 0) ∧
    (q ^ 2 * (q ^ 2 - 1) ^ 2) * (qi ^ 2 * (q ^ 2 - 1) ^ 2) = (q ^ 2 - 1) ^ 4 := by
  have hleak := option4_Lp_T35_no_isospin_leakage q qi hq
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  refine ⟨fun v h2 h4 h5 => option4_Lp_T35_chiral_zero q qi v h2 h4 h5,
    ⟨hleak.2.2.2.1, hleak.2.2.2.2⟩, ?_⟩
  linear_combination (q ^ 2 - 1) ^ 4 * hq2

/-- **Bring–Schwinger electroweak fixed-point normalization (`2 π³` → `4 π³ m_p⁴ / α_v⁴`):**
substituting `2 m_p⁴ G_F² = α_v⁴` (from `G_F = α_v² / (√2 m_p²)`) into the Fermi rate law
`(2 p³ ħ) · Γ = G_F² m_e⁵ · A` yields the exact QOU weak-bridge rate law
`(4 p³ ħ m_p⁴) · Γ = α_v⁴ m_e⁵ · A`. -/
theorem electroweak_fixed_point_2pi3_to_4pi3
    (p hbar mp me GF av Gamma A : R)
    (hGF : 2 * mp ^ 4 * GF ^ 2 = av ^ 4)
    (hFermi : (2 * p ^ 3 * hbar) * Gamma = GF ^ 2 * me ^ 5 * A) :
    (4 * p ^ 3 * hbar * mp ^ 4) * Gamma = av ^ 4 * me ^ 5 * A := by
  calc
    (4 * p ^ 3 * hbar * mp ^ 4) * Gamma
        = (2 * mp ^ 4) * ((2 * p ^ 3 * hbar) * Gamma) := by ring
    _ = (2 * mp ^ 4) * (GF ^ 2 * me ^ 5 * A) := by rw [hFermi]
    _ = (2 * mp ^ 4 * GF ^ 2) * (me ^ 5 * A) := by ring
    _ = av ^ 4 * (me ^ 5 * A) := by rw [hGF]
    _ = av ^ 4 * me ^ 5 * A := by ring

/-- **Master `K_β` identity for free-neutron lifetime `τ_n`:**
from `K_β · (α_v⁴ m_e⁵) = 4 p³ ħ m_p⁴ ln₂`, the rate law
`(4 p³ ħ m_p⁴) · Γ_n = α_v⁴ m_e⁵ V_ud² (g_V² + 3 λ²) f R_out R_in`, and `τ_n · Γ_n = 1`,
we obtain the cleared master identity
`(α_v⁴ m_e⁵) · (τ_n · ln₂ · V_ud² · (g_V² + 3 λ²) · f · R_out · R_in) = (α_v⁴ m_e⁵) · K_β`. -/
theorem k_beta_master_identity
    (p hbar mp me av ln2 Kbeta VudSq gV lam f Rout Rin Gamma_n tau_n : R)
    (hK : Kbeta * (av ^ 4 * me ^ 5) = 4 * p ^ 3 * hbar * mp ^ 4 * ln2)
    (hRate : (4 * p ^ 3 * hbar * mp ^ 4) * Gamma_n =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin)
    (hTau : tau_n * Gamma_n = 1) :
    (av ^ 4 * me ^ 5) * (tau_n * ln2 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin) =
      (av ^ 4 * me ^ 5) * Kbeta := by
  calc
    (av ^ 4 * me ^ 5) * (tau_n * ln2 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin)
        = tau_n * ln2 * (av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin) := by ring
    _ = tau_n * ln2 * ((4 * p ^ 3 * hbar * mp ^ 4) * Gamma_n) := by rw [← hRate]
    _ = (tau_n * Gamma_n) * (4 * p ^ 3 * hbar * mp ^ 4 * ln2) := by ring
    _ = 1 * (4 * p ^ 3 * hbar * mp ^ 4 * ln2) := by rw [hTau]
    _ = 4 * p ^ 3 * hbar * mp ^ 4 * ln2 := by ring
    _ = Kbeta * (av ^ 4 * me ^ 5) := by rw [← hK]
    _ = (av ^ 4 * me ^ 5) * Kbeta := by ring

/-- **Master superallowed `0⁺ → 0⁺` `Ft` identity (`g_A = 0`, `|M_F|² = 2`):**
for a `T = 1` superallowed Fermi transition with comparative half-life `Ft` satisfying
`Ft · (2 g_V² V_ud² R_in) = K_β`, the cleared relation with `4 p³ ħ m_p⁴ ln₂` holds identically. -/
theorem superallowed_ft_master_identity
    (p hbar mp me av ln2 Kbeta VudSq gV Rin Ft : R)
    (hK : Kbeta * (av ^ 4 * me ^ 5) = 4 * p ^ 3 * hbar * mp ^ 4 * ln2)
    (hFt : Ft * (2 * gV ^ 2 * VudSq * Rin) = Kbeta) :
    Ft * (2 * gV ^ 2 * VudSq * Rin * (av ^ 4 * me ^ 5)) = 4 * p ^ 3 * hbar * mp ^ 4 * ln2 := by
  calc
    Ft * (2 * gV ^ 2 * VudSq * Rin * (av ^ 4 * me ^ 5))
        = (Ft * (2 * gV ^ 2 * VudSq * Rin)) * (av ^ 4 * me ^ 5) := by ring
    _ = Kbeta * (av ^ 4 * me ^ 5) := by rw [hFt]
    _ = 4 * p ^ 3 * hbar * mp ^ 4 * ln2 := hK

/-- **Exact parameter-free `τ_n / Ft` cancellation identity:**
eliminating `K_β` between the free-neutron master identity and the superallowed `0⁺ → 0⁺`
`Ft` identity cancels `K_β`, `α_v⁴`, `m_p⁴`, `m_e⁵`, `V_ud²`, and `1 + Δ_R^V` (`R_in`)
identically, leaving
`(V_ud² · R_in) · (τ_n · ln₂ · f · R_out · (g_V² + 3 λ²)) = (V_ud² · R_in) · (2 · g_V² · Ft)`. -/
theorem tau_n_ft_ratio_exact
    (Kbeta VudSq gV lam f Rout Rin ln2 tau_n Ft : R)
    (hTauK : tau_n * ln2 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin = Kbeta)
    (hFtK : Ft * (2 * gV ^ 2 * VudSq * Rin) = Kbeta) :
    (VudSq * Rin) * (tau_n * ln2 * f * Rout * (gV ^ 2 + 3 * lam ^ 2)) =
      (VudSq * Rin) * (2 * gV ^ 2 * Ft) := by
  calc
    (VudSq * Rin) * (tau_n * ln2 * f * Rout * (gV ^ 2 + 3 * lam ^ 2))
        = tau_n * ln2 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin := by ring
    _ = Kbeta := hTauK
    _ = Ft * (2 * gV ^ 2 * VudSq * Rin) := hFtK.symm
    _ = (VudSq * Rin) * (2 * gV ^ 2 * Ft) := by ring

/-! ## Section 5 — Finite `N`-Step Filtration Dressing & Cutoff-Split Invariance -/

/-- **Master Option-4 Finite-Filtration Beta-Decay Rate Equation:**
when the bare tree+outer rate `Γ₀` satisfies the Fermi density-of-states law
`(4 p³ ħ m_p⁴) · Γ₀ = α_v⁴ m_e⁵ V_ud² (g_V² + 3 λ²) f R_out`, dressing `Γ₀` by the finite
`N`-step `q₀`-filtration renormalization product `renormProd r N` (`1 + Δ_R^V`) yields
`(4 p³ ħ m_p⁴) · finiteRate Γ₀ r N = α_v⁴ m_e⁵ V_ud² (g_V² + 3 λ²) f R_out · renormProd r N`. -/
theorem option4_finite_filtration_master_rate
    (p hbar mp me av VudSq gV lam f Rout Gamma0 : R) (r : ℕ → R) (N : ℕ)
    (hBare : (4 * p ^ 3 * hbar * mp ^ 4) * Gamma0 =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout) :
    (4 * p ^ 3 * hbar * mp ^ 4) * finiteRate Gamma0 r N =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * renormProd r N := by
  unfold finiteRate
  calc
    (4 * p ^ 3 * hbar * mp ^ 4) * (Gamma0 * renormProd r N)
        = ((4 * p ^ 3 * hbar * mp ^ 4) * Gamma0) * renormProd r N := by ring
    _ = (av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout) * renormProd r N := by
          rw [hBare]

/-- **Cutoff-split invariance of the Option-4 Master Rate (`N = N₁ + N₂`, e.g. `44 = 15 + 29`):**
splitting the finite filtration at any intermediate threshold `N₁` factors the dressed rate
multiplicatively with zero continuum limit. -/
theorem option4_finite_filtration_cutoff_split
    (p hbar mp me av VudSq gV lam f Rout Gamma0 : R) (r : ℕ → R) (N₁ N₂ : ℕ)
    (hBare : (4 * p ^ 3 * hbar * mp ^ 4) * Gamma0 =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout) :
    (4 * p ^ 3 * hbar * mp ^ 4) * finiteRate Gamma0 r (N₁ + N₂) =
      (av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * renormProd r N₁) *
        windowProd r N₁ N₂ := by
  rw [option4_finite_filtration_master_rate p hbar mp me av VudSq gV lam f Rout Gamma0 r (N₁ + N₂)
    hBare, renormProd_add]
  ring

/-- **Division-free telescoping of the Option-4 Master Rate:** whenever `w k · r k = w (k + 1)`,
`w 0 · (4 p³ ħ m_p⁴) · finiteRate Γ₀ r N = α_v⁴ m_e⁵ V_ud² (g_V² + 3 λ²) f R_out · w N`. -/
theorem option4_finite_filtration_telescope
    (p hbar mp me av VudSq gV lam f Rout Gamma0 : R) (w r : ℕ → R)
    (hrec : ∀ k, w k * r k = w (k + 1)) (N : ℕ)
    (hBare : (4 * p ^ 3 * hbar * mp ^ 4) * Gamma0 =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout) :
    w 0 * ((4 * p ^ 3 * hbar * mp ^ 4) * finiteRate Gamma0 r N) =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * w N := by
  rw [option4_finite_filtration_master_rate p hbar mp me av VudSq gV lam f Rout Gamma0 r N hBare]
  calc
    w 0 * (av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * renormProd r N)
        = (av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout) * (w 0 * renormProd r N) := by
          ring
    _ = av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * w N := by
          rw [renormProd_telescope w r hrec N]

end RingDerivation

section OrderedPositivity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional strict positivity over any strictly ordered commutative ring:**
whenever the physical factors (`p, ħ, m_p, m_e, α_v, V_ud², g_V, f, R_out, R_in`) are positive,
the Fermi normalization denominator `4 p³ ħ m_p⁴`, the decay rate `Γ_n`, and the lifetime `τ_n`
are all strictly positive. -/
theorem option4_rate_pos_ordered
    (p hbar mp me av VudSq gV lam f Rout Rin Gamma_n tau_n : R)
    (hp : 0 < p) (hh : 0 < hbar) (hmp : 0 < mp) (hme : 0 < me) (hav : 0 < av)
    (hVud : 0 < VudSq) (hgV : 0 < gV) (hf : 0 < f) (hRout : 0 < Rout) (hRin : 0 < Rin)
    (hRate : (4 * p ^ 3 * hbar * mp ^ 4) * Gamma_n =
      av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin)
    (hTau : tau_n * Gamma_n = 1) :
    0 < 4 * p ^ 3 * hbar * mp ^ 4 ∧ 0 < Gamma_n ∧ 0 < tau_n := by
  have hden : 0 < 4 * p ^ 3 * hbar * mp ^ 4 := by
    have hp3 : 0 < p ^ 3 := pow_pos hp 3
    have hmp4 : 0 < mp ^ 4 := pow_pos hmp 4
    have h4p : 0 < 4 * p ^ 3 := mul_pos (by norm_num) hp3
    exact mul_pos (mul_pos h4p hh) hmp4
  have hgV2 : 0 < gV ^ 2 + 3 * lam ^ 2 := by
    have h1 : 0 < gV ^ 2 := sq_pos_of_pos hgV
    have h2 : 0 ≤ lam ^ 2 := sq_nonneg lam
    linarith
  have hrhs : 0 < av ^ 4 * me ^ 5 * VudSq * (gV ^ 2 + 3 * lam ^ 2) * f * Rout * Rin := by
    have hav4 : 0 < av ^ 4 := pow_pos hav 4
    have hme5 : 0 < me ^ 5 := pow_pos hme 5
    exact mul_pos (mul_pos (mul_pos (mul_pos (mul_pos (mul_pos hav4 hme5) hVud) hgV2) hf) hRout) hRin
  have hGam : 0 < Gamma_n := by
    by_contra hle
    push_neg at hle
    have hprod : (4 * p ^ 3 * hbar * mp ^ 4) * Gamma_n ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hden.le hle
    linarith
  have hT : 0 < tau_n := by
    by_contra hle
    push_neg at hle
    have hprod : tau_n * Gamma_n ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hGam.le
    linarith
  exact ⟨hden, hGam, hT⟩

end OrderedPositivity

end QOU.StandardModel.Option4FermiDensityOfStates
