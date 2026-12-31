import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge
import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow

/-!
# Row-2 Lack-of-`1p`-Core Coulson–Bent `2s–2p` Rehybridization & Zero-Fit BCS Kramers Pair Condensation

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `Matrix` imports, zero `Module` / `LinearMap` / `ModuleCat` imports, zero
`[Field]` binders, zero `field_simp`, zero Archimedean imports, zero `sorry`,
zero `classical`) formalization for Wave-5 Mechanism 7 (`qou-w5c7`):

1. **Coulson Directionality & Orbital-Conservation Algebra Cleared of Denominators:**
   - Orbital `s`-character conservation `N_bond * s_bond + N_LP * s_LP = 1` on
     four-domain `sp³` hydrides (`N_bond + N_LP = 4`) and three-domain planar
     `sp²` alkenes (`s_CC + 2 * s_CH = 1`).
   - Cleared Coulson inter-bond cosine law `(1 - s_bond) * cos_num + s_bond * cos_den = 0`
     (`cos θ = -s_bond / (1 - s_bond)`), recovering `cos θ = -1/3` at `4 s_bond = 1`
     (`CH₄`), `cos θ = -1/2` at `3 s_bond = 1` (`sp²`), `cos θ = -1` at `2 s_bond = 1`
     (`CO₂`), and proving strict monotonic bond-angle closing as `s_bond` decreases.
   - Exact **`3 : 4` (`1 : 4/3`) lone-pair asymmetry ratio** on the `K_4` valence-domain
     tetrahedron (`E(K_4) = 6` edges): `AX_3 E_1` (`NH₃`, `N_bond = 3, N_LP = 1`)
     carries `3` heterotypic lone-pair–bond edges (`3/6 = 1/2`), whereas `AX_2 E_2`
     (`H₂O`, `N_bond = 2, N_LP = 2`) carries `4` heterotypic edges (`4/6 = 2/3`),
     satisfying `4 * E_het(NH₃) = 3 * E_het(H₂O)` while symmetric `AX_4 E_0` (`CH₄`)
     and `AX_2 E_0` (`CO₂`) have `E_het = 0`, and planar `K_3` `C₂H₄` (`1` double +
     `2` single domains) carries `2` heterotypic edges out of `E(K_3) = 3`.
   - Kutzelnigg inner `p`-core Pauli orthogonalization gate `innerPShells n = n - 2`:
     `innerPShells 2 = 0` activates row-2 `2s–2p` Bent rehybridization, whereas
     `innerPShells (n + 3) = n + 1 ≥ 1` gates off row-2 rehybridization on row `≥ 3`
     (`H₂S`, `H₂Se`, `H₂Te`), together with the bar-odd Hecke skein cube factorization
     `(q - q_inv)^3 = (q - 1)^3 * (1 + q_inv)^3` when `q * q_inv = 1`.

2. **Cleared BCS Kramers Pair-Condensation Identity & Actinide Spin–Orbit Doublet Law:**
   - Cleared BCS Lorentzian pair-condensation law `4 * (delta_m ^ 2 + Delta ^ 2) * P_m = Delta ^ 2`
     (`P_m = u_m² v_m² = Δ² / (4((ε_m - μ_F)² + Δ²))`): proves strict positivity `0 < P_m`
     whenever `Δ ≠ 0` (eliminating sharp single-subshell `P_m = 0` closure kinks), global
     upper bound `4 * P_m ≤ 1`, strict off-Fermi inequality `4 * P_m < 1` whenever
     `delta_m ≠ 0`, exact mid-shell Fermi maximum `4 * P_m = 1` at `delta_m = 0`, and
     particle–hole reflection invariance `(-delta_m)^2 + Delta^2 = delta_m^2 + Delta^2`.
   - Exact `ω`-cancellation and universal `9 : 11` intra-shell splitting ratio on the
     actinide valence doublets `(2f_{7/2}, 1h_{9/2})` (`N_osc = 5`) and
     `(2g_{9/2}, 1i_{11/2})` (`N_osc = 6`) under `twiceNilssonCentroidEnergy`.
-/

set_option autoImplicit false

namespace QOU.Chemistry.CoulsonBentRow2Hybridization

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow

/-! ## Section 1: Coulson Directionality, `3 : 4` Valence-Simplex Asymmetry, & Kutzelnigg Gate -/

section CoulsonAndKutzelniggCommRing

variable {R : Type*} [CommRing R]

/-- Number of inner `(n - 1)p` core shells below principal quantum number `n`:
vanishes uniquely on row 2 (`n = 2`: `C, N, O, F`) and is strictly positive for `n ≥ 3`. -/
def innerPShells (n : ℕ) : ℕ :=
  n - 2

/-- Kutzelnigg inner-`p`-core switch (`0` iff `n ≤ 2`; `n + 1 ≥ 1` on row `n + 3 ≥ 3`). -/
def row2BentGate (n : ℕ) : R :=
  if innerPShells n = 0 then 1 else 0

/-- Exact Kutzelnigg row-2 activation vs row-`≥ 3` orthogonalization gate. -/
theorem kutzelnigg_row2_gate_dichotomy :
    innerPShells 2 = 0 ∧
    row2BentGate (R := R) 2 = 1 ∧
    ∀ m : ℕ, innerPShells (m + 3) = m + 1 ∧ row2BentGate (R := R) (m + 3) = 0 := by
  refine ⟨rfl, ?_, ?_⟩
  · simp [row2BentGate, innerPShells]
  · intro m
    have hpos : innerPShells (m + 3) = m + 1 := by
      unfold innerPShells
      omega
    refine ⟨hpos, ?_⟩
    simp [row2BentGate, hpos]

/-- Heterotypic (asymmetric) domain-pair edge count `N_light * N_heavy` on a valence
simplex `K_N` (`N = N_light + N_heavy`, doubled total edge count `N * (N - 1)`). -/
def heterotypicSimplexEdges (nLight nHeavy : R) : R :=
  nLight * nHeavy

/-- Doubled total edge count `2 * E(K_N) = N * (N - 1)` of the `N`-domain valence simplex. -/
def doubledSimplexEdges (nTot : R) : R :=
  nTot * (nTot - 1)

/-- Exact `3 : 4` (`1 : 4/3`) lone-pair shift ratio between `AX_3 E_1` (`NH₃`: `3` bonds,
`1` lone pair, `3/6 = 1/2` heterotypic `K_4` edges) and `AX_2 E_2` (`H₂O`: `2` bonds,
`2` lone pairs, `4/6 = 2/3` heterotypic `K_4` edges), with exact vanishing on symmetric
`AX_4 E_0` (`CH₄`) and `AX_2 E_0` (`CO₂`), and `2/3` heterotypic `K_3` fraction on planar
`AX_3` (`C₂H₄`: `2` single `C–H` bonds, `1` double `C=C` bond). -/
theorem coulson_bent_simplex_ratios :
    heterotypicSimplexEdges (4 : R) 0 = 0 ∧
    heterotypicSimplexEdges (0 : R) 2 = 0 ∧
    heterotypicSimplexEdges (3 : R) 1 = 3 ∧
    heterotypicSimplexEdges (2 : R) 2 = 4 ∧
    doubledSimplexEdges (4 : R) = 12 ∧
    4 * heterotypicSimplexEdges (3 : R) 1 = 3 * heterotypicSimplexEdges (2 : R) 2 ∧
    heterotypicSimplexEdges (2 : R) 1 = 2 ∧
    doubledSimplexEdges (3 : R) = 6 := by
  unfold heterotypicSimplexEdges doubledSimplexEdges
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Cleared Coulson `s`-character conservation laws across `AX_4 E_0` (`CH₄`),
`AX_3 E_1` (`NH₃`: per-lone-pair transfer `+δs` forces `3 s_bond = 3 s₀ - δs`, i.e.
`12 s_bond = 3 - 4 δs`), `AX_2 E_2` (`H₂O`: per-lone-pair transfer `+δs` forces
`2 s_bond = 2 s₀ - 2 δs`, i.e. `4 s_bond = 1 - 4 δs`), and planar `sp²` `C₂H₄`
(`s_CC + 2 s_CH = 1`: double-bond transfer `+2 δs` forces `6 s_CH = 2 - 6 δs`). -/
theorem coulson_orbital_conservation_cleared (sBond sLP ds : R) :
    (3 * sBond + 1 * sLP = 1 → 4 * sLP = 1 + 4 * ds → 12 * sBond = 3 - 4 * ds) ∧
    (2 * sBond + 2 * sLP = 1 → 4 * sLP = 1 + 4 * ds → 4 * sBond = 1 - 4 * ds) ∧
    (∀ sCC sCH : R, sCC + 2 * sCH = 1 → 3 * sCC = 1 + 6 * ds → 6 * sCH = 2 - 6 * ds) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hcons hlp
    linear_combination 4 * hcons - hlp
  · intro hcons hlp
    linear_combination 2 * hcons - hlp
  · intro sCC sCH hcons hcc
    linear_combination 3 * hcons - hcc

/-- Cleared Coulson inter-orbital directionality relation `(1 - s_bond) * cos_num + s_bond * cos_den = 0`
(`cos θ = cos_num / cos_den = -s_bond / (1 - s_bond)`): recovers the three fixed symmetric limits
`CH₄` (`4 s_bond = 1 ⇒ 3 cos_num + cos_den = 0`, `cos θ = -1/3`), planar `sp²`
(`3 s_bond = 1 ⇒ 2 cos_num + cos_den = 0`, `cos θ = -1/2`), and `CO₂`
(`2 s_bond = 1 ⇒ cos_num + cos_den = 0`, `cos θ = -1`), and expresses the exact cleared
cosine difference between two `s`-fractions `s₁, s₂`. -/
theorem coulson_directionality_cleared_identities (s1 s2 cNum1 cDen1 cNum2 cDen2 : R) :
    (4 * s1 = 1 → (1 - s1) * cNum1 + s1 * cDen1 = 0 → 3 * cNum1 + cDen1 = 0) ∧
    (3 * s1 = 1 → (1 - s1) * cNum1 + s1 * cDen1 = 0 → 2 * cNum1 + cDen1 = 0) ∧
    (2 * s1 = 1 → (1 - s1) * cNum1 + s1 * cDen1 = 0 → cNum1 + cDen1 = 0) ∧
    ((1 - s1) * cNum1 + s1 * cDen1 = 0 →
     (1 - s2) * cNum2 + s2 * cDen2 = 0 →
     (1 - s1) * (1 - s2) * (cNum2 * cDen1 - cNum1 * cDen2) =
       (s1 - s2) * cDen1 * cDen2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hs hc
    linear_combination 4 * hc + (cNum1 - cDen1) * hs
  · intro hs hc
    linear_combination 3 * hc + (cNum1 - cDen1) * hs
  · intro hs hc
    linear_combination 2 * hc + (cNum1 - cDen1) * hs
  · intro hc1 hc2
    linear_combination (1 - s1) * cDen1 * hc2 - (1 - s2) * cDen2 * hc1

/-- Exact factorization relating the bar-odd Hecke skein cube `h_A³ = (q - q⁻¹)³` to the
step cube `(q - 1)³` over any `CommRing R` with `q * q_inv = 1`:
`(q - q_inv)^3 = (q - 1)^3 * (1 + q_inv)^3`, explaining the `(1 + q₀⁻¹)³ ≈ 6.867` amplification
between `(1/2)(q₀ - 1)³` and the bar-odd palindromic-to-chiral `2s–2p` mixing amplitude
`(1/2)(q₀ - q₀⁻¹)³`. -/
theorem skein_cube_eq_step_cube_mul_bar_factor (q q_inv : R) (hq : q * q_inv = 1) :
    (q - q_inv) ^ 3 = (q - 1) ^ 3 * (1 + q_inv) ^ 3 := by
  have h1 : q - q_inv = (q - 1) * (1 + q_inv) := by
    linear_combination -hq
  rw [h1]
  ring

end CoulsonAndKutzelniggCommRing

/-! ## Section 2: Ordered Coulson Angle-Closing & BCS Kramers Pair-Condensation Identities -/

section OrderedCoulsonAndBcsKramers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Coulson Bent's-rule bond-angle closing over any strict ordered commutative ring:
if `s₂ < s₁ < 1` (`s`-character transfers out of the bonding orbital into the lone pair),
then the cleared cosine satisfies `cNum₁ * cDen₂ < cNum₂ * cDen₁` (`cos θ₁ < cos θ₂ < 0`,
so `θ₂ < θ₁`, closing `θ` strictly toward `90°`). -/
theorem coulson_bent_s_reduction_increases_cos_theta
    {s1 s2 cNum1 cDen1 cNum2 cDen2 : R}
    (hs1 : s1 < 1) (hs2 : s2 < 1) (hlt : s2 < s1)
    (hd1 : 0 < cDen1) (hd2 : 0 < cDen2)
    (hc1 : (1 - s1) * cNum1 + s1 * cDen1 = 0)
    (hc2 : (1 - s2) * cNum2 + s2 * cDen2 = 0) :
    cNum1 * cDen2 < cNum2 * cDen1 := by
  have hident := (coulson_directionality_cleared_identities s1 s2 cNum1 cDen1 cNum2 cDen2).2.2.2 hc1 hc2
  have hp1 : 0 < 1 - s1 := sub_pos.mpr hs1
  have hp2 : 0 < 1 - s2 := sub_pos.mpr hs2
  have hds : 0 < s1 - s2 := sub_pos.mpr hlt
  have hrhs : 0 < (s1 - s2) * cDen1 * cDen2 := mul_pos (mul_pos hds hd1) hd2
  have hlhs : 0 < (1 - s1) * (1 - s2) * (cNum2 * cDen1 - cNum1 * cDen2) := by
    rw [hident]
    exact hrhs
  have hfac : 0 < (1 - s1) * (1 - s2) := mul_pos hp1 hp2
  have hdiff : 0 < cNum2 * cDen1 - cNum1 * cDen2 :=
    pos_of_mul_pos_right hlhs (le_of_lt hfac)
  linarith

/-- Cleared BCS Kramers pair-condensation theorem (`4 (δ_m² + Δ²) P_m = Δ²`):
1. Particle–hole reflection symmetry: `(-δ_m)² + Δ² = δ_m² + Δ²`.
2. Smooth kink elimination & strict positivity: whenever `Δ ≠ 0` (even at a subshell closure
   where sharp single-subshell seniority vanishes), `0 < P_m`.
3. Universal mid-shell ceiling: `4 * P_m ≤ 1` for all `δ_m`.
4. Exact Fermi-level peak: `4 * P_m = 1` at `δ_m = 0` (`ε_m = μ_F`), and `4 * P_m < 1`
   whenever `δ_m ≠ 0`. -/
theorem bcs_kramers_pair_condensation_laws
    {delta_m Delta P_m : R}
    (hDelta : Delta ≠ 0)
    (hBCS : 4 * (delta_m ^ 2 + Delta ^ 2) * P_m = Delta ^ 2) :
    (-delta_m) ^ 2 + Delta ^ 2 = delta_m ^ 2 + Delta ^ 2 ∧
    0 < P_m ∧
    4 * P_m ≤ 1 ∧
    (delta_m = 0 → 4 * P_m = 1) ∧
    (delta_m ≠ 0 → 4 * P_m < 1) := by
  have hD2 : 0 < Delta ^ 2 := sq_pos_of_ne_zero hDelta
  have hd2_nonneg : 0 ≤ delta_m ^ 2 := sq_nonneg delta_m
  have hdenom_pos : 0 < delta_m ^ 2 + Delta ^ 2 := add_pos_of_nonneg_of_pos hd2_nonneg hD2
  have h4denom_pos : 0 < 4 * (delta_m ^ 2 + Delta ^ 2) := by linarith
  have hprod_pos : 0 < 4 * (delta_m ^ 2 + Delta ^ 2) * P_m := by linarith
  have hP_pos : 0 < P_m := pos_of_mul_pos_right hprod_pos (le_of_lt h4denom_pos)
  have hrem : 4 * ((delta_m ^ 2 + Delta ^ 2) * (1 - 4 * P_m)) = 4 * delta_m ^ 2 := by
    linear_combination -4 * hBCS
  have h4rem_nonneg : 0 ≤ (4 * (delta_m ^ 2 + Delta ^ 2)) * (1 - 4 * P_m) := by
    have heq : (4 * (delta_m ^ 2 + Delta ^ 2)) * (1 - 4 * P_m) = 4 * delta_m ^ 2 := by
      linear_combination -4 * hBCS
    rw [heq]
    linarith
  have h1_nonneg : 0 ≤ 1 - 4 * P_m :=
    nonneg_of_mul_nonneg_right h4rem_nonneg h4denom_pos
  have hle1 : 4 * P_m ≤ 1 := by linarith
  refine ⟨by ring, hP_pos, hle1, ?_, ?_⟩
  · intro hd0
    subst hd0
    have hrem0 : (4 * Delta ^ 2) * (1 - 4 * P_m) = 0 := by
      linear_combination -4 * hBCS
    have h4D2_pos : 0 < 4 * Delta ^ 2 := by linarith
    rcases mul_eq_zero.mp hrem0 with hDz | h1
    · exfalso; linarith
    · linarith
  · intro hd_ne
    have hd2_pos : 0 < delta_m ^ 2 := sq_pos_of_ne_zero hd_ne
    have h4rem_pos : 0 < (4 * (delta_m ^ 2 + Delta ^ 2)) * (1 - 4 * P_m) := by
      have heq : (4 * (delta_m ^ 2 + Delta ^ 2)) * (1 - 4 * P_m) = 4 * delta_m ^ 2 := by
        linear_combination -4 * hBCS
      rw [heq]
      linarith
    have h1_pos : 0 < 1 - 4 * P_m :=
      pos_of_mul_pos_right h4rem_pos (le_of_lt h4denom_pos)
    linarith

end OrderedCoulsonAndBcsKramers

/-! ## Section 3: Exact `ω`-Cancellation & `9 : 11` Ratio on Actinide Valence Doublets -/

section ActinideDoubletSplitting

variable {R : Type*} [CommRing R]

/-- Exact harmonic-oscillator `ω`-cancellation and universal `9 : 11` ratio between the
proton `N_osc = 5` valence doublet `(2f_{7/2}, 1h_{9/2})` and the neutron `N_osc = 6`
valence doublet `(2g_{9/2}, 1i_{11/2})` under `twiceNilssonCentroidEnergy`, together with
closed-form specialization at both canonical `InZeroFPSevenMagicGapChamber` integer ratios
`(C, D) = (26 s, 10 s)` and `(C, D) = (27 s, 10 s)`. -/
theorem actinide_valence_doublet_omega_cancellation_and_ratio (ω C D s : R) :
    let dEp2 := twiceNilssonCentroidEnergy ω C D ⟨5, 5, false⟩ -
                twiceNilssonCentroidEnergy ω C D ⟨5, 3, true⟩
    let dEn2 := twiceNilssonCentroidEnergy ω C D ⟨6, 6, false⟩ -
                twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩
    dEp2 = 18 * (C - 2 * D) ∧
    dEn2 = 22 * (C - 2 * D) ∧
    11 * dEp2 = 9 * dEn2 ∧
    (twiceNilssonCentroidEnergy ω (26 * s) (10 * s) ⟨5, 5, false⟩ -
     twiceNilssonCentroidEnergy ω (26 * s) (10 * s) ⟨5, 3, true⟩ = 108 * s) ∧
    (twiceNilssonCentroidEnergy ω (26 * s) (10 * s) ⟨6, 6, false⟩ -
     twiceNilssonCentroidEnergy ω (26 * s) (10 * s) ⟨6, 4, true⟩ = 132 * s) ∧
    (twiceNilssonCentroidEnergy ω (27 * s) (10 * s) ⟨5, 5, false⟩ -
     twiceNilssonCentroidEnergy ω (27 * s) (10 * s) ⟨5, 3, true⟩ = 126 * s) ∧
    (twiceNilssonCentroidEnergy ω (27 * s) (10 * s) ⟨6, 6, false⟩ -
     twiceNilssonCentroidEnergy ω (27 * s) (10 * s) ⟨6, 4, true⟩ = 154 * s) := by
  simp [twiceNilssonCentroidEnergy]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Master Stage-`T2` package bundling Coulson–Bent row-2 hybridization, the `3 : 4`
lone-pair simplex ratio, Kutzelnigg's `1p`-core gate, and the BCS Kramers pair-condensation
and actinide spin–orbit doublet theorems. -/
theorem coulson_bent_and_bcs_kramers_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv delta_m Delta P_m ω C D : R)
    (hq : q * q_inv = 1) (hDelta : Delta ≠ 0)
    (hBCS : 4 * (delta_m ^ 2 + Delta ^ 2) * P_m = Delta ^ 2) :
    (innerPShells 2 = 0 ∧ ∀ m : ℕ, innerPShells (m + 3) = m + 1) ∧
    (4 * heterotypicSimplexEdges (3 : R) 1 = 3 * heterotypicSimplexEdges (2 : R) 2) ∧
    ((q - q_inv) ^ 3 = (q - 1) ^ 3 * (1 + q_inv) ^ 3) ∧
    (0 < P_m ∧ 4 * P_m ≤ 1 ∧ (delta_m = 0 → 4 * P_m = 1)) ∧
    (11 * (twiceNilssonCentroidEnergy ω C D ⟨5, 5, false⟩ -
           twiceNilssonCentroidEnergy ω C D ⟨5, 3, true⟩) =
      9 * (twiceNilssonCentroidEnergy ω C D ⟨6, 6, false⟩ -
           twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩)) := by
  have hk := kutzelnigg_row2_gate_dichotomy (R := R)
  have hcb := coulson_bent_simplex_ratios (R := R)
  have hbcs := bcs_kramers_pair_condensation_laws hDelta hBCS
  have hact := actinide_valence_doublet_omega_cancellation_and_ratio ω C D 0
  exact ⟨⟨hk.1, fun m => (hk.2.2 m).1⟩, hcb.2.2.2.2.2.1,
    skein_cube_eq_step_cube_mul_bar_factor q q_inv hq,
    ⟨hbcs.2.1, hbcs.2.2.1, hbcs.2.2.2.1⟩, hact.2.2.1⟩

/-- Pullback welding `CoulsonBentRow2Hybridization` directly onto
`QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge` across Rows 2–5:
connects the `3 : 4` heteroleptic `K_4` simplex ratio to `heteroleptic_simplex_ratio_exact`
and extends Row-2 Bent closing to the strict Pauling–Coulson barrier monotonicity
`s_2 < s_1 ∧ c_1 < c_2` across Rows 3–5. -/
theorem coulson_bent_koszul_bridge_pullback
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (fNH3 fH2O u1 u2 s1 s2 c1 c2 : R)
    (hNH3 : 6 * fNH3 = heterotypicSimplexEdges (3 : R) 1)
    (hH2O : 6 * fH2O = heterotypicSimplexEdges (2 : R) 2)
    (hu1 : 0 < u1) (hu12 : u1 < u2)
    (hs1_pos : 0 < s1) (hs2_pos : 0 < s2)
    (hs1_half : 2 * s1 < 1) (hs2_half : 2 * s2 < 1)
    (hStat1 : 4 * ((u1 + 1) ^ 2 + 3) * s1 * (1 - s1) = 3)
    (hStat2 : 4 * ((u2 + 1) ^ 2 + 3) * s2 * (1 - s2) = 3)
    (hC1 : (1 - s1) * c1 = -s1) (hC2 : (1 - s2) * c2 = -s2) :
    4 * fNH3 = 3 * fH2O ∧ s2 < s1 ∧ c1 < c2 := by
  have hN : 6 * fNH3 = 3 := by unfold heterotypicSimplexEdges at hNH3; linear_combination hNH3
  have hH : 6 * fH2O = 4 := by unfold heterotypicSimplexEdges at hH2O; linear_combination hH2O
  have hm :=
    QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.pauling_coulson_barrier_monotonicity
      u1 u2 s1 s2 c1 c2 hu1 hu12 hs1_pos hs2_pos hs1_half hs2_half hStat1 hStat2 hC1 hC2
  exact ⟨QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.heteroleptic_simplex_ratio_exact
    fNH3 fH2O hN hH, hm.1, hm.2⟩

end ActinideDoubletSplitting

end QOU.Chemistry.CoulsonBentRow2Hybridization
