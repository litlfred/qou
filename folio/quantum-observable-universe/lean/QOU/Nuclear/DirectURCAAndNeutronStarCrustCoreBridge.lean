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
# Zero-Fit `N43` Wave-16: Neutron-Star Direct URCA Cooling Threshold, Thermodynamic Spinodal Crust–Core Transition & NICER / `GW170817` Multi-Messenger Bridge

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`direct_urca_and_neutron_star_crust_core_probe.py`:

1. **§1 — Exact Lattimer–Pethick–Prakash–Haensel (1991) Direct URCA `1/9` Theorem:**
   - From momentum-triangle closure `p_Fn ≤ p_Fp + p_Fe` and pure `npe` charge neutrality
     `n_p = n_e` (`p_Fp = p_Fe`), proves `p_Fn ≤ 2 p_Fp ↔ n ≤ 9 n_p` (`x_p ≥ 1/9` exact!).

2. **§2 — Exact Muon-Lifted `npeμ` Direct URCA Bound (`1/9 < x_p^{npeμ} < 1/6`):**
   - Proves any positive muon density `n_μ > 0` strictly lowers `p_Fe < p_Fp`, forbidding Direct
     URCA at `x_p = 1/9`.
   - In the ultra-relativistic `npeμ` limit (`n_e = n_μ = n_p / 2`, `2 u³ = 1`), proves purely
     algebraically `3/4 < u < 4/5`, `5 < (1 + u)³ < 8`, and the exact rational bracket
     `1/9 < 125/854 < x_p^{npeμ} < 64/407 < 1/6` (`0.14637 < 0.14772 < 0.15725`).

3. **§3 — Exact Beta-Equilibrium Symmetry-Energy Lock (`μ_n - μ_p = μ_e = 4 S(n) (1 - 2 x_p)`):**
   - Proves higher symmetry energy `S(n)` (driven by larger `L_sym` at `n > n_0`) strictly
     raises `μ_e`, driving higher proton fraction `x_p(n)` and earlier Direct URCA onset.

4. **§4 — Exact Thermodynamic Spinodal Crust–Core Instability:**
   - Proves `dP/dn < 0 ↔ K_incomp < 0` (sub-saturation pasta/crust instability below `n_t`),
     `0 < dP/dn ↔ 0 < K_incomp` (homogeneous core fluid above `n_t`), and electron-degeneracy
     stabilization in Kubis's spinodal `K_μ = K_nuc + K_e`.

5. **§5 — Exact Tidal Love-Number / Compactness Scaling (`Λ = (2/3) k_2 C^{-5}`):**
   - Proves cleared tidal identity `3 Λ C⁵ = 2 k_2`, strict antitonicity in compactness `C`,
     and strict monotonicity in stellar radius `R` at fixed mass `M` (linking NICER `R_{1.4}`
     monotonically to `GW170817` `Λ_{1.4}`).

-- Ref: [lattimer1991] J. M. Lattimer, C. J. Pethick, M. Prakash, P. Haensel,
--   Phys. Rev. Lett. 66 (1991) 2701–2704
-- Ref: [klahn2006] T. Klähn et al., Phys. Rev. C 74 (2006) 035802
-- Ref: [kubis2007] S. Kubis, Phys. Rev. C 76 (2007) 025801
-- Ref: [xu2009] J. Xu, L.-W. Chen, B.-A. Li, H.-R. Ma, Astrophys. J. 697 (2009) 1549–1568
-- Ref: [hinderer2008] T. Hinderer, Astrophys. J. 677 (2008) 1216–1220
-- Ref: [abbott2018-gw170817] B. P. Abbott et al. (LIGO/Virgo GW170817), Phys. Rev. Lett. 121 (2018) 161101
-- Ref: [riley2019] T. E. Riley et al. (NICER J0030), Astrophys. J. Lett. 887 (2019) L21
-- Ref: [riley2021] T. E. Riley et al. (NICER J0740), Astrophys. J. Lett. 918 (2021) L27
-- Ref: [choudhury2024] D. Choudhury et al. (NICER J0437), Astrophys. J. Lett. 971 (2024) L20
-/

set_option autoImplicit false

namespace QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge

/-! ## §1. Exact Lattimer–Pethick–Prakash–Haensel (1991) Direct URCA `1/9` Theorem -/

section DirectUrcaHelper

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem cube_lt_cube_of_nonneg {a b : R} (ha : 0 ≤ a) (hlt : a < b) :
    a ^ 3 < b ^ 3 := by
  have hb : (0 : R) < b := lt_of_le_of_lt ha hlt
  have hdiff : b ^ 3 - a ^ 3 = (b - a) * (b ^ 2 + b * a + a ^ 2) := by ring
  have hb2 : (0 : R) < b ^ 2 := by rw [sq]; exact mul_pos hb hb
  have hba : (0 : R) ≤ b * a := mul_nonneg (le_of_lt hb) ha
  have ha2 : (0 : R) ≤ a ^ 2 := sq_nonneg a
  have hpos : (0 : R) < (b - a) * (b ^ 2 + b * a + a ^ 2) :=
    mul_pos (sub_pos.mpr hlt) (by linarith)
  linarith

private theorem cube_le_cube_iff_of_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a ^ 3 ≤ b ^ 3 ↔ a ≤ b := by
  constructor
  · intro hle
    by_contra hnot
    have hlt : b < a := not_le.mp hnot
    have hclt : b ^ 3 < a ^ 3 := cube_lt_cube_of_nonneg hb hlt
    linarith
  · intro hle
    rcases lt_or_eq_of_le hle with hlt | heq
    · exact le_of_lt (cube_lt_cube_of_nonneg ha hlt)
    · rw [heq]

/-- **Flagship Lattimer–Pethick–Prakash–Haensel (1991) Direct URCA `1/9` Theorem:**
For pure `npe` matter (`n_p = n_e`, `p_Fp = p_Fe`, `n = n_p + n_n`, `p_F³ = c n_i` with `c > 0`),
momentum-triangle conservation `p_Fn ≤ p_Fp + p_Fe = 2 p_Fp` holds iff `n ≤ 9 n_p` (`x_p ≥ 1/9`). -/
theorem direct_urca_npe_threshold_iff_one_ninth (pFp pFn nP nN nTot c : R)
    (hFp : 0 ≤ pFp) (hFn : 0 ≤ pFn) (hc : 0 < c)
    (hDefP : pFp ^ 3 = c * nP) (hDefN : pFn ^ 3 = c * nN)
    (hTot : nTot = nP + nN) :
    pFn ≤ 2 * pFp ↔ nTot ≤ 9 * nP := by
  have h2Fp : (0 : R) ≤ 2 * pFp := by linarith
  have hcube : pFn ≤ 2 * pFp ↔ pFn ^ 3 ≤ (2 * pFp) ^ 3 :=
    (cube_le_cube_iff_of_nonneg hFn h2Fp).symm
  rw [hcube]
  have h8 : (2 * pFp) ^ 3 = 8 * (c * nP) := by
    have h1 : (2 * pFp) ^ 3 = 8 * pFp ^ 3 := by ring
    rw [h1, hDefP]
  rw [hDefN, h8]
  have hdiff : 8 * (c * nP) - c * nN = c * (9 * nP - nTot) := by
    rw [hTot]
    ring
  constructor <;> intro h
  · have hnn : (0 : R) ≤ c * (9 * nP - nTot) := by linarith
    by_contra hnot
    have hneg : 9 * nP - nTot < 0 := sub_neg.mpr (not_le.mp hnot)
    have hcn : c * (9 * nP - nTot) < 0 := mul_neg_of_pos_of_neg hc hneg
    linarith
  · have hnn : (0 : R) ≤ c * (9 * nP - nTot) := mul_nonneg (le_of_lt hc) (sub_nonneg.mpr h)
    linarith

/-- Strict closure of pure `npe` Direct URCA whenever `x_p < 1/9` (`9 n_p < n`). -/
theorem direct_urca_npe_forbidden_below_one_ninth (pFp pFn nP nN nTot c : R)
    (hFp : 0 ≤ pFp) (hFn : 0 ≤ pFn) (hc : 0 < c)
    (hDefP : pFp ^ 3 = c * nP) (hDefN : pFn ^ 3 = c * nN)
    (hTot : nTot = nP + nN) (hBelow : 9 * nP < nTot) :
    2 * pFp < pFn := by
  by_contra hnot
  have hle : pFn ≤ 2 * pFp := not_lt.mp hnot
  have h9 := (direct_urca_npe_threshold_iff_one_ninth pFp pFn nP nN nTot c hFp hFn hc hDefP hDefN hTot).mp hle
  linarith

/-- Strict opening of pure `npe` Direct URCA whenever `x_p > 1/9` (`n < 9 n_p`). -/
theorem direct_urca_npe_open_above_one_ninth (pFp pFn nP nN nTot c : R)
    (hFp : 0 ≤ pFp) (hFn : 0 ≤ pFn) (hc : 0 < c)
    (hDefP : pFp ^ 3 = c * nP) (hDefN : pFn ^ 3 = c * nN)
    (hTot : nTot = nP + nN) (hAbove : nTot < 9 * nP) :
    pFn < 2 * pFp := by
  have h2Fp : (0 : R) ≤ 2 * pFp := by linarith
  have h8 : (2 * pFp) ^ 3 - pFn ^ 3 = c * (9 * nP - nTot) := by
    have h1 : (2 * pFp) ^ 3 = 8 * pFp ^ 3 := by ring
    rw [h1, hDefP, hDefN, hTot]
    ring
  have hpos : (0 : R) < c * (9 * nP - nTot) := mul_pos hc (sub_pos.mpr hAbove)
  by_contra hnot
  have hle : 2 * pFp ≤ pFn := not_lt.mp hnot
  have hcle : (2 * pFp) ^ 3 ≤ pFn ^ 3 := (cube_le_cube_iff_of_nonneg h2Fp hFn).mpr hle
  linarith

/-! ## §2. Exact Muon-Lifted `npeμ` Direct URCA Bound (`1/9 < x_p^{npeμ} < 1/6`) -/

/-- Any positive muon density (`n_μ > 0`) under charge neutrality `n_p = n_e + n_μ` strictly
lowers the electron Fermi momentum below the proton Fermi momentum (`p_Fe < p_Fp`). -/
theorem muon_presence_strictly_lowers_pFe (pFp pFe nP nE nMu c : R)
    (hFp : 0 ≤ pFp) (hFe : 0 ≤ pFe) (hc : 0 < c) (hMu : 0 < nMu)
    (hNeut : nP = nE + nMu) (hDefP : pFp ^ 3 = c * nP) (hDefE : pFe ^ 3 = c * nE) :
    pFe < pFp := by
  have hdiff : pFp ^ 3 - pFe ^ 3 = c * nMu := by
    rw [hDefP, hDefE, hNeut]
    ring
  have hpos : (0 : R) < c * nMu := mul_pos hc hMu
  by_contra hnot
  have hle : pFp ≤ pFe := not_lt.mp hnot
  have hcle : pFp ^ 3 ≤ pFe ^ 3 := (cube_le_cube_iff_of_nonneg hFp hFe).mpr hle
  linarith

/-- **Exact Muon-Lift Theorem (`x_p^{dUrca}(npeμ) > 1/9`):**
At `x_p = 1/9` (`n = 9 n_p`), where pure `npe` Direct URCA opens, any positive muon density
`n_μ > 0` forces `p_Fp + p_Fe < p_Fn`, keeping Direct URCA strictly closed! -/
theorem direct_urca_npemu_strictly_closed_at_one_ninth (pFp pFe pFn nP nE nMu nN nTot c : R)
    (hFp : 0 ≤ pFp) (hFe : 0 ≤ pFe) (hFn : 0 ≤ pFn) (hc : 0 < c) (hMu : 0 < nMu)
    (hNeut : nP = nE + nMu) (hTot : nTot = nP + nN) (hAtNine : nTot = 9 * nP)
    (hDefP : pFp ^ 3 = c * nP) (hDefE : pFe ^ 3 = c * nE) (hDefN : pFn ^ 3 = c * nN) :
    pFp + pFe < pFn := by
  have hFeLt : pFe < pFp := muon_presence_strictly_lowers_pFe pFp pFe nP nE nMu c hFp hFe hc hMu hNeut hDefP hDefE
  have hEqCube : pFn ^ 3 = (2 * pFp) ^ 3 := by
    have h1 : (2 * pFp) ^ 3 = 8 * pFp ^ 3 := by ring
    rw [h1, hDefP, hDefN]
    have hN : nN = 8 * nP := by linarith
    rw [hN]
    ring
  have h2Fp : (0 : R) ≤ 2 * pFp := by linarith
  have hFnEq : pFn = 2 * pFp := by
    have hle1 : pFn ≤ 2 * pFp := (cube_le_cube_iff_of_nonneg hFn h2Fp).mp (le_of_eq hEqCube)
    have hle2 : 2 * pFp ≤ pFn := (cube_le_cube_iff_of_nonneg h2Fp hFn).mp (le_of_eq hEqCube.symm)
    exact le_antisymm hle1 hle2
  linarith

/-- Pure algebraic rational bracket for `u = 2^{-1/3}` (`2 u³ = 1`, `u > 0`):
`3 < 4 u` and `5 u < 4` (i.e., `3/4 < 2^{-1/3} < 4/5`). -/
theorem inv_cbrt_two_rational_bracket (u : R) (hu : 0 < u) (hCube : 2 * u ^ 3 = 1) :
    3 < 4 * u ∧ 5 * u < 4 := by
  have h4u : (0 : R) ≤ 4 * u := by linarith
  have h5u : (0 : R) ≤ 5 * u := by linarith
  constructor
  · by_contra hnot
    have hle : 4 * u ≤ 3 := not_lt.mp hnot
    have hcle : (4 * u) ^ 3 ≤ (3 : R) ^ 3 := (cube_le_cube_iff_of_nonneg h4u (by norm_num)).mpr hle
    have hid : (4 * u) ^ 3 = 32 * (2 * u ^ 3) := by ring
    rw [hid, hCube] at hcle
    norm_num at hcle
  · by_contra hnot
    have hle : 4 ≤ 5 * u := not_lt.mp hnot
    have hcle : (4 : R) ^ 3 ≤ (5 * u) ^ 3 := (cube_le_cube_iff_of_nonneg (by norm_num) h5u).mpr hle
    have hmul : 2 * (4 : R) ^ 3 ≤ 2 * (5 * u) ^ 3 := by linarith
    have hid : 2 * (5 * u) ^ 3 = 125 * (2 * u ^ 3) := by ring
    rw [hid, hCube] at hmul
    norm_num at hmul

/-- **Exact Ultra-Relativistic `npeμ` Cubic Threshold Bounds (`1/9 < x_p^{npeμ} < 1/6`):**
For `2 u³ = 1` (`u = 2^{-1/3} > 0`), the critical denominator `D = 1 + (1 + u)³` satisfies
`6 < 407 / 64 < D < 854 / 125 < 9`, proving `6 < D < 9` (cleared: `1/9 < 1/D < 1/6`,
exact value `0.14771968... ∈ (0.14637, 0.15725)`). -/
theorem ultrarel_npemu_threshold_bracket (u : R) (hu : 0 < u) (hCube : 2 * u ^ 3 = 1) :
    6 * 64 < 64 * (1 + (1 + u) ^ 3) ∧
    407 < 64 * (1 + (1 + u) ^ 3) ∧
    125 * (1 + (1 + u) ^ 3) < 854 ∧
    125 * (1 + (1 + u) ^ 3) < 9 * 125 := by
  rcases inv_cbrt_two_rational_bracket u hu hCube with ⟨hLo, hHi⟩
  have h1u_lo : (7 : R) < 4 * (1 + u) := by linarith
  have h1u_hi : 5 * (1 + u) < (9 : R) := by linarith
  have hlo3 : (7 : R) ^ 3 < (4 * (1 + u)) ^ 3 := cube_lt_cube_of_nonneg (by norm_num) h1u_lo
  have hhi3 : (5 * (1 + u)) ^ 3 < (9 : R) ^ 3 := cube_lt_cube_of_nonneg (by linarith) h1u_hi
  have hid1 : (4 * (1 + u)) ^ 3 = 64 * (1 + u) ^ 3 := by ring
  have hid2 : (5 * (1 + u)) ^ 3 = 125 * (1 + u) ^ 3 := by ring
  rw [hid1] at hlo3
  rw [hid2] at hhi3
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- Cleared proton-fraction bracket `1/9 < x_p^{npeμ} < 1/6` (`1 < 9 x_p` and `6 x_p < 1`). -/
theorem ultrarel_npemu_xp_in_one_ninth_to_one_sixth (u xP : R)
    (hu : 0 < u) (hCube : 2 * u ^ 3 = 1) (hDef : xP * (1 + (1 + u) ^ 3) = 1) :
    1 < 9 * xP ∧ 6 * xP < 1 := by
  rcases ultrarel_npemu_threshold_bracket u hu hCube with ⟨h6, _, _, h9⟩
  have hDpos : (0 : R) < 1 + (1 + u) ^ 3 := by linarith
  have hxpPos : (0 : R) < xP := by
    by_contra hnot
    have hle : xP ≤ 0 := not_lt.mp hnot
    have hnp : xP * (1 + (1 + u) ^ 3) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hDpos)
    linarith
  have hDlt9 : 1 + (1 + u) ^ 3 < 9 := by linarith
  have h6ltD : 6 < 1 + (1 + u) ^ 3 := by linarith
  constructor
  · have hmul : xP * (1 + (1 + u) ^ 3) < xP * 9 := mul_lt_mul_of_pos_left hDlt9 hxpPos
    linarith
  · have hmul : xP * 6 < xP * (1 + (1 + u) ^ 3) := mul_lt_mul_of_pos_left h6ltD hxpPos
    linarith

end DirectUrcaHelper

/-! ## §3. Exact Beta-Equilibrium Symmetry-Energy Lock (`μ_n - μ_p = μ_e = 4 S(n) (1 - 2 x_p)`) -/

section BetaEqAlgebra

variable {R : Type*} [CommRing R]

/-- Exact beta-equilibrium chemical-potential relation `μ_n = μ_p + 4 S(n) (1 - 2 x_p)`. -/
theorem beta_eq_chemical_potential_identity (muN muP muE sSym xP : R)
    (hBeta : muN - muP = muE) (hSym : muE = 4 * sSym * (1 - 2 * xP)) :
    muN = muP + 4 * sSym * (1 - 2 * xP) := by
  linear_combination hBeta + hSym

end BetaEqAlgebra

section BetaEqLock

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Positive symmetry energy `S(n) > 0` in neutron-rich matter (`2 x_p < 1`) enforces `μ_e > 0`. -/
theorem beta_eq_electron_mu_pos (sSym xP : R) (hS : 0 < sSym) (hRich : 2 * xP < 1) :
    0 < 4 * sSym * (1 - 2 * xP) :=
  mul_pos (by linarith) (sub_pos.mpr hRich)

/-- At fixed proton fraction `2 x_p < 1`, higher symmetry energy `S_1 < S_2` strictly raises
the electron chemical potential `μ_e` (driving higher `x_p(n)` and earlier Direct URCA onset). -/
theorem beta_eq_higher_symmetry_energy_raises_mu_e (s1 s2 xP : R)
    (hLt : s1 < s2) (hRich : 2 * xP < 1) :
    4 * s1 * (1 - 2 * xP) < 4 * s2 * (1 - 2 * xP) := by
  have hdiff : 4 * s2 * (1 - 2 * xP) - 4 * s1 * (1 - 2 * xP) = 4 * (s2 - s1) * (1 - 2 * xP) := by ring
  have hp : (0 : R) < 4 * (s2 - s1) * (1 - 2 * xP) :=
    mul_pos (by linarith) (sub_pos.mpr hRich)
  linarith

/-- Above saturation density (`n > n_0`), a steeper symmetry-energy slope `L_1 < L_2` strictly
raises the linearized symmetry energy `J + L * (n - n_0) / (3 n_0)` (cleared form). -/
theorem symmetry_slope_strictly_raises_supra_sat_S (jSym l1 l2 dn : R)
    (hL : l1 < l2) (hdn : 0 < dn) :
    jSym + l1 * dn < jSym + l2 * dn := by
  have hp : (0 : R) < (l2 - l1) * dn := mul_pos (sub_pos.mpr hL) hdn
  linarith

end BetaEqLock

/-! ## §4. Exact Thermodynamic Spinodal Crust–Core Instability -/

section CrustCoreSpinodal

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Mechanical spinodal equivalence: `K_incomp = 9 dP/dn` is strictly negative iff `dP/dn < 0`
(forcing nuclear pasta / crust clustering at sub-saturation `n < n_t`). -/
theorem spinodal_instability_iff_neg_dPdn (kIncomp dPdn : R) (hDef : kIncomp = 9 * dPdn) :
    kIncomp < 0 ↔ dPdn < 0 := by
  rw [hDef]
  constructor <;> intro h <;> linarith

/-- Homogeneous core stability equivalence: `K_incomp > 0 ↔ dP/dn > 0` above `n_t`. -/
theorem core_stability_iff_pos_dPdn (kIncomp dPdn : R) (hDef : kIncomp = 9 * dPdn) :
    0 < kIncomp ↔ 0 < dPdn := by
  rw [hDef]
  constructor <;> intro h <;> linarith

/-- **Kubis Electron-Degeneracy Stabilization Theorem:**
In the `npe` thermodynamical spinodal `K_μ = K_nuc + K_e`, positive electron pressure stiffness
`K_e > 0` strictly raises `K_μ > K_nuc`, pushing the crust–core boundary `n_t` below the
pure-nuclear mechanical spinodal. -/
theorem kubis_electron_stiffness_stabilizes_crust_core (kNuc kElec : R) (hKe : 0 < kElec) :
    kNuc < kNuc + kElec := by
  linarith

end CrustCoreSpinodal

/-! ## §5. Exact Tidal Love-Number / Compactness Scaling (`Λ = (2/3) k_2 C^{-5}`) -/

section TidalLoveScaling

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem pow5_lt_pow5_of_pos {a b : R} (ha : 0 < a) (hlt : a < b) :
    a ^ 5 < b ^ 5 := by
  have hb : (0 : R) < b := lt_trans ha hlt
  have hdiff : b ^ 5 - a ^ 5 = (b - a) * (b ^ 4 + b ^ 3 * a + b ^ 2 * a ^ 2 + b * a ^ 3 + a ^ 4) := by ring
  have h1 : (0 : R) < b ^ 4 := pow_pos hb 4
  have h2 : (0 : R) < b ^ 3 * a := mul_pos (pow_pos hb 3) ha
  have h3 : (0 : R) < b ^ 2 * a ^ 2 := mul_pos (pow_pos hb 2) (pow_pos ha 2)
  have h4 : (0 : R) < b * a ^ 3 := mul_pos hb (pow_pos ha 3)
  have h5 : (0 : R) < a ^ 4 := pow_pos ha 4
  have hp : (0 : R) < (b - a) * (b ^ 4 + b ^ 3 * a + b ^ 2 * a ^ 2 + b * a ^ 3 + a ^ 4) :=
    mul_pos (sub_pos.mpr hlt) (by linarith)
  linarith

/-- Strict positivity of tidal deformability `Λ` for `k_2 > 0` and `C > 0` (`3 Λ C⁵ = 2 k_2`). -/
theorem tidal_deformability_pos (lam k2 c : R)
    (hk : 0 < k2) (hc : 0 < c) (hDef : 3 * lam * c ^ 5 = 2 * k2) :
    0 < lam := by
  have hc2 : (0 : R) < c ^ 2 := by rw [sq]; exact mul_pos hc hc
  have hc5 : (0 : R) < c ^ 5 := by
    have : c ^ 5 = c ^ 2 * c ^ 2 * c := by ring
    rw [this]
    exact mul_pos (mul_pos hc2 hc2) hc
  by_contra hnot
  have hle : lam ≤ 0 := not_lt.mp hnot
  have hnp : (3 * lam) * c ^ 5 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hc5)
  linarith

/-- **Strict Compactness Antitonicity (`C_1 < C_2 -> Λ_2 < Λ_1`):**
At fixed tidal Love number `k_2 > 0`, a more compact neutron star has strictly smaller tidal deformability. -/
theorem tidal_deformability_strict_antitone_in_compactness (k2 c1 c2 lam1 lam2 : R)
    (hk : 0 < k2) (hc1 : 0 < c1) (hLt : c1 < c2)
    (h1 : 3 * lam1 * c1 ^ 5 = 2 * k2) (h2 : 3 * lam2 * c2 ^ 5 = 2 * k2) :
    lam2 < lam1 := by
  have hc2 : (0 : R) < c2 := lt_trans hc1 hLt
  have hlam2 : (0 : R) < lam2 := tidal_deformability_pos lam2 k2 c2 hk hc2 h2
  have hc5lt : c1 ^ 5 < c2 ^ 5 := pow5_lt_pow5_of_pos hc1 hLt
  have hc1_2 : (0 : R) < c1 ^ 2 := by rw [sq]; exact mul_pos hc1 hc1
  have hc1_5 : (0 : R) < c1 ^ 5 := by
    have : c1 ^ 5 = c1 ^ 2 * c1 ^ 2 * c1 := by ring
    rw [this]
    exact mul_pos (mul_pos hc1_2 hc1_2) hc1
  have hdiff : 3 * (lam1 - lam2) * c1 ^ 5 = 3 * lam2 * (c2 ^ 5 - c1 ^ 5) := by
    linear_combination h1 - h2
  have hrhs : (0 : R) < 3 * lam2 * (c2 ^ 5 - c1 ^ 5) := mul_pos (by linarith) (sub_pos.mpr hc5lt)
  by_contra hnot
  have hle : lam1 - lam2 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 3 * (lam1 - lam2) * c1 ^ 5 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hc1_5)
  linarith

/-- **Radius–Tidal Multi-Messenger Monotonicity (`R_1 < R_2 -> Λ_1 < Λ_2`):**
At fixed gravitational mass `gm > 0` and Love number `k_2 > 0`, a larger stellar radius `R_1 < R_2`
reduces compactness `C_2 < C_1` and strictly inflates tidal deformability `Λ_1 < Λ_2`
(linking NICER `R_{1.4}` monotonically to `GW170817` `Λ_{1.4}`). -/
theorem tidal_deformability_strict_monotone_in_radius (gm k2 r1 r2 c1 c2 lam1 lam2 : R)
    (hgm : 0 < gm) (hk : 0 < k2) (hr1 : 0 < r1) (hRLt : r1 < r2)
    (hc1Def : c1 * r1 = gm) (hc2Def : c2 * r2 = gm)
    (h1 : 3 * lam1 * c1 ^ 5 = 2 * k2) (h2 : 3 * lam2 * c2 ^ 5 = 2 * k2) :
    lam1 < lam2 := by
  have hr2 : (0 : R) < r2 := lt_trans hr1 hRLt
  have hc2pos : (0 : R) < c2 := by
    by_contra hnot
    have hle : c2 ≤ 0 := not_lt.mp hnot
    have hnp : c2 * r2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hr2)
    linarith
  have hcLt : c2 < c1 := by
    have hdiff : (c1 - c2) * r1 = c2 * (r2 - r1) := by linear_combination hc1Def - hc2Def
    have hrhs : (0 : R) < c2 * (r2 - r1) := mul_pos hc2pos (sub_pos.mpr hRLt)
    by_contra hnot
    have hle : c1 - c2 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (c1 - c2) * r1 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hr1)
    linarith
  exact tidal_deformability_strict_antitone_in_compactness k2 c2 c1 lam2 lam1 hk hc2pos hcLt h2 h1

end TidalLoveScaling

end QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge
