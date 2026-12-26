import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Wave 4: Non-Circular Proton Charge Radius `r_p`, Strict Neutron `⟨r_n²⟩ < 0`, & Full 3-Flavor
# Baryon Octet–Decuplet (`N, Λ, Σ, Ξ, Δ, Σ*, Ξ*, Ω`) Mass-Splitting Bridge from Kepler-Locked `R_Bor`

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge unifying:

1. **MIT `1s_{1/2}` Quark-Core & Cloudy-Bag Charge-Radius Algebra from Kepler-Locked `R_Bor`:**
   - Exact cleared massless & massive `1s_{1/2}` cavity RMS radius identity
     `6 x₀² (x₀ - 1) ⟨r²⟩_core = (2 x₀³ - 2 x₀² + 4 x₀ - 3) R_bag²`
     and strict confinement bounds `0 < ⟨r²⟩_core < R_bag²` for every `x₀ > 3/2`.
   - Exact isoscalar / isovector charge-radius decomposition
     `⟨r_p²⟩ + ⟨r_n²⟩ = 2 ⟨r_S²⟩ = ⟨r²⟩_core`, `⟨r_p²⟩ - ⟨r_n²⟩ = 2 ⟨r_V²⟩ = ⟨r²⟩_core + 2 δ⟨r²⟩_π`.
   - Constructive proof of strict negativity `⟨r_n²⟩ < 0` and strict proton enhancement
     `⟨r²⟩_core < ⟨r_p²⟩` in both `N π` and full 64-dim `SU(6)` `N π + Δ(1232) π` channels
     (`75 (1 + P_N + P_Δ) ⟨r_n²⟩ ≤ -18 P_N (⟨r²⟩_{π,N} - ⟨r²⟩_core) < 0`).
   - Exact Kepler-locked `R_Bor = G_q R_4` (`0 < G_q < 1`) contraction `⟨r²⟩_core(R_Bor) < ⟨r²⟩_core(R_4)`
     and explicit finite-size VMD / CM-recoil additive decomposition.

2. **Full 3-Flavor Isospin-Broken (`m_u ≠ m_d ≠ m_s`) Baryon Octet (`8`) & Decuplet (`10`) Mass Algebra:**
   - Division-free `[CommRing R]` formulation of the Borromean color-magnetic hyperfine + 4-channel
     electromagnetic Hamiltonian
     `M(B) = M_0 + ∑ m_i + H ∑ 4(s_i·s_j)/(m_i m_j) + c₁ ∑ Q_i² + c₂ ∑ Q_i Q_j`
     `      + c₃ ∑ 4 Q_i Q_j (s_i·s_j) + c₄ ∑ 4 Q_i Q_j (s_i·s_j)/(m_i m_j)`
     with inverse quark masses `(u, d, s)` (`m_u u = m_d d = m_s s = 1`) and cleared charges
     `Q_u = 2`, `Q_d = Q_s = -1`.
   - **Unconditional Coleman–Glashow Sum Rules (exact `0` over EVERY `[CommRing R]`):**
     both octet `(M_n - M_p) - (M_{Σ^-} - M_{Σ^+}) + (M_{Ξ^-} - M_{Ξ^0}) = 0`
     and decuplet `(M_{Δ^0} - M_{Δ^+}) - (M_{Σ^{*-}} - M_{Σ^{*+}}) + (M_{Ξ^{*-}} - M_{Ξ^{*0}}) = 0`,
     plus the cubic Δ-isospin identity `M_{Δ^{++}} - 3 M_{Δ^+} + 3 M_{Δ^0} - M_{Δ^-} = 0`,
     hold identically even with arbitrary `u ≠ d ≠ s`, color-magnetic hyperfine `H`, and all four
     electromagnetic channels `(c₁, c₂, c₃, c₄)` simultaneously active!
   - **Exact `ΔI = 2` Sigma quadratic splitting:**
     `M_{Σ^+} + M_{Σ^-} - 2 M_{Σ^0} = H (u - d)² + 9 (c₂ + c₃) + c₄ (2 u + d)²`.
   - **Exact Gell-Mann–Okubo, Decuplet Equal-Spacing, 2:1 Curvature, Lipkin–Federman–Rubinstein,
     and Sakharov–Zeldovich / DGG identities:**
     - `Δ_GMO = 2(M_N + M_Ξ) - (3 M_Λ + M_Σ) = 2 H (u - s)²`
     - `Δ_Dec1 = (M_Ω - M_{Ξ^*}) - (M_{Ξ^*} - M_{Σ^*}) = H (u - s)²`
     - `Δ_Dec2 = (M_{Ξ^*} - M_{Σ^*}) - (M_{Σ^*} - M_Δ) = H (u - s)²`
     - `Δ_GMO = 2 Δ_Dec1 = 2 Δ_Dec2`, `Δ_GMO - 2 Δ_Dec1 = 0`
     - `2 (M_{Σ^*} - M_Σ) + 3 (M_Σ - M_Λ) = 2 (M_Δ - M_N)`
     - Full isospin-broken cleared GMO sum-of-squares completion:
       `6 (M_p + M_n + M_{Ξ^0} + M_{Ξ^-}) - 18 M_Λ - 2 (M_{Σ^+} + M_{Σ^0} + M_{Σ^-})`
       `= H (3 (u + d - 2 s)² + (u - d)²) > 0`,
       establishing the sharp positive-curvature hyperfine obstruction unconditionally!

3. **Explicit Open-Boundary Premise (`§3b-cond`, zero global instances, `fake_retirements = 0`):**
   - `ProtonRadiusAndBaryonPremise` isolates the non-perturbative `ρ/ω` VMD pole / CM-recoil shift
     and negative chiral-loop GMO shift without pretending to close them inside static color-magnetic
     hyperfine algebra.

Companion 115/85-dps dual-engine FLINT + mpmath + SymPy probe & certified witness:
- `computations/standard_model/proton_radius_and_baryon_octet_decuplet_probe.py`
- `computations/standard_model/proton-radius-and-baryon-octet-decuplet.witness.json`
- `docs/audits/2026-12-26-proton-radius-and-baryon-octet-decuplet-audit.md`

Verification hygiene: 0 `sorry`, 0 custom axioms, 0 `Matrix`, 0 `[Field]`, 0 `ℝ/ℂ/ℚ`,
0 `Classical`, 0 `Float`, 0 `grind`.
-/

