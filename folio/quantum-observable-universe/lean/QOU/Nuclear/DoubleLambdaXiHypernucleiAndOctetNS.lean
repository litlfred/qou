/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-10: Double-Lambda Hypernuclei (Nagara Event), Xi- Hypernuclei & Full Strange-Octet Neutron-Star Threshold Hierarchy

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`double_lambda_xi_hypernuclei_and_octet_ns_probe.py`:

1. **§1 — Exact SU(6) Light-Quark Vector Progression `R_{ωN} : R_{ωΛ} : R_{ωΞ} = 3 : 2 : 1`:**
   - Unified cleared-denominator baryon-octet single-particle potential
     `3 U_B = 3 R_{σB} U_S^N + n_q(B) U_V^N` (`n_q = 3, 2, 1` for `N, Λ/Σ, Ξ`).
   - Proves exact equal-step arithmetic progression `3 U_N^vec - 3 U_Λ^vec = 3 U_Λ^vec - 3 U_Ξ^vec = U_V^N`,
     exact midpoint identity `2 U_Λ^vec = U_N^vec + U_Ξ^vec`, exact light-quark halving identity
     `2 R_{σΞ} = R_{σΛ} -> 2 U_Ξ = U_Λ`, strict ordering `U_Λ < U_Ξ < 0` for bound `Λ`,
     and exact repulsive Sigma-nucleus criterion `3 U_Σ > 0 <-> 3 R_{σΣ} S_N < 2 V_N`.

2. **§2 — Double-Lambda Bond Energy `ΔB_{ΛΛ}`, Hidden-Strangeness Balance & H-Dibaryon Non-Overbinding:**
   - Exact bond decomposition `B_{ΛΛ} = 2 B_Λ + ΔB_{ΛΛ}` and strict positivity iff `2 B_Λ < B_{ΛΛ}`.
   - Exact meson-exchange decomposition `(c_σ + c_{σ*}) - (c_ω + c_φ) = (c_σ - c_ω) + (c_{σ*} - c_φ)`:
     hidden-strangeness `φ` repulsion strictly lowers `ΔB_{ΛΛ}` while `σ*` attraction strictly raises it.
   - Exact Nagara stability / H-dibaryon non-overbinding criterion: sequential weak decay of
     `^{6}_{ΛΛ}He` energetically forbids `^{6}_{ΛΛ}He -> α + H` iff `B_H = 2 M_Λ - M_H ≤ B_{ΛΛ}`,
     bounding `B_H < 2 B_Λ + Δ_max` whenever `ΔB_{ΛΛ} < Δ_max`.

3. **§3 — Exact `Ξ⁻`-Hypernucleus Coulomb + Nuclear Binding Enhancement & Isovector Splitting:**
   - Proves strict potential deepening by attractive Coulomb (`V_nuc + V_C < V_nuc < 0`),
     strict binding enhancement (`B_nuc < B_nuc + ΔB_C`), and exact cleared isovector splitting
     between `Ξ⁻` (`I_3 = -1/2`) and `Ξ⁰` (`I_3 = +1/2`).

4. **§4 — Exact Strange-Octet Beta-Equilibrium & 7-Species `npeμΛΣ⁻Ξ⁻` Euler Identity:**
   - Proves `μ_{Ξ⁻} - μ_Λ = μ_e`, `μ_{Ξ⁻} = μ_{Σ⁻}`, strict electron chemical-potential boost
     `μ_Λ < μ_{Ξ⁻}` whenever `μ_e > 0`, and the exact 7-species `npeμΛΣ⁻Ξ⁻` Gibbs-Duhem
     Euler identity `∑ ρ_i μ_i = ρ_B μ_n` under weak equilibrium and electric charge neutrality.

5. **§5 — Exact Neutron-Star Octet Threshold Hierarchy, `Σ⁻` Suppression & Deleptonization:**
   - Proves the exact `Σ⁻` suppression criterion (`U_{Σ⁻} > U_{Ξ⁻} + (M_Ξ - M_Σ) -> n_{Ξ⁻}^onset < n_{Σ⁻}^onset`),
     double isovector repulsion of `Σ⁻` (`I_3 = -1`) relative to `Ξ⁻` (`I_3 = -1/2`) in neutron-rich matter,
     exact `Λ`-first precedence criterion, and exact charge-neutrality deleptonization theorem
     (`ρ_{Ξ⁻} > 0 -> ρ_e + ρ_μ < ρ_p`).

-- Ref: [schaffner1994] J. Schaffner, C. B. Dover, A. Gal, C. Greiner, D. J. Millener, H. Stöcker,
--   Ann. Phys. (N.Y.) 235 (1994) 35–76
-- Ref: [khaustov2000] P. Khaustov et al. (BNL E885), Phys. Rev. C 61 (2000) 054603
-- Ref: [takahashi2001] H. Takahashi et al. (KEK E373 Nagara), Phys. Rev. Lett. 87 (2001) 212502
-- Ref: [noumi2002] H. Noumi et al., Phys. Rev. Lett. 89 (2002) 072301
-- Ref: [weissenborn2012] S. Weissenborn, D. Chatterjee, J. Schaffner-Bielich,
--   Nucl. Phys. A 881 (2012) 62–77
-- Ref: [ahn2013] J. K. Ahn et al. (KEK E373), Phys. Rev. C 88 (2013) 014003
-- Ref: [nakazawa2015] K. Nakazawa et al. (Kiso), Prog. Theor. Exp. Phys. 2015 (2015) 033D02
-- Ref: [gal2016] A. Gal, E. V. Hungerford, D. J. Millener, Rev. Mod. Phys. 88 (2016) 035004
-- Ref: [hayakawa2021] S. H. Hayakawa et al. (J-PARC E07 Ibuki), Phys. Rev. Lett. 126 (2021) 062501
-- Ref: [yoshimoto2021] M. Yoshimoto et al. (J-PARC E07 Irrawaddy), PTEP 2021 (2021) 073D02
-- Ref: [friedman2021] E. Friedman, A. Gal, Phys. Lett. B 820 (2021) 136555
-/

set_option autoImplicit false

namespace QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS

/-! ## §1. Exact SU(6) Light-Quark Vector Progression `3 : 2 : 1` -/

section OctetQuarkCountingAlgebra

variable {R : Type*} [CommRing R]

/-- Unified cleared baryon-octet potential `3 U_B = 3 R_{σB} U_S^N + n_q U_V^N`,
where `n_q ∈ {3, 2, 1}` counts non-strange valence quarks (`N: 3`, `Λ/Σ: 2`, `Ξ: 1`). -/
def threeUOctet (nLight rS uSN uVN : R) : R :=
  3 * rS * uSN + nLight * uVN

/-- Cleared vector-only potential `3 U_B^vec = n_q U_V^N` encoding `R_{ωN}:R_{ωΛ}:R_{ωΞ} = 3:2:1`. -/
def threeUVec (nLight uVN : R) : R :=
  nLight * uVN

/-- Exact equal-step `3 : 2 : 1` vector progression: each strange quark substitution removes
exactly `(1/3) U_V^N` of vector repulsion (`3 U_N^vec - 3 U_Λ^vec = 3 U_Λ^vec - 3 U_Ξ^vec = U_V^N`). -/
theorem su6_vector_progression_equal_step (uVN : R) :
    threeUVec 3 uVN - threeUVec 2 uVN = uVN ∧
      threeUVec 2 uVN - threeUVec 1 uVN = uVN := by
  unfold threeUVec
  constructor <;> ring

/-- Exact SU(6) vector midpoint identity: `2 R_{ωΛ} = R_{ωN} + R_{ωΞ}`. -/
theorem su6_vector_midpoint_identity (uVN : R) :
    2 * threeUVec 2 uVN = threeUVec 3 uVN + threeUVec 1 uVN := by
  unfold threeUVec
  ring

/-- **Exact Light-Quark Halving Identity (`U_Ξ = (1/2) U_Λ`):**
Because `Ξ` carries one light quark versus two in `Λ`, exact scalar-ratio halving
`2 R_{σΞ} = R_{σΛ}` together with `R_{ωΞ} = 1/3 = (1/2) R_{ωΛ}` yields
`2 * (3 U_Ξ) = 3 U_Λ` identically. -/
theorem threeU_xi_exact_half_lambda (rSXi rSLam uSN uVN : R)
    (hHalf : 2 * rSXi = rSLam) :
    2 * threeUOctet 1 rSXi uSN uVN = threeUOctet 2 rSLam uSN uVN := by
  unfold threeUOctet
  linear_combination 3 * uSN * hHalf

end OctetQuarkCountingAlgebra

section OctetQuarkCountingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- When `Λ` is bound (`U_Λ < 0`) and `2 U_Ξ = U_Λ`, `Ξ` is strictly bound yet strictly
shallower than `Λ` (`U_Λ < U_Ξ < 0`). -/
theorem xi_bound_and_strictly_shallower_than_lambda (uLam uXi : R)
    (hBound : uLam < 0) (hHalf : 2 * uXi = uLam) :
    uLam < uXi ∧ uXi < 0 := by
  constructor <;> linarith

/-- Exact necessary and sufficient criterion for a repulsive Sigma-nucleus optical potential
(`3 U_Σ > 0 <-> 3 R_{σΣ} S_N < 2 V_N`, where `U_S^N = -S_N`, `U_V^N = V_N`). -/
theorem sigma_potential_repulsive_iff (rSSig sN vN : R) :
    0 < threeUOctet 2 rSSig (-sN) vN ↔ 3 * rSSig * sN < 2 * vN := by
  unfold threeUOctet
  constructor <;> intro h <;> linarith

end OctetQuarkCountingOrder

/-! ## §2. Double-Lambda Bond Energy `ΔB_{ΛΛ}` & H-Dibaryon Non-Overbinding -/

section DoubleLambdaAlgebra

variable {R : Type*} [CommRing R]

/-- Double-Lambda bond energy `ΔB_{ΛΛ} = B_{ΛΛ}(^{A}_{ΛΛ}Z) - 2 B_Λ(^{A-1}_Λ Z)`. -/
def deltaBLL (bLL bL : R) : R :=
  bLL - 2 * bL

/-- Net meson-exchange attraction `(c_σ + c_{σ*}) - (c_ω + c_φ)` governing `ΔB_{ΛΛ}`. -/
def netMesonBond (cSig cSigStar cOmg cPhi : R) : R :=
  (cSig + cSigStar) - (cOmg + cPhi)

/-- Exact additive decomposition `B_{ΛΛ} = 2 B_Λ + ΔB_{ΛΛ}`. -/
theorem bLL_additivity_decomposition (bLL bL : R) :
    bLL = 2 * bL + deltaBLL bLL bL := by
  unfold deltaBLL
  ring

/-- Exact splitting of `ΔB_{ΛΛ}` into standard `(σ, ω)` plus hidden-strangeness `(σ*, φ)` sectors. -/
theorem netMesonBond_sector_split (cSig cSigStar cOmg cPhi : R) :
    netMesonBond cSig cSigStar cOmg cPhi = (cSig - cOmg) + (cSigStar - cPhi) := by
  unfold netMesonBond
  ring

end DoubleLambdaAlgebra

section DoubleLambdaOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The `ΛΛ` bond energy is strictly attractive (`ΔB_{ΛΛ} > 0`) iff `2 B_Λ < B_{ΛΛ}`. -/
theorem deltaBLL_pos_iff_attractive (bLL bL : R) :
    0 < deltaBLL bLL bL ↔ 2 * bL < bLL := by
  unfold deltaBLL
  constructor <;> intro h <;> linarith

/-- Turning on hidden-strangeness `φ`-meson repulsion (`c_φ > 0`) strictly reduces `ΔB_{ΛΛ}`. -/
theorem phi_repulsion_strictly_lowers_bond (cSig cSigStar cOmg cPhi : R)
    (hPhi : 0 < cPhi) :
    netMesonBond cSig cSigStar cOmg cPhi < netMesonBond cSig cSigStar cOmg 0 := by
  unfold netMesonBond
  linarith

/-- Turning on hidden-strangeness `σ*` scalar attraction (`c_{σ*} > 0`) strictly raises `ΔB_{ΛΛ}`,
counteracting `φ` over-repulsion to recover weak Nagara attraction. -/
theorem sigmaStar_attraction_strictly_raises_bond (cSig cSigStar cOmg cPhi : R)
    (hSst : 0 < cSigStar) :
    netMesonBond cSig 0 cOmg cPhi < netMesonBond cSig cSigStar cOmg cPhi := by
  unfold netMesonBond
  linarith

/-- **Exact Nagara H-Dibaryon Stability Criterion:**
Sequential weak decay of `^{6}_{ΛΛ}He` (ruling out strong decay `^{6}_{ΛΛ}He -> α + H`)
holds iff the H-dibaryon mass satisfies `2 M_Λ - B_{ΛΛ} ≤ M_H`, equivalently
`B_H = 2 M_Λ - M_H ≤ B_{ΛΛ}`. -/
theorem h_dibaryon_stability_iff (mLam mH bLL : R) :
    2 * mLam - bLL ≤ mH ↔ 2 * mLam - mH ≤ bLL := by
  constructor <;> intro h <;> linarith