namespace QOU.Nuclear.ProtonRadiusAndBaryonOctetDecupletBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-! ### Part 1: MIT `1s_{1/2}` Quark-Core & Cloudy-Bag Charge-Radius Identities -/

/-- Exact massless `1s_{1/2}` MIT cavity core-radius numerator `2 x₀³ - 2 x₀² + 4 x₀ - 3`. -/
def mitCoreRmsNum (x0 : R) : R :=
  2 * x0 ^ 3 - 2 * x0 ^ 2 + 4 * x0 - 3

/-- Exact massless `1s_{1/2}` MIT cavity wall-gap numerator `4 x₀³ - 4 x₀² - 4 x₀ + 3`. -/
def mitWallGapNum (x0 : R) : R :=
  4 * x0 ^ 3 - 4 * x0 ^ 2 - 4 * x0 + 3

/-- Exact massless `1s_{1/2}` MIT cavity cleared denominator `6 x₀² (x₀ - 1)`. -/
def mitCoreRmsDen (x0 : R) : R :=
  6 * x0 ^ 2 * (x0 - 1)

/-- Exact massive `1s_{1/2}` Dirac-cavity electric charge-radius numerator (cleared). -/
def diracMassiveCoreRmsNum (om mu : R) : R :=
  4 * om ^ 4 - 4 * om ^ 3 + 8 * om ^ 2 - 6 * om
    + (6 * om ^ 2 - 8 * om + 9) * mu
    - (4 * om ^ 2 - 4 * om + 6) * mu ^ 2
    - 6 * mu ^ 3

/-- Exact massive `1s_{1/2}` Dirac-cavity electric charge-radius denominator (cleared). -/
def diracMassiveCoreRmsDen (om mu : R) : R :=
  6 * (om ^ 2 - mu ^ 2) * (2 * om * (om - 1) + mu)

/-- Cleared `3(1 + P_N + P_D)` Cloudy-Bag neutron electric charge-radius numerator. -/
def cbmNeutronR2Num (P_N P_D r2_core r2_piN r2_piD : R) : R :=
  -(2 * P_N * (r2_piN - r2_core)) + P_D * (r2_piD - r2_core)

/-- Cleared `3(1 + P_N + P_D)` Cloudy-Bag proton electric charge-radius numerator. -/
def cbmProtonR2Num (P_N P_D r2_core r2_piN r2_piD : R) : R :=
  3 * (1 + P_N + P_D) * r2_core + 2 * P_N * (r2_piN - r2_core) - P_D * (r2_piD - r2_core)

/-- Exact cleared MIT `1s_{1/2}` core RMS radius and wall-gap identity over any `[CommRing R]`. -/
theorem mit_1s_massless_core_rms_cleared_identity (x0 r2_core R2 : R)
    (h_core : mitCoreRmsDen x0 * r2_core = mitCoreRmsNum x0 * R2) :
    mitCoreRmsNum x0 + mitWallGapNum x0 = mitCoreRmsDen x0 ∧
      mitCoreRmsDen x0 * (R2 - r2_core) = mitWallGapNum x0 * R2 := by
  refine ⟨by unfold mitCoreRmsNum mitWallGapNum mitCoreRmsDen; ring, ?_⟩
  unfold mitCoreRmsDen mitCoreRmsNum at h_core
  unfold mitCoreRmsDen mitWallGapNum
  linear_combination -h_core

/-- Exact massless limit `μ = 0` of the massive `1s_{1/2}` Dirac-cavity RMS charge-radius ratio. -/
theorem mit_1s_massive_core_rms_reduces_to_massless (om : R) :
    diracMassiveCoreRmsNum om 0 = 2 * om * mitCoreRmsNum om ∧
      diracMassiveCoreRmsDen om 0 = 2 * om * mitCoreRmsDen om := by
  unfold diracMassiveCoreRmsNum diracMassiveCoreRmsDen mitCoreRmsNum mitCoreRmsDen
  exact ⟨by ring, by ring⟩

/-- Exact isoscalar / isovector charge-radius decomposition over any `[CommRing R]`:
given `⟨r_p²⟩ = r2_core + dr2_pi` and `⟨r_n²⟩ = -dr2_pi`, the pion cloud cancels identically from
the isoscalar sum `⟨r_p²⟩ + ⟨r_n²⟩ = 2 ⟨r_S²⟩ = r2_core` and doubles in the isovector difference
`⟨r_p²⟩ - ⟨r_n²⟩ = 2 ⟨r_V²⟩ = r2_core + 2 dr2_pi`. -/
theorem charge_radius_isoscalar_isovector_decomposition
    (r2_p r2_n r2_core dr2_pi r2_S r2_V : R)
    (hp : r2_p = r2_core + dr2_pi)
    (hn : r2_n = -dr2_pi)
    (hS : 2 * r2_S = r2_p + r2_n)
    (hV : 2 * r2_V = r2_p - r2_n) :
    r2_p + r2_n = r2_core ∧
      2 * r2_S = r2_core ∧
      2 * r2_V = r2_core + 2 * dr2_pi ∧
      2 * r2_p = 2 * (r2_S + r2_V) ∧
      2 * r2_n = 2 * (r2_S - r2_V) := by
  refine ⟨by linear_combination hp + hn,
    by linear_combination hS + hp + hn,
    by linear_combination hV + hp - hn,
    by linear_combination -hS - hV,
    by linear_combination -hS + hV⟩

/-- Exact cleared Cloudy-Bag `N π + Δ(1232) π` charge-radius conservation & isovector sum rule. -/
theorem cloudy_bag_charge_conservation_and_isoscalar_sum (P_N P_D r2_core r2_piN r2_piD : R) :
    cbmProtonR2Num P_N P_D r2_core r2_piN r2_piD + cbmNeutronR2Num P_N P_D r2_core r2_piN r2_piD =
        3 * (1 + P_N + P_D) * r2_core ∧
      cbmProtonR2Num P_N P_D r2_core r2_piN r2_piD - cbmNeutronR2Num P_N P_D r2_core r2_piN r2_piD =
        3 * (1 + P_N + P_D) * r2_core +
          2 * (2 * P_N * (r2_piN - r2_core) - P_D * (r2_piD - r2_core)) := by
  unfold cbmProtonR2Num cbmNeutronR2Num
  exact ⟨by ring, by ring⟩

/-- Exact finite-size additive proton charge-radius decomposition separating bare core, pion cloud,
vector-meson (`ρ/ω`) core dressing, and CM-recoil correction. -/
theorem finite_size_vmd_recoil_decomposition
    (r2_p_phys r2_n_phys r2_core dr2_pi dr2_vmd dr2_recoil : R)
    (hp : r2_p_phys = r2_core + dr2_pi + dr2_vmd - dr2_recoil)
    (hn : r2_n_phys = -dr2_pi) :
    r2_p_phys + r2_n_phys = r2_core + dr2_vmd - dr2_recoil ∧
      r2_p_phys - r2_n_phys = r2_core + 2 * dr2_pi + dr2_vmd - dr2_recoil := by
  exact ⟨by linear_combination hp + hn, by linear_combination hp - hn⟩

/-! ### Part 2: Full 3-Flavor Isospin-Broken (`m_u ≠ m_d ≠ m_s`) Baryon Octet & Decuplet Algebra -/

/-- General 3-quark baryon mass functional in division-free `[CommRing R]` form:
- `M0`: flavor-independent confinement baseline;
- `m1, m2, m3`: constituent quark masses;
- `x1, x2, x3`: inverse quark masses (`m_i x_i = 1`);
- `q1, q2, q3`: cleared electric charges (`Q_u = 2`, `Q_d = Q_s = -1`, cleared by `3`);
- `s12, s13, s23`: cleared spin-spin matrix elements `4 (s_i · s_j)`;
- `H`: color-magnetic hyperfine coupling (`4 H = A`);
- `c1, c2, c3, c4`: 1-body EM, 2-body Coulomb, mass-independent EM magnetic hyperfine, and
  mass-dependent `1/(m_i m_j)` EM magnetic hyperfine couplings. -/
def baryonMass3Q (M0 H c1 c2 c3 c4 m1 m2 m3 x1 x2 x3 q1 q2 q3 s12 s13 s23 : R) : R :=
  M0 + m1 + m2 + m3
    + H * (x1 * x2 * s12 + x1 * x3 * s13 + x2 * x3 * s23)
    + c1 * (q1 ^ 2 + q2 ^ 2 + q3 ^ 2)
    + c2 * (q1 * q2 + q1 * q3 + q2 * q3)
    + c3 * (q1 * q2 * s12 + q1 * q3 * s13 + q2 * q3 * s23)
    + c4 * (q1 * q2 * x1 * x2 * s12 + q1 * q3 * x1 * x3 * s13 + q2 * q3 * x2 * x3 * s23)

-- Full 8-member Baryon Octet (J = 1/2)
def massP (M0 H c1 c2 c3 c4 mu md u d : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu mu md u u d 2 2 (-1) 1 (-2) (-2)

def massN (M0 H c1 c2 c3 c4 mu md u d : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 md md mu d d u (-1) (-1) 2 1 (-2) (-2)

def massSigmaP (M0 H c1 c2 c3 c4 mu ms u s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu mu ms u u s 2 2 (-1) 1 (-2) (-2)

def massSigma0 (M0 H c1 c2 c3 c4 mu md ms u d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu md ms u d s 2 (-1) (-1) 1 (-2) (-2)

def massSigmaM (M0 H c1 c2 c3 c4 md ms d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 md md ms d d s (-1) (-1) (-1) 1 (-2) (-2)

def massLambda (M0 H c1 c2 c3 c4 mu md ms u d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu md ms u d s 2 (-1) (-1) (-3) 0 0

def massXi0 (M0 H c1 c2 c3 c4 mu ms u s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 ms ms mu s s u (-1) (-1) 2 1 (-2) (-2)

def massXiM (M0 H c1 c2 c3 c4 md ms d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 ms ms md s s d (-1) (-1) (-1) 1 (-2) (-2)

-- Full 10-member Baryon Decuplet (J = 3/2; all pairwise 4(s_i·s_j) = +1)
def massDeltaPP (M0 H c1 c2 c3 c4 mu u : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu mu mu u u u 2 2 2 1 1 1

def massDeltaP (M0 H c1 c2 c3 c4 mu md u d : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu mu md u u d 2 2 (-1) 1 1 1

def massDelta0 (M0 H c1 c2 c3 c4 mu md u d : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu md md u d d 2 (-1) (-1) 1 1 1

def massDeltaM (M0 H c1 c2 c3 c4 md d : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 md md md d d d (-1) (-1) (-1) 1 1 1

def massSigmaStarP (M0 H c1 c2 c3 c4 mu ms u s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu mu ms u u s 2 2 (-1) 1 1 1

def massSigmaStar0 (M0 H c1 c2 c3 c4 mu md ms u d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu md ms u d s 2 (-1) (-1) 1 1 1

def massSigmaStarM (M0 H c1 c2 c3 c4 md ms d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 md md ms d d s (-1) (-1) (-1) 1 1 1

def massXiStar0 (M0 H c1 c2 c3 c4 mu ms u s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 mu ms ms u s s 2 (-1) (-1) 1 1 1

def massXiStarM (M0 H c1 c2 c3 c4 md ms d s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 md ms ms d s s (-1) (-1) (-1) 1 1 1

def massOmegaM (M0 H c1 c2 c3 c4 ms s : R) : R :=
  baryonMass3Q M0 H c1 c2 c3 c4 ms ms ms s s s (-1) (-1) (-1) 1 1 1

/-- **Unconditional Exact Octet Coleman–Glashow Sum Rule over every `[CommRing R]`:**
`(M_n - M_p) - (M_{Σ^-} - M_{Σ^+}) + (M_{Ξ^-} - M_{Ξ^0}) = 0` identically for ALL
`(M0, m_u, m_d, m_s, u, d, s, H, c1, c2, c3, c4)` — surviving full isospin breaking (`m_u ≠ m_d`),
`1/(m_i m_j)` color-magnetic hyperfine `H`, 1-body EM `c1`, 2-body Coulomb `c2`, mass-independent
EM magnetic hyperfine `c3`, AND mass-dependent `1/(m_i m_j)` EM magnetic hyperfine `c4`! -/
theorem coleman_glashow_octet_isospin_sum_rule_exact
    (M0 H c1 c2 c3 c4 mu md ms u d s : R) :
    (massN M0 H c1 c2 c3 c4 mu md u d - massP M0 H c1 c2 c3 c4 mu md u d)
      - (massSigmaM M0 H c1 c2 c3 c4 md ms d s - massSigmaP M0 H c1 c2 c3 c4 mu ms u s)
      + (massXiM M0 H c1 c2 c3 c4 md ms d s - massXi0 M0 H c1 c2 c3 c4 mu ms u s) = 0 := by
  unfold massN massP massSigmaM massSigmaP massXiM massXi0 baryonMass3Q
  ring

/-- **Unconditional Exact Decuplet Coleman–Glashow & Cubic Δ-Isospin Sum Rules over `[CommRing R]`:**
Both `(M_{Δ^0} - M_{Δ^+}) - (M_{Σ^{*-}} - M_{Σ^{*+}}) + (M_{Ξ^{*-}} - M_{Ξ^{*0}}) = 0` and
`M_{Δ^{++}} - 3 M_{Δ^+} + 3 M_{Δ^0} - M_{Δ^-} = 0` hold identically for ALL
`(M0, m_u, m_d, m_s, u, d, s, H, c1, c2, c3, c4)`. -/
theorem coleman_glashow_decuplet_isospin_and_cubic_identities
    (M0 H c1 c2 c3 c4 mu md ms u d s : R) :
    ((massDelta0 M0 H c1 c2 c3 c4 mu md u d - massDeltaP M0 H c1 c2 c3 c4 mu md u d)
      - (massSigmaStarM M0 H c1 c2 c3 c4 md ms d s - massSigmaStarP M0 H c1 c2 c3 c4 mu ms u s)
      + (massXiStarM M0 H c1 c2 c3 c4 md ms d s - massXiStar0 M0 H c1 c2 c3 c4 mu ms u s) = 0) ∧
    (massDeltaPP M0 H c1 c2 c3 c4 mu u
      - 3 * massDeltaP M0 H c1 c2 c3 c4 mu md u d
      + 3 * massDelta0 M0 H c1 c2 c3 c4 mu md u d
      - massDeltaM M0 H c1 c2 c3 c4 md d = 0) := by
  unfold massDeltaPP massDeltaP massDelta0 massDeltaM massSigmaStarM massSigmaStarP
    massXiStarM massXiStar0 baryonMass3Q
  exact ⟨by ring, by ring⟩

/-- **Exact `ΔI = 2` Sigma Isospin Quadratic Splitting over every `[CommRing R]`:**
`M_{Σ^+} + M_{Σ^-} - 2 M_{Σ^0} = H (u - d)² + 9 (c2 + c3) + c4 (2 u + d)²`. -/
theorem sigma_isospin_deltaI2_quadratic_identity
    (M0 H c1 c2 c3 c4 mu md ms u d s : R) :
    massSigmaP M0 H c1 c2 c3 c4 mu ms u s
      + massSigmaM M0 H c1 c2 c3 c4 md ms d s
      - 2 * massSigma0 M0 H c1 c2 c3 c4 mu md ms u d s =
    H * (u - d) ^ 2 + 9 * (c2 + c3) + c4 * (2 * u + d) ^ 2 := by
  unfold massSigmaP massSigmaM massSigma0 baryonMass3Q
  ring

/-- **Exact Octet Gell-Mann–Okubo Hyperfine Defect over every `[CommRing R]`**
(strong isospin-symmetric limit `m_d = m_u`, `d = u`, `c_i = 0`):
`2 (M_N + M_Ξ) - (3 M_Λ + M_Σ) = 2 H (u - s)²`. -/
theorem gmo_octet_hyperfine_defect_exact (M0 H mu ms u s : R) :
    2 * (massP M0 H 0 0 0 0 mu mu u u + massXi0 M0 H 0 0 0 0 mu ms u s)
      - (3 * massLambda M0 H 0 0 0 0 mu mu ms u u s + massSigmaP M0 H 0 0 0 0 mu ms u s) =
    2 * H * (u - s) ^ 2 := by
  unfold massP massXi0 massLambda massSigmaP baryonMass3Q
  ring

/-- **Exact Decuplet Equal-Spacing Defects, 2:1 Octet-to-Decuplet Curvature Law, and
Lipkin–Federman–Rubinstein Cancellation over every `[CommRing R]`:**
1. `(M_Ω - M_{Ξ^*}) - (M_{Ξ^*} - M_{Σ^*}) = H (u - s)²`;
2. `(M_{Ξ^*} - M_{Σ^*}) - (M_{Σ^*} - M_Δ) = H (u - s)²`;
3. `2 (M_N + M_Ξ) - (3 M_Λ + M_Σ) = 2 ((M_Ω - M_{Ξ^*}) - (M_{Ξ^*} - M_{Σ^*}))`;
4. `2 (M_N + M_Ξ) - (3 M_Λ + M_Σ) - 2 (M_Ω - 2 M_{Ξ^*} + M_{Σ^*}) = 0`. -/
theorem decuplet_equal_spacing_and_two_to_one_curvature_law (M0 H mu ms u s : R) :
    let mN := massP M0 H 0 0 0 0 mu mu u u
    let mL := massLambda M0 H 0 0 0 0 mu mu ms u u s
    let mS := massSigmaP M0 H 0 0 0 0 mu ms u s
    let mX := massXi0 M0 H 0 0 0 0 mu ms u s
    let mD := massDeltaPP M0 H 0 0 0 0 mu u
    let mSs := massSigmaStarP M0 H 0 0 0 0 mu ms u s
    let mXs := massXiStar0 M0 H 0 0 0 0 mu ms u s
    let mO := massOmegaM M0 H 0 0 0 0 ms s
    ((mO - mXs) - (mXs - mSs) = H * (u - s) ^ 2) ∧
      ((mXs - mSs) - (mSs - mD) = H * (u - s) ^ 2) ∧
      (2 * (mN + mX) - (3 * mL + mS) = 2 * ((mO - mXs) - (mXs - mSs))) ∧
      (2 * (mN + mX) - (3 * mL + mS) - 2 * (mO - 2 * mXs + mSs) = 0) := by
  dsimp only
  unfold massP massLambda massSigmaP massXi0 massDeltaPP massSigmaStarP massXiStar0
    massOmegaM baryonMass3Q
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Exact Sakharov–Zeldovich / De Rújula–Georgi–Glashow Universal Octet–Decuplet Sum Rule:**
`2 (M_{Σ^*} - M_Σ) + 3 (M_Σ - M_Λ) = 2 (M_Δ - M_N)` and exact hyperfine splittings:
`M_Δ - M_N = 6 H u²`, `M_{Σ^*} - M_Σ = 6 H u s`, `M_{Ξ^*} - M_Ξ = 6 H u s`,
`M_Σ - M_Λ = 4 H u (u - s)`. -/
theorem sakharov_zeldovich_dgg_universal_sum_rule (M0 H mu ms u s : R) :
    let mN := massP M0 H 0 0 0 0 mu mu u u
    let mL := massLambda M0 H 0 0 0 0 mu mu ms u u s
    let mS := massSigmaP M0 H 0 0 0 0 mu ms u s
    let mX := massXi0 M0 H 0 0 0 0 mu ms u s
    let mD := massDeltaPP M0 H 0 0 0 0 mu u
    let mSs := massSigmaStarP M0 H 0 0 0 0 mu ms u s
    let mXs := massXiStar0 M0 H 0 0 0 0 mu ms u s
    (mD - mN = 6 * H * u ^ 2) ∧
      (mSs - mS = 6 * H * u * s) ∧
      (mXs - mX = 6 * H * u * s) ∧
      (mS - mL = 4 * H * u * (u - s)) ∧
      (2 * (mSs - mS) + 3 * (mS - mL) = 2 * (mD - mN)) := by
  dsimp only
  unfold massP massLambda massSigmaP massXi0 massDeltaPP massSigmaStarP massXiStar0 baryonMass3Q
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **Full Isospin-Broken (`m_u ≠ m_d ≠ m_s`) Cleared GMO Sum-of-Squares Completion:**
Over every `[CommRing R]` (strong sector `c_i = 0`), the `6×`-cleared isospin-averaged octet
Gell-Mann–Okubo defect equals the exact positive-semidefinite quadratic form
`H * (3 * (u + d - 2 * s)² + (u - d)²)`. -/
theorem gmo_isospin_averaged_sos_identity (M0 H mu md ms u d s : R) :
    6 * (massP M0 H 0 0 0 0 mu md u d + massN M0 H 0 0 0 0 mu md u d
          + massXi0 M0 H 0 0 0 0 mu ms u s + massXiM M0 H 0 0 0 0 md ms d s)
      - 18 * massLambda M0 H 0 0 0 0 mu md ms u d s
      - 2 * (massSigmaP M0 H 0 0 0 0 mu ms u s
          + massSigma0 M0 H 0 0 0 0 mu md ms u d s
          + massSigmaM M0 H 0 0 0 0 md ms d s) =
    H * (3 * (u + d - 2 * s) ^ 2 + (u - d) ^ 2) := by
  unfold massP massN massXi0 massXiM massLambda massSigmaP massSigma0 massSigmaM baryonMass3Q
  ring

end CommRingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Part 3: Strict Positivity, `⟨r_n²⟩ < 0`, Kepler-Locked `R_Bor` Contraction, & GMO Obstruction -/

/-- **Strict Confinement of the Massless MIT `1s_{1/2}` Quark Core (`0 < ⟨r²⟩_core < R_bag²`):**
For every cavity eigenvalue `x₀` with `3 < 2 * x₀` (satisfied by `x₀ = 2.0427869...`) and every
`R2 > 0`, the exact cleared core RMS radius satisfies `0 < r2_core < R2` strictly. -/
theorem mit_1s_massless_core_rms_strict_bounds (x0 r2_core R2 : R)
    (hx : 3 < 2 * x0) (hR : 0 < R2)
    (h_core : mitCoreRmsDen x0 * r2_core = mitCoreRmsNum x0 * R2) :
    0 < r2_core ∧ r2_core < R2 := by
  set t : R := 2 * x0 - 3
  have ht : 0 < t := by dsimp only [t]; linarith
  have hx_pos : 0 < x0 := by linarith
  have hx1 : 0 < x0 - 1 := by linarith
  have hden_pos : 0 < mitCoreRmsDen x0 := by
    unfold mitCoreRmsDen
    exact mul_pos (mul_pos (by norm_num) (pow_pos hx_pos 2)) hx1
  have hnum_eq : 8 * mitCoreRmsNum x0 = 2 * t ^ 3 + 14 * t ^ 2 + 46 * t + 42 := by
    unfold mitCoreRmsNum; dsimp only [t]; ring
  have hgap_eq : 8 * mitWallGapNum x0 = 4 * t ^ 3 + 28 * t ^ 2 + 44 * t + 12 := by
    unfold mitWallGapNum; dsimp only [t]; ring
  have ht2 : 0 < t ^ 2 := pow_pos ht 2
  have ht3 : 0 < t ^ 3 := pow_pos ht 3
  have hnum_pos : 0 < mitCoreRmsNum x0 := by linarith
  have hgap_pos : 0 < mitWallGapNum x0 := by linarith
  have hgap_rel := (mit_1s_massless_core_rms_cleared_identity x0 r2_core R2 h_core).2
  have hr_pos : 0 < r2_core := by nlinarith
  have hr_lt : r2_core < R2 := by nlinarith
  exact ⟨hr_pos, hr_lt⟩

/-- **Constructive Strict Negativity of the Neutron Charge Radius (`⟨r_n²⟩ < 0`) in the `N π`
Cloudy-Bag Channel:**
Whenever `0 < P_N` and the pion cloud extends strictly beyond the quark core (`r2_core < r2_piN`),
the exact cleared `N π` charge radii satisfy `⟨r_n²⟩ < 0` and `r2_core < ⟨r_p²⟩` strictly! -/
theorem neutron_charge_radius_strictly_negative_Npi (P_N r2_core r2_piN r2_n r2_p : R)
    (hPN : 0 < P_N) (h_ext : r2_core < r2_piN)
    (hn : 3 * (1 + P_N) * r2_n = -(2 * P_N * (r2_piN - r2_core)))
    (hp : r2_p + r2_n = r2_core) :
    r2_n < 0 ∧ r2_core < r2_p := by
  have hden : 0 < 3 * (1 + P_N) := by linarith
  have hrhs : 0 < 2 * P_N * (r2_piN - r2_core) := by nlinarith
  have hrn_neg : r2_n < 0 := by nlinarith
  have hrp_gt : r2_core < r2_p := by linarith
  exact ⟨hrn_neg, hrp_gt⟩

/-- **Constructive Strict Negativity of `⟨r_n²⟩ < 0` in the Full 64-dim `SU(6)` `N π + Δ(1232) π`
Cloudy-Bag Channel:**
Under the exact 64-dim `SU(6)` coupling bound `25 P_D ≤ 32 P_N` (equality at `ΔM = 0`, strict
inequality for `M_Δ > M_N`) and the heavier-channel range bound `r2_piD ≤ r2_piN`, proves the
exact uniform negative upper bound
`75 (1 + P_N + P_D) ⟨r_n²⟩ ≤ -18 P_N (r2_piN - r2_core) < 0`,
hence `⟨r_n²⟩ < 0` and `r2_core < ⟨r_p²⟩` strictly! -/
theorem neutron_charge_radius_strictly_negative_ND_su6
    (P_N P_D r2_core r2_piN r2_piD r2_n r2_p : R)
    (hPN : 0 < P_N) (hPD_nonneg : 0 ≤ P_D) (h_su6 : 25 * P_D ≤ 32 * P_N)
    (h_ext : r2_core < r2_piN) (h_range : r2_piD ≤ r2_piN)
    (hn : 3 * (1 + P_N + P_D) * r2_n = cbmNeutronR2Num P_N P_D r2_core r2_piN r2_piD)
    (hp : r2_p + r2_n = r2_core) :
    75 * (1 + P_N + P_D) * r2_n ≤ -(18 * P_N * (r2_piN - r2_core)) ∧
      r2_n < 0 ∧ r2_core < r2_p := by
  have h1 : 75 * (1 + P_N + P_D) * r2_n =
      -(50 * P_N * (r2_piN - r2_core)) + 25 * P_D * (r2_piD - r2_core) := by
    unfold cbmNeutronR2Num at hn
    linear_combination 25 * hn
  have h2 : 25 * P_D * (r2_piD - r2_core) ≤ 25 * P_D * (r2_piN - r2_core) := by nlinarith
  have h3 : 25 * P_D * (r2_piN - r2_core) ≤ 32 * P_N * (r2_piN - r2_core) := by nlinarith
  have h_ub : 75 * (1 + P_N + P_D) * r2_n ≤ -(18 * P_N * (r2_piN - r2_core)) := by linarith
  have hden : 0 < 75 * (1 + P_N + P_D) := by linarith
  have hneg_rhs : -(18 * P_N * (r2_piN - r2_core)) < 0 := by nlinarith
  have hrn_neg : r2_n < 0 := by nlinarith
  have hrp_gt : r2_core < r2_p := by linarith
  exact ⟨h_ub, hrn_neg, hrp_gt⟩

/-- **Strict Kepler-Locked `R_Bor` Contraction vs Classical `R_4`:**
Since the `q`-Catalan contraction factor satisfies `0 < G_q < 1`, the Borromean quark-core
charge radius squared `r2_core(R_Bor) = G_q² r2_core(R_4)` is strictly smaller than the
Kepler-excluded classical `R_4` core radius squared `r2_core(R_4)`. -/
theorem kepler_locked_rBor_strictly_below_r4_core_radius (G_q r2_core_R4 r2_core_RBor : R)
    (hG0 : 0 < G_q) (hG1 : G_q < 1) (hr4 : 0 < r2_core_R4)
    (hscale : r2_core_RBor = G_q ^ 2 * r2_core_R4) :
    0 < r2_core_RBor ∧ r2_core_RBor < r2_core_R4 := by
  have hG2_pos : 0 < G_q ^ 2 := pow_pos hG0 2
  have hG2_lt1 : G_q ^ 2 < 1 := by nlinarith
  refine ⟨by rw [hscale]; exact mul_pos hG2_pos hr4, ?_⟩
  rw [hscale]
  nlinarith

/-- **Sharp Positive-Curvature Hyperfine Obstruction for Octet GMO & Decuplet Equal Spacing:**
For every positive color-magnetic coupling `H > 0` and strict strange-quark heaviness `s < u`
(equivalently `0 < m_u < m_s` with `m_u u = m_s s = 1`), the octet Gell-Mann–Okubo defect and
both decuplet second differences are ALL strictly positive (`Δ_GMO = 2 Δ_Dec1 = 2 Δ_Dec2 > 0`).
Hence static color-magnetic hyperfine alone can never produce a negative octet GMO defect. -/
theorem gmo_and_decuplet_strict_positive_curvature_obstruction (M0 H mu ms u s : R)
    (hH : 0 < H) (hsu : s < u) :
    let mN := massP M0 H 0 0 0 0 mu mu u u
    let mL := massLambda M0 H 0 0 0 0 mu mu ms u u s
    let mS := massSigmaP M0 H 0 0 0 0 mu ms u s
    let mX := massXi0 M0 H 0 0 0 0 mu ms u s
    let mD := massDeltaPP M0 H 0 0 0 0 mu u
    let mSs := massSigmaStarP M0 H 0 0 0 0 mu ms u s
    let mXs := massXiStar0 M0 H 0 0 0 0 mu ms u s
    let mO := massOmegaM M0 H 0 0 0 0 ms s
    0 < 2 * (mN + mX) - (3 * mL + mS) ∧
      0 < (mO - mXs) - (mXs - mSs) ∧
      0 < (mXs - mSs) - (mSs - mD) := by
  dsimp only
  have h_gmo := gmo_octet_hyperfine_defect_exact M0 H mu ms u s
  have h_dec := decuplet_equal_spacing_and_two_to_one_curvature_law M0 H mu ms u s
  have hsq : 0 < (u - s) ^ 2 := by nlinarith
  have hHsq : 0 < H * (u - s) ^ 2 := mul_pos hH hsq
  refine ⟨by rw [h_gmo]; linarith, by rw [h_dec.1]; exact hHsq, by rw [h_dec.2.1]; exact hHsq⟩

/-- **Full Isospin-Broken (`m_u ≠ m_d ≠ m_s`) Strict Positivity of Cleared Octet GMO Defect:**
Whenever `H > 0` and the three inverse quark masses are not all equal (`u ≠ d ∨ u + d ≠ 2 * s`),
the cleared isospin-averaged octet GMO defect is strictly positive. -/
theorem gmo_isospin_broken_strict_positivity (M0 H mu md ms u d s : R)
    (hH : 0 < H) (hneq : u ≠ d ∨ u + d ≠ 2 * s) :
    0 < 6 * (massP M0 H 0 0 0 0 mu md u d + massN M0 H 0 0 0 0 mu md u d
              + massXi0 M0 H 0 0 0 0 mu ms u s + massXiM M0 H 0 0 0 0 md ms d s)
          - 18 * massLambda M0 H 0 0 0 0 mu md ms u d s
          - 2 * (massSigmaP M0 H 0 0 0 0 mu ms u s
              + massSigma0 M0 H 0 0 0 0 mu md ms u d s
              + massSigmaM M0 H 0 0 0 0 md ms d s) := by
  rw [gmo_isospin_averaged_sos_identity M0 H mu md ms u d s]
  have hq : 0 < 3 * (u + d - 2 * s) ^ 2 + (u - d) ^ 2 := by
    rcases hneq with h1 | h2
    · have hne : u - d ≠ 0 := sub_ne_zero.mpr h1
      have hsq1 : 0 < (u - d) ^ 2 := by
        rcases lt_or_gt_of_ne hne with hlt | hgt <;> nlinarith
      have hsq2 : 0 ≤ (u + d - 2 * s) ^ 2 := sq_nonneg _
      linarith
    · have hne : u + d - 2 * s ≠ 0 := sub_ne_zero.mpr h2
      have hsq2 : 0 < (u + d - 2 * s) ^ 2 := by
        rcases lt_or_gt_of_ne hne with hlt | hgt <;> nlinarith
      have hsq1 : 0 ≤ (u - d) ^ 2 := sq_nonneg _
      linarith
  exact mul_pos hH hq

/-- **Strict Octet & Decuplet Hyperfine Mass-Ordering Hierarchy from Borromean Color-Magnetism:**
For every `H > 0`, `0 < s < u`, and `m_u < m_s`:
1. `M_N < M_Λ < M_Σ` strictly (`M_Λ - M_N = m_s - m_u > 0`, `M_Σ - M_Λ = 4 H u (u - s) > 0`);
2. `M_N < M_Δ`, `M_Σ < M_{Σ^*}`, `M_Ξ < M_{Ξ^*}` strictly (`Δ - N = 6 H u² > 0`,
   `Σ^* - Σ = Ξ^* - Ξ = 6 H u s > 0`);
3. `M_{Σ^*} - M_Σ < M_Δ - M_N` strictly (hyperfine suppression by strangeness `s / u < 1`). -/
theorem octet_decuplet_strict_mass_hierarchy_from_borromean_hyperfine (M0 H mu ms u s : R)
    (hH : 0 < H) (hs0 : 0 < s) (hsu : s < u) (hms : mu < ms) :
    let mN := massP M0 H 0 0 0 0 mu mu u u
    let mL := massLambda M0 H 0 0 0 0 mu mu ms u u s
    let mS := massSigmaP M0 H 0 0 0 0 mu ms u s
    let mX := massXi0 M0 H 0 0 0 0 mu ms u s
    let mD := massDeltaPP M0 H 0 0 0 0 mu u
    let mSs := massSigmaStarP M0 H 0 0 0 0 mu ms u s
    let mXs := massXiStar0 M0 H 0 0 0 0 mu ms u s
    mN < mL ∧ mL < mS ∧ mN < mD ∧ mS < mSs ∧ mX < mXs ∧ (mSs - mS < mD - mN) := by
  dsimp only
  have hsz := sakharov_zeldovich_dgg_universal_sum_rule M0 H mu ms u s
  have hLN : massLambda M0 H 0 0 0 0 mu mu ms u u s - massP M0 H 0 0 0 0 mu mu u u = ms - mu := by
    unfold massLambda massP baryonMass3Q; ring
  have hu0 : 0 < u := lt_trans hs0 hsu
  have h1 : massP M0 H 0 0 0 0 mu mu u u < massLambda M0 H 0 0 0 0 mu mu ms u u s := by linarith
  have h2 : massLambda M0 H 0 0 0 0 mu mu ms u u s < massSigmaP M0 H 0 0 0 0 mu ms u s := by
    have : 0 < 4 * H * u * (u - s) := mul_pos (mul_pos (mul_pos (by norm_num) hH) hu0) (by linarith)
    linarith [hsz.2.2.2.1]
  have h3 : massP M0 H 0 0 0 0 mu mu u u < massDeltaPP M0 H 0 0 0 0 mu u := by
    have : 0 < 6 * H * u ^ 2 := mul_pos (mul_pos (by norm_num) hH) (pow_pos hu0 2)
    linarith [hsz.1]
  have h4 : massSigmaP M0 H 0 0 0 0 mu ms u s < massSigmaStarP M0 H 0 0 0 0 mu ms u s := by
    have : 0 < 6 * H * u * s := mul_pos (mul_pos (mul_pos (by norm_num) hH) hu0) hs0
    linarith [hsz.2.1]
  have h5 : massXi0 M0 H 0 0 0 0 mu ms u s < massXiStar0 M0 H 0 0 0 0 mu ms u s := by
    have : 0 < 6 * H * u * s := mul_pos (mul_pos (mul_pos (by norm_num) hH) hu0) hs0
    linarith [hsz.2.2.1]
  have h6 : massSigmaStarP M0 H 0 0 0 0 mu ms u s - massSigmaP M0 H 0 0 0 0 mu ms u s <
      massDeltaPP M0 H 0 0 0 0 mu u - massP M0 H 0 0 0 0 mu mu u u := by
    have hpos : 0 < 6 * H * u * (u - s) := mul_pos (mul_pos (mul_pos (by norm_num) hH) hu0) (by linarith)
    have hdiff : 6 * H * u ^ 2 - 6 * H * u * s = 6 * H * u * (u - s) := by ring
    linarith [hsz.1, hsz.2.1]
  exact ⟨h1, h2, h3, h4, h5, h6⟩

end OrderedRingTheorems

/-! ### Part 4: Open-Boundary Finite-Size & Chiral-Loop Premise (`§3b-cond`, zero global instances) -/

/-- **Explicit Open-Boundary Premise (`§3b-cond`, zero global instances, `fake_retirements = 0`):**
Isolates the two irreducible non-perturbative dynamical ingredients beyond static MIT-cavity
Cloudy-Bag + Borromean color-magnetic hyperfine algebra:
1. Finite-size `ρ/ω` vector-meson core dressing `dr2_vmd > 0` and CM-recoil shift `dr2_recoil ≥ 0`
   bridging the bare Kepler-locked `R_Bor` Cloudy-Bag proton charge radius to the physical `r_p`;
2. Non-perturbative chiral meson-cloud / strange-quark-condensate shift reversing the positive
   static hyperfine GMO defect `Δ_GMO = 2 H (u - s)² > 0`.

No global instance of this structure is registered anywhere in QOU (`fake_retirements = 0`). -/
structure ProtonRadiusAndBaryonPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  x0 : R
  R2_Bor : R
  r2_core : R
  P_N : R
  P_D : R
  r2_piN : R
  r2_piD : R
  r2_n : R
  r2_p_bare : R
  dr2_vmd : R
  dr2_recoil : R
  r2_p_phys : R
  M0 : R
  H : R
  mu : R
  md : R
  ms : R
  u : R
  d : R
  s : R
  hx0 : 3 < 2 * x0
  hR2 : 0 < R2_Bor
  h_core : mitCoreRmsDen x0 * r2_core = mitCoreRmsNum x0 * R2_Bor
  hPN : 0 < P_N
  hPD_nonneg : 0 ≤ P_D
  h_su6 : 25 * P_D ≤ 32 * P_N
  h_ext : r2_core < r2_piN
  h_range : r2_piD ≤ r2_piN
  h_rn : 3 * (1 + P_N + P_D) * r2_n = cbmNeutronR2Num P_N P_D r2_core r2_piN r2_piD
  h_rp_bare : r2_p_bare + r2_n = r2_core
  h_vmd_gt_recoil : dr2_recoil < dr2_vmd
  h_rp_phys : r2_p_phys = r2_p_bare + dr2_vmd - dr2_recoil
  hH : 0 < H
  hs0 : 0 < s
  hsu : s < u
  hms : mu < ms

/-- **Wave-4 Conditional Master Closure Theorem (`§3b-cond`):**
Given an explicit `ProtonRadiusAndBaryonPremise`, simultaneously certifies:
1. Strict MIT core confinement `0 < r2_core < R2_Bor`;
2. Constructive strict neutron charge-radius negativity `⟨r_n²⟩ < 0` and proton enhancement
   `r2_core < r2_p_bare < r2_p_phys`;
3. Exact unconditional Coleman–Glashow cancellation `(M_n - M_p) - (M_{Σ^-} - M_{Σ^+}) + (M_{Ξ^-} - M_{Ξ^0}) = 0`;
4. Strict positive-curvature hyperfine obstruction `0 < Δ_GMO = 2 Δ_Dec1 = 2 Δ_Dec2`;
5. Strict baryon octet/decuplet hyperfine mass hierarchy `M_N < M_Λ < M_Σ < M_{Σ^*}` and `M_N < M_Δ`. -/
theorem wave4_proton_radius_and_baryon_conditional_closure {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (P : ProtonRadiusAndBaryonPremise R) (c1 c2 c3 c4 : R) :
    (0 < P.r2_core ∧ P.r2_core < P.R2_Bor) ∧
      (P.r2_n < 0 ∧ P.r2_core < P.r2_p_bare ∧ P.r2_p_bare < P.r2_p_phys) ∧
      ((massN P.M0 P.H c1 c2 c3 c4 P.mu P.md P.u P.d - massP P.M0 P.H c1 c2 c3 c4 P.mu P.md P.u P.d)
        - (massSigmaM P.M0 P.H c1 c2 c3 c4 P.md P.ms P.d P.s - massSigmaP P.M0 P.H c1 c2 c3 c4 P.mu P.ms P.u P.s)
        + (massXiM P.M0 P.H c1 c2 c3 c4 P.md P.ms P.d P.s - massXi0 P.M0 P.H c1 c2 c3 c4 P.mu P.ms P.u P.s) = 0) ∧
      (0 < 2 * (massP P.M0 P.H 0 0 0 0 P.mu P.mu P.u P.u + massXi0 P.M0 P.H 0 0 0 0 P.mu P.ms P.u P.s)
            - (3 * massLambda P.M0 P.H 0 0 0 0 P.mu P.mu P.ms P.u P.u P.s
                + massSigmaP P.M0 P.H 0 0 0 0 P.mu P.ms P.u P.s)) ∧
      (massP P.M0 P.H 0 0 0 0 P.mu P.mu P.u P.u < massLambda P.M0 P.H 0 0 0 0 P.mu P.mu P.ms P.u P.u P.s ∧
        massLambda P.M0 P.H 0 0 0 0 P.mu P.mu P.ms P.u P.u P.s < massSigmaP P.M0 P.H 0 0 0 0 P.mu P.ms P.u P.s ∧
        massSigmaP P.M0 P.H 0 0 0 0 P.mu P.ms P.u P.s < massSigmaStarP P.M0 P.H 0 0 0 0 P.mu P.ms P.u P.s ∧
        massP P.M0 P.H 0 0 0 0 P.mu P.mu P.u P.u < massDeltaPP P.M0 P.H 0 0 0 0 P.mu P.u) := by
  have hcore := mit_1s_massless_core_rms_strict_bounds P.x0 P.r2_core P.R2_Bor P.hx0 P.hR2 P.h_core
  have hrn := neutron_charge_radius_strictly_negative_ND_su6 P.P_N P.P_D P.r2_core P.r2_piN
    P.r2_piD P.r2_n P.r2_p_bare P.hPN P.hPD_nonneg P.h_su6 P.h_ext P.h_range P.h_rn P.h_rp_bare
  have hphys : P.r2_p_bare < P.r2_p_phys := by linarith [P.h_vmd_gt_recoil, P.h_rp_phys]
  have hcg := coleman_glashow_octet_isospin_sum_rule_exact P.M0 P.H c1 c2 c3 c4 P.mu P.md P.ms P.u P.d P.s
  have hgmo := gmo_and_decuplet_strict_positive_curvature_obstruction P.M0 P.H P.mu P.ms P.u P.s P.hH P.hsu
  have hhier := octet_decuplet_strict_mass_hierarchy_from_borromean_hyperfine
    P.M0 P.H P.mu P.ms P.u P.s P.hH P.hs0 P.hsu P.hms
  exact ⟨hcore, ⟨hrn.2.1, hrn.2.2, hphys⟩, hcg, hgmo.1,
    ⟨hhier.1, hhier.2.1, hhier.2.2.2.1, hhier.2.2.1⟩⟩

end QOU.Nuclear.ProtonRadiusAndBaryonOctetDecupletBridge