/-- **Weak-Attraction Bound Against a Deeply Bound H-Dibaryon:**
If `ΔB_{ΛΛ} < Δ_max` and `B_H ≤ 2 B_Λ + ΔB_{ΛΛ}`, then strictly `B_H < 2 B_Λ + Δ_max`. -/
theorem weak_nagara_bond_bounds_h_dibaryon (bH bL dBLL dMax : R)
    (hStab : bH ≤ 2 * bL + dBLL) (hWeak : dBLL < dMax) :
    bH < 2 * bL + dMax := by
  linarith

end DoubleLambdaOrder

/-! ## §3. Exact `Ξ⁻`-Hypernucleus Coulomb + Nuclear Binding Enhancement -/

section XiCoulombAndIsovector

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Attractive Coulomb potential (`V_C < 0`) strictly deepens the `Ξ⁻` potential well
below the pure nuclear well (`V_nuc + V_C < V_nuc < 0`). -/
theorem xi_coulomb_strictly_deepens_well (vNuc vCoul : R)
    (hNuc : vNuc < 0) (hCoul : vCoul < 0) :
    vNuc + vCoul < vNuc ∧ vNuc + vCoul < 0 := by
  constructor <;> linarith

/-- Positive Coulomb binding shift (`ΔB_C > 0`) strictly increases `Ξ⁻` binding energy. -/
theorem xi_coulomb_strictly_enhances_binding (bNuc dBCoul : R)
    (hC : 0 < dBCoul) :
    bNuc < bNuc + dBCoul := by
  linarith

/-- Exact cleared isovector splitting between `Ξ⁻` (`I_3 = -1/2`, shift `-b/2`) and
`Ξ⁰` (`I_3 = +1/2`, shift `+b/2`): in neutron-rich matter (`b < 0`), `Ξ⁻` is strictly
more repulsive than `Ξ⁰` (`2 (U_{Ξ⁻} - U_{Ξ⁰}) = -2 b > 0`). -/
theorem xi_isovector_splitting_neutron_rich (u0 b : R) (hb : b < 0) :
    (2 * u0 + b) < (2 * u0 - b) := by
  linarith

end XiCoulombAndIsovector

/-! ## §4. Strange-Octet Beta-Equilibrium & 7-Species `npeμΛΣ⁻Ξ⁻` Euler Identity -/

section OctetBetaEquilibrium

variable {R : Type*} [CommRing R]

/-- Exact chemical-potential gap `μ_{Ξ⁻} - μ_Λ = μ_e` under weak beta equilibrium. -/
theorem octet_mu_xi_sub_lambda_eq_mu_e (muN muE muLam muXi : R)
    (hL : muLam = muN) (hXi : muXi = muN + muE) :
    muXi - muLam = muE := by
  linear_combination hXi - hL

/-- Negatively charged hyperons `Ξ⁻` and `Σ⁻` share the exact same chemical potential
`μ_{Ξ⁻} = μ_{Σ⁻} = μ_n + μ_e` in weak beta equilibrium. -/
theorem octet_mu_xi_eq_mu_sigma (muN muE muXi muSig : R)
    (hXi : muXi = muN + muE) (hSig : muSig = muN + muE) :
    muXi = muSig := by
  linear_combination hXi - hSig

/-- **Flagship Exact 7-Species `npeμΛΣ⁻Ξ⁻` Beta-Equilibrium Euler Identity:**
Under weak chemical equilibrium (`μ_p + μ_e = μ_n`, `μ_μ = μ_e`, `μ_Λ = μ_n`,
`μ_{Σ⁻} = μ_n + μ_e`, `μ_{Ξ⁻} = μ_n + μ_e`), local electric charge neutrality
(`ρ_p = ρ_e + ρ_μ + ρ_{Σ⁻} + ρ_{Ξ⁻}`), and baryon number conservation
(`ρ_B = ρ_n + ρ_p + ρ_Λ + ρ_{Σ⁻} + ρ_{Ξ⁻}`), the full 7-species Gibbs-Duhem sum
collapses identically to `ρ_B μ_n`. -/
theorem octet_7species_full_euler_identity
    (rhoN rhoP rhoE rhoMu rhoL rhoSig rhoXi rhoB
      muN muP muE muMu muL muSig muXi : R)
    (hBetaP : muP + muE = muN)
    (hBetaMu : muMu = muE)
    (hBetaL : muL = muN)
    (hBetaSig : muSig = muN + muE)
    (hBetaXi : muXi = muN + muE)
    (hCharge : rhoP = rhoE + rhoMu + rhoSig + rhoXi)
    (hBaryon : rhoB = rhoN + rhoP + rhoL + rhoSig + rhoXi) :
    rhoN * muN + rhoP * muP + rhoE * muE + rhoMu * muMu +
      rhoL * muL + rhoSig * muSig + rhoXi * muXi = rhoB * muN := by
  linear_combination
    rhoP * hBetaP + rhoMu * hBetaMu + rhoL * hBetaL +
      rhoSig * hBetaSig + rhoXi * hBetaXi - muE * hCharge - muN * hBaryon

end OctetBetaEquilibrium

/-! ## §5. Neutron-Star Octet Threshold Hierarchy, `Σ⁻` Suppression & Deleptonization -/

section OctetThresholdHierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Positive electron chemical potential (`μ_e > 0`) strictly boosts negatively charged
hyperon chemical potentials above neutral `Λ` (`μ_Λ < μ_{Ξ⁻}`). -/
theorem electron_chemical_potential_boosts_xi (muN muE muLam muXi : R)
    (hL : muLam = muN) (hXi : muXi = muN + muE) (hE : 0 < muE) :
    muLam < muXi := by
  linarith

/-- **Exact `Σ⁻` Suppression Criterion (`n_{Ξ⁻}^onset < n_{Σ⁻}^onset`):**
For any strictly increasing negatively-charged chemical potential `μ_-(n) = μ_n(n) + μ_e(n)`,
whenever the repulsive `Σ⁻` optical potential satisfies `U_{Σ⁻} > U_{Ξ⁻} + (M_Ξ - M_Σ)`
(equivalently `M_Ξ + U_{Ξ⁻} < M_Σ + U_{Σ⁻}`), `Ξ⁻` strictly precedes `Σ⁻` (`n_{Ξ⁻} < n_{Σ⁻}`). -/
theorem sigma_minus_suppression_threshold_order
    (muMinus : R → R) (hStrictMono : ∀ a b : R, a < b → muMinus a < muMinus b)
    (mXi mSig uXi uSig nXi nSig : R)
    (hOnXi : muMinus nXi = mXi + uXi)
    (hOnSig : muMinus nSig = mSig + uSig)
    (hRep : uXi + (mXi - mSig) < uSig) :
    nXi < nSig := by
  have hmu : muMinus nXi < muMinus nSig := by linarith
  by_contra hnot
  have hle : nSig ≤ nXi := not_lt.mp hnot
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact not_lt.mpr (le_of_lt hmu) (hStrictMono nSig nXi hlt)
  · rw [heq] at hmu
    exact lt_irrefl _ hmu

/-- Double isovector repulsion of `Σ⁻` (`I_3 = -1`, shift `-b`) relative to `Ξ⁻`
(`I_3 = -1/2`, shift `-b/2`) in neutron-rich matter (`b < 0`, cleared by factor 2). -/
theorem sigma_minus_double_isovector_repulsion (b : R) (hb : b < 0) :
    (-b) < -(2 * b) := by
  linarith

/-- **Exact `Λ`-First Precedence Criterion:**
If `Λ` reaches threshold at density `n_Λ` (`μ_n(n_Λ) = M_Λ + U_Λ`) while
`μ_e(n_Λ) < (M_Ξ - M_Λ) + (U_{Ξ⁻} - U_Λ)`, then `Ξ⁻` is strictly below threshold at `n_Λ`
(`μ_n(n_Λ) + μ_e(n_Λ) < M_Ξ + U_{Ξ⁻}`), so `Λ` strictly appears before `Ξ⁻`. -/
theorem lambda_precedes_xi_at_onset (muN muE mLam mXi uLam uXi : R)
    (hOnL : muN = mLam + uLam)
    (hGap : muE < (mXi - mLam) + (uXi - uLam)) :
    muN + muE < mXi + uXi := by
  linarith

/-- **Exact Charge-Neutrality Deleptonization Theorem:**
In `npeμΛΞ⁻` matter (`ρ_p = ρ_e + ρ_μ + ρ_{Ξ⁻}`), once negatively charged `Ξ⁻` hyperons
appear (`ρ_{Ξ⁻} > 0`), the total lepton density is strictly reduced below the proton density
(`ρ_e + ρ_μ < ρ_p`). -/
theorem xi_minus_deleptonization_strict (rhoP rhoE rhoMu rhoXi : R)
    (hCharge : rhoP = rhoE + rhoMu + rhoXi) (hXi : 0 < rhoXi) :
    rhoE + rhoMu < rhoP := by
  linarith

end OctetThresholdHierarchy

end QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS
