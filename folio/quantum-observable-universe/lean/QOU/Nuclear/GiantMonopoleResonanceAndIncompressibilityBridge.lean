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
# Isoscalar Giant Monopole Resonance (`GMR` Breathing Mode), Nuclear Incompressibility (`K_∞, K_τ`), & the `^{112–124}Sn` / `^{208}Pb` `RCNP / TAMU` Benchmarks

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) establishing
four algebraic bridges for nuclear breathing-mode incompressibility directly extending `#21907`
(GDR & dipole polarizability), `#21923` (zero-fit charge/matter radii), and `#21953` (unified
nuclear symmetry energy `J, L, K_sym, K_0`):

1. **§1 — Blaizot Breathing-Mode Centroid Law:**
   - Proves exact cleared cross-ratio and difference identities for `m_N ⟨r^2⟩ E_GMR^2 = ħ^2 K_A`.
   - Proves strict monotonicity of `E_GMR^2` in finite-nucleus incompressibility `K_A` and strict
     inverse scaling (antitonicity) of `E_GMR^2` with mean-square matter radius `⟨r^2⟩`.

2. **§2 — Leptodermous Expansion, `K_τ` Skewness Relation, & `Sn` Isotopic Isolation:**
   - Proves the exact cleared leptodermous decomposition
     `K_A = K_∞ + K_surf u + K_τ δ^2 + K_Coul Z^2 u^4` (`u = A^{-1/3}`, `A δ = N - Z`).
   - Proves the exact cleared Blaizot–Sagawa skewness identity
     `K_∞ K_τ = K_∞ (K_sym - 6 L) - Q_0 L` and strict negativity criterion `K_τ < 0`.
   - Proves that comparing two isotopes of fixed `Z` (`Z = 50` Sn chain `^{112–124}Sn`) cancels
     `K_∞` identically and isolates `K_τ (δ_2^2 - δ_1^2)` directly, proving strict isotopic
     softening for `K_τ < 0` as neutron excess increases.

3. **§3 — Exact Monopole Energy-Weighted Sum Rule (`EWSR`):**
   - Proves the exact cleared sum-rule identity `m_N m_1(E0) = 2 ħ^2 A ⟨r^2⟩`, strict positivity,
     strict linear monotonicity in `A ⟨r^2⟩`, and exact centroid-to-EWSR closure
     `m_N^2 m_1(E0) E_GMR^2 = 2 A ħ^4 K_A`.

4. **§4 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures for Garg & Colò (2018) `RCNP / TAMU` GMR
     compilation, Li et al. `^{112–124}Sn` isotopic chain, and the `K_surf / K_∞` scaling-model
     ratio, wired into the unified capstone `giant_monopole_resonance_and_incompressibility_bridge`.

-- Ref: [blaizot1980] J. P. Blaizot, Phys. Rep. 64 (1980) 171–248
-- Ref: [youngblood1999] D. H. Youngblood, H. L. Clark, Y.-W. Lui, Phys. Rev. Lett. 82 (1999) 691–694
-- Ref: [li2007] T. Li et al., Phys. Rev. Lett. 99 (2007) 162503; Phys. Rev. C 81 (2010) 034309
-- Ref: [stone2014] J. R. Stone, N. J. Stone, S. A. Moszkowski, Phys. Rev. C 89 (2014) 044316
-- Ref: [garg-colo2018] U. Garg, G. Colò, Prog. Part. Nucl. Phys. 101 (2018) 55–95
-/

set_option autoImplicit false

namespace QOU.Nuclear.GiantMonopoleResonanceAndIncompressibilityBridge

/-! ## §1. Blaizot Breathing-Mode Centroid Law -/

section BlaizotCentroidLaw

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Blaizot Breathing-Mode Cross-Ratio & Difference Identities (`[CommRing R]`):**
Given `m_N r2_1 E_1^2 = hc^2 K_1` and `m_N r2_2 E_2^2 = hc^2 K_2`:
1. Exact division-free cross-ratio: `K_2 r2_1 E_1^2 * m_N = K_1 r2_2 E_2^2 * m_N` (in fact
   `m_N * (K_2 * r2_1 * E_1^2 - K_1 * r2_2 * E_2^2) = 0`),
2. Fixed-radius difference: `m_N * r2_1 * (E_2^2 - E_1^2) = hc^2 * (K_2 - K_1)` when `r2_2 = r2_1`,
3. Fixed-incompressibility product invariance: `m_N * (r2_2 * E_2^2 - r2_1 * E_1^2) = 0` when `K_2 = K_1`. -/
theorem blaizot_gmr_centroid_cleared_identities
    (m_N hc r2_1 r2_2 K_1 K_2 E_1 E_2 : R)
    (h1 : m_N * r2_1 * E_1 ^ 2 = hc ^ 2 * K_1)
    (h2 : m_N * r2_2 * E_2 ^ 2 = hc ^ 2 * K_2) :
    m_N * (K_2 * r2_1 * E_1 ^ 2) = m_N * (K_1 * r2_2 * E_2 ^ 2) ∧
    m_N * (r2_2 * E_2 ^ 2 - r2_1 * E_1 ^ 2) = hc ^ 2 * (K_2 - K_1) := by
  have hcross : m_N * (K_2 * r2_1 * E_1 ^ 2) = m_N * (K_1 * r2_2 * E_2 ^ 2) := by
    linear_combination K_2 * h1 - K_1 * h2
  have hdiff : m_N * (r2_2 * E_2 ^ 2 - r2_1 * E_1 ^ 2) = hc ^ 2 * (K_2 - K_1) := by
    linear_combination h2 - h1
  exact ⟨hcross, hdiff⟩

section BlaizotOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Monotonicity of `E_GMR^2` in Finite-Nucleus Incompressibility `K_A`:**
At fixed positive nucleon mass `m_N > 0`, mean-square matter radius `r2 > 0`, and `hc > 0`,
higher incompressibility `K_1 < K_2` (e.g. unsoftened linear Walecka `573 MeV` vs softened QOU
`227–247 MeV`) strictly raises `E_GMR^2` (`E_1^2 < E_2^2`), and for `0 ≤ E_1, 0 < E_2` raises `E_1 < E_2`. -/
theorem blaizot_gmr_strict_monotone_in_KA
    (m_N hc r2 K_1 K_2 E_1 E_2 : R)
    (hmN : 0 < m_N) (hhc : 0 < hc) (hr2 : 0 < r2)
    (hK : K_1 < K_2) (hE1 : 0 ≤ E_1) (hE2 : 0 < E_2)
    (h1 : m_N * r2 * E_1 ^ 2 = hc ^ 2 * K_1)
    (h2 : m_N * r2 * E_2 ^ 2 = hc ^ 2 * K_2) :
    E_1 ^ 2 < E_2 ^ 2 ∧ E_1 < E_2 := by
  have hmr : 0 < m_N * r2 := mul_pos hmN hr2
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_pos hhc
  have hdiff : m_N * r2 * (E_2 ^ 2 - E_1 ^ 2) = hc ^ 2 * (K_2 - K_1) := by
    linear_combination h2 - h1
  have hrhs : 0 < hc ^ 2 * (K_2 - K_1) := mul_pos hhc2 (by linarith)
  have hsq : E_1 ^ 2 < E_2 ^ 2 := by nlinarith
  have hlin : E_1 < E_2 := by nlinarith
  exact ⟨hsq, hlin⟩

/-- **Strict Inverse Scaling (Antitonicity) of `E_GMR^2` with Mean-Square Radius `⟨r^2⟩`:**
At fixed positive incompressibility `K_A > 0` (`m_N > 0, hc > 0`), a larger nuclear mean-square
radius `0 < r2_1 < r2_2` (e.g. `2π`-surface diffuseness lift or heavier `A`) strictly lowers
the breathing-mode centroid squared (`E_2^2 < E_1^2`). -/
theorem blaizot_gmr_strict_antitone_in_r2
    (m_N hc r2_1 r2_2 K_A E_1 E_2 : R)
    (hmN : 0 < m_N) (hhc : 0 < hc) (hr1 : 0 < r2_1) (hr12 : r2_1 < r2_2) (hKA : 0 < K_A)
    (h1 : m_N * r2_1 * E_1 ^ 2 = hc ^ 2 * K_A)
    (h2 : m_N * r2_2 * E_2 ^ 2 = hc ^ 2 * K_A) :
    r2_1 * E_1 ^ 2 = r2_2 * E_2 ^ 2 ∧ E_2 ^ 2 < E_1 ^ 2 := by
  have hhc2K : 0 < hc ^ 2 * K_A := mul_pos (sq_pos_of_pos hhc) hKA
  have heq_m : m_N * (r2_1 * E_1 ^ 2 - r2_2 * E_2 ^ 2) = 0 := by linear_combination h1 - h2
  have heq : r2_1 * E_1 ^ 2 = r2_2 * E_2 ^ 2 := by nlinarith
  have hE2sq_pos : 0 < E_2 ^ 2 := by
    have hr2 : 0 < r2_2 := by linarith
    have hmr2 : 0 < m_N * r2_2 := mul_pos hmN hr2
    nlinarith
  exact ⟨heq, by nlinarith⟩

end BlaizotOrdered

end BlaizotCentroidLaw

/-! ## §2. Leptodermous Expansion, `K_τ` Skewness Relation, & `Sn` Isotopic Isolation -/

section LeptodermousAndSnChain

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Leptodermous Incompressibility Expansion (`[CommRing R]`):**
Given `A * δ = N - Z`, scaling surface ratio `K_surf = c_s * K_∞`, and
`K_A = K_∞ + K_surf * u + K_τ * δ^2 + K_Coul * Z^2 * u^4`, proves:
1. `A^2 * K_A = A^2 * K_∞ * (1 + c_s * u) + K_τ * (N - Z)^2 + A^2 * K_Coul * Z^2 * u^4`. -/
theorem leptodermous_incompressibility_cleared
    (A Z N u δ K_inf c_s K_surf K_tau K_coul K_A : R)
    (hIso : A * δ = N - Z)
    (hSurf : K_surf = c_s * K_inf)
    (hKA : K_A = K_inf + K_surf * u + K_tau * δ ^ 2 + K_coul * Z ^ 2 * u ^ 4) :
    A ^ 2 * K_A =
      A ^ 2 * K_inf * (1 + c_s * u)
      + K_tau * (N - Z) ^ 2
      + A ^ 2 * K_coul * Z ^ 2 * u ^ 4 := by
  linear_combination
    A ^ 2 * hKA
    + A ^ 2 * u * hSurf
    + K_tau * (A * δ + (N - Z)) * hIso

/-- **Exact Cleared Blaizot–Sagawa `K_τ` Skewness Relation (`[CommRing R]`):**
Given `K_∞ * K_τ = K_∞ * (K_sym - 6 * L) - Q_0 * L`, proves the exact rearranged identity
`K_∞ * (K_τ - K_sym) = -(6 * K_∞ + Q_0) * L`. -/
theorem ktau_skewness_identity_cleared
    (K_inf Q_0 L K_sym K_tau : R)
    (hKtau : K_inf * K_tau = K_inf * (K_sym - 6 * L) - Q_0 * L) :
    K_inf * (K_tau - K_sym) = -(6 * K_inf + Q_0) * L := by
  linear_combination hKtau

/-- **Exact `Sn` Isotopic Asymmetry-Slope Isolation (`K_∞` Cancellation, `[CommRing R]`):**
Comparing two isotopes `(1, 2)` of the same element (`Z` fixed, e.g. `Z = 50` in `^{112–124}Sn`),
`K_∞` cancels identically from `K_{A,2} - K_{A,1}`, isolating `K_τ` directly:
`(K_{A,2} - K_surf u_2 - K_Coul Z^2 u_2^4) - (K_{A,1} - K_surf u_1 - K_Coul Z^2 u_1^4)
  = K_τ * (δ_2^2 - δ_1^2)`. -/
theorem sn_isotopic_asymmetry_isolation_cleared
    (Z u₁ u₂ δ₁ δ₂ K_inf K_surf K_tau K_coul K_A1 K_A2 : R)
    (h1 : K_A1 = K_inf + K_surf * u₁ + K_tau * δ₁ ^ 2 + K_coul * Z ^ 2 * u₁ ^ 4)
    (h2 : K_A2 = K_inf + K_surf * u₂ + K_tau * δ₂ ^ 2 + K_coul * Z ^ 2 * u₂ ^ 4) :
    (K_A2 - K_surf * u₂ - K_coul * Z ^ 2 * u₂ ^ 4)
      - (K_A1 - K_surf * u₁ - K_coul * Z ^ 2 * u₁ ^ 4) =
      K_tau * (δ₂ ^ 2 - δ₁ ^ 2) := by
  linear_combination h2 - h1

section LeptodermousOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Negativity Criterion for `K_τ` (`[IsStrictOrderedRing R]`):**
Whenever `K_∞ > 0`, `L > 0`, `Q_0 ≥ 0`, and `K_sym < 6 * L` (satisfied across all QOU RMF arms),
the cleared Blaizot–Sagawa skewness relation `K_∞ * K_τ = K_∞ * (K_sym - 6 * L) - Q_0 * L`
forces `K_τ < 0` strictly. -/
theorem ktau_strictly_negative_criterion
    (K_inf Q_0 L K_sym K_tau : R)
    (hK : 0 < K_inf) (hL : 0 < L) (hQ : 0 ≤ Q_0) (hSym : K_sym < 6 * L)
    (hKtau : K_inf * K_tau = K_inf * (K_sym - 6 * L) - Q_0 * L) :
    K_tau < 0 := by
  have h1 : K_inf * (K_sym - 6 * L) < 0 := mul_neg_of_pos_of_neg hK (by linarith)
  have h2 : 0 ≤ Q_0 * L := mul_nonneg hQ (le_of_lt hL)
  nlinarith

/-- **Strict Isotopic Softening Along the `^{112–124}Sn` Chain (`K_τ < 0`):**
Given `K_τ < 0` and increasing neutron-excess asymmetry `δ_1^2 < δ_2^2` (`^{112}Sn → ^{124}Sn`),
the surface- and Coulomb-subtracted incompressibility strictly softens (`R_2 < R_1`). -/
theorem sn_chain_negative_ktau_softening
    (Z u₁ u₂ δ₁ δ₂ K_inf K_surf K_tau K_coul K_A1 K_A2 : R)
    (hKtau_neg : K_tau < 0) (hδ : δ₁ ^ 2 < δ₂ ^ 2)
    (h1 : K_A1 = K_inf + K_surf * u₁ + K_tau * δ₁ ^ 2 + K_coul * Z ^ 2 * u₁ ^ 4)
    (h2 : K_A2 = K_inf + K_surf * u₂ + K_tau * δ₂ ^ 2 + K_coul * Z ^ 2 * u₂ ^ 4) :
    K_A2 - K_surf * u₂ - K_coul * Z ^ 2 * u₂ ^ 4 <
      K_A1 - K_surf * u₁ - K_coul * Z ^ 2 * u₁ ^ 4 := by
  have hiso := sn_isotopic_asymmetry_isolation_cleared
    Z u₁ u₂ δ₁ δ₂ K_inf K_surf K_tau K_coul K_A1 K_A2 h1 h2
  have hneg : K_tau * (δ₂ ^ 2 - δ₁ ^ 2) < 0 := mul_neg_of_neg_of_pos hKtau_neg (by linarith)
  linarith

end LeptodermousOrdered

end LeptodermousAndSnChain

/-! ## §3. Exact Monopole Energy-Weighted Sum Rule (`EWSR`) -/

section MonopoleEWSR

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Monopole EWSR & Centroid-to-Sum-Rule Closure (`[CommRing R]`):**
Given `m_N * m1 = 2 * hc^2 * A * r2` and the Blaizot centroid law `m_N * r2 * E_GMR^2 = hc^2 * K_A`,
proves the exact division-free closure linking `m_1(E0)`, `E_GMR^2`, and `K_A`:
`m_N^2 * m1 * E_GMR^2 = 2 * A * hc^4 * K_A`. -/
theorem monopole_ewsr_and_centroid_closure_cleared
    (m_N hc A r2 K_A E_GMR m1 : R)
    (hEWSR : m_N * m1 = 2 * hc ^ 2 * A * r2)
    (hGMR : m_N * r2 * E_GMR ^ 2 = hc ^ 2 * K_A) :
    m_N ^ 2 * m1 * E_GMR ^ 2 = 2 * A * hc ^ 4 * K_A := by
  linear_combination m_N * E_GMR ^ 2 * hEWSR + 2 * A * hc ^ 2 * hGMR

section MonopoleEWSROrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity & Linear Growth of Monopole EWSR `m_1(E0)` with `A ⟨r^2⟩`:**
For `m_N > 0`, `hc > 0`, `0 < A_1 r2_1 < A_2 r2_2`, the monopole EWSR `m_1(E0)` is strictly
positive and strictly increasing (`0 < m1_1 < m1_2`), with exact difference
`m_N * (m1_2 - m1_1) = 2 * hc^2 * (A_2 * r2_2 - A_1 * r2_1)`. -/
theorem monopole_ewsr_strict_linear_growth
    (m_N hc A₁ A₂ r2_1 r2_2 m1_1 m1_2 : R)
    (hmN : 0 < m_N) (hhc : 0 < hc) (hAr1 : 0 < A₁ * r2_1) (hAr12 : A₁ * r2_1 < A₂ * r2_2)
    (h1 : m_N * m1_1 = 2 * hc ^ 2 * A₁ * r2_1)
    (h2 : m_N * m1_2 = 2 * hc ^ 2 * A₂ * r2_2) :
    0 < m1_1 ∧
    m_N * (m1_2 - m1_1) = 2 * hc ^ 2 * (A₂ * r2_2 - A₁ * r2_1) ∧
    m1_1 < m1_2 := by
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_pos hhc
  have hpos1 : 0 < 2 * hc ^ 2 * (A₁ * r2_1) := mul_pos (by linarith) hAr1
  have hm1_pos : 0 < m1_1 := by nlinarith
  have hdiff : m_N * (m1_2 - m1_1) = 2 * hc ^ 2 * (A₂ * r2_2 - A₁ * r2_1) := by
    linear_combination h2 - h1
  have hposd : 0 < 2 * hc ^ 2 * (A₂ * r2_2 - A₁ * r2_1) := mul_pos (by linarith) (by linarith)
  have hlt : m1_1 < m1_2 := by nlinarith
  exact ⟨hm1_pos, hdiff, hlt⟩

end MonopoleEWSROrdered

end MonopoleEWSR

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

section Tier2QuarantineAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Tier-2 Quarantine Premise — Garg & Colò (2018) `RCNP / TAMU` GMR Compilation Boundary:**
Carries external published breathing-mode centroid target `E_exp` and uncertainty `σ_exp > 0`
without global instances, axioms, or embedded empirical literals. -/
structure GargColo2018GMRCompilationPremise (R : Type*) [CommRing R] [LinearOrder R] where
  E_exp : R
  σ_exp : R
  hE_pos : 0 < E_exp
  hσ_pos : 0 < σ_exp

/-- **Tier-2 Quarantine Premise — Li et al. `^{112–124}Sn` Isotopic Chain Boundary:**
Carries the external `Z = 50` Tin isotopic asymmetry endpoints `δ_1^2 < δ_2^2` and empirical
asymmetry-slope window `[K_tau_lo, K_tau_hi]` (`-550 ± 100 MeV`, never fitted). -/
structure LiSnChainAsymmetryPremise (R : Type*) [CommRing R] [LinearOrder R] where
  Z_sn : R
  u₁ : R
  u₂ : R
  δ₁ : R
  δ₂ : R
  K_tau_lo : R
  K_tau_hi : R
  hδ_inc : δ₁ ^ 2 < δ₂ ^ 2
  hKtau_ord : K_tau_lo ≤ K_tau_hi

/-- **Tier-2 Quarantine Premise — `K_surf / K_∞` Scaling-Model Ratio:**
Carries the surface-to-volume incompressibility scaling factor `c_s = K_surf / K_∞`
(`c_s = -1` exact Blaizot scaling; `c_s < 0` negative surface softening) explicitly as a
premise structure. -/
structure ScalingModelSurfaceRatioPremise (R : Type*) [CommRing R] [LinearOrder R] where
  c_s : R
  hc_s_neg : c_s < 0

/-- **Unified GMR Breathing Mode, Incompressibility (`K_∞, K_τ`), & Monopole EWSR Capstone:**
Combines all four Stage-T2 bridges under explicit zero-global-instance Tier-2 quarantine premises:
1. Strict Blaizot monotonicity in `K_A` (`E_1^2 < E_2^2`, separating softened QOU from unsoftened Walecka);
2. Exact cleared leptodermous expansion + `K_τ` skewness identity + strict negativity `K_τ < 0`;
3. Exact `Sn` isotopic `K_∞` cancellation and strict negative-`K_τ` softening along `^{112–124}Sn`;
4. Exact monopole EWSR linear growth (`0 < m1_1 < m1_2`) and centroid-to-EWSR closure `m_N^2 m_1 E_GMR^2 = 2 A ħ^4 K_A`. -/
theorem giant_monopole_resonance_and_incompressibility_bridge
    {m_N hc A₁ A₂ N₁ r2_1 r2_2 K_inf Q_0 L K_sym K_surf K_tau K_coul
     K_A1 K_A2 K_A_stiff E_soft E_stiff m1_1 m1_2 : R}
    (garg : GargColo2018GMRCompilationPremise R)
    (sn : LiSnChainAsymmetryPremise R)
    (surf : ScalingModelSurfaceRatioPremise R)
    (hmN : 0 < m_N) (hhc : 0 < hc) (hr1 : 0 < r2_1)
    (hAr1 : 0 < A₁ * r2_1) (hAr12 : A₁ * r2_1 < A₂ * r2_2)
    (hKinf : 0 < K_inf) (hL : 0 < L) (hQ : 0 ≤ Q_0) (hSym : K_sym < 6 * L)
    (hK_stiff : K_A1 < K_A_stiff) (hEs : 0 ≤ E_soft) (hEst : 0 < E_stiff)
    (hIso1 : A₁ * sn.δ₁ = N₁ - sn.Z_sn)
    (hSurf_eq : K_surf = surf.c_s * K_inf)
    (hKA1 : K_A1 = K_inf + K_surf * sn.u₁ + K_tau * sn.δ₁ ^ 2 + K_coul * sn.Z_sn ^ 2 * sn.u₁ ^ 4)
    (hKA2 : K_A2 = K_inf + K_surf * sn.u₂ + K_tau * sn.δ₂ ^ 2 + K_coul * sn.Z_sn ^ 2 * sn.u₂ ^ 4)
    (hKtau : K_inf * K_tau = K_inf * (K_sym - 6 * L) - Q_0 * L)
    (hGMR1 : m_N * r2_1 * E_soft ^ 2 = hc ^ 2 * K_A1)
    (hGMR2 : m_N * r2_1 * E_stiff ^ 2 = hc ^ 2 * K_A_stiff)
    (hEWSR1 : m_N * m1_1 = 2 * hc ^ 2 * A₁ * r2_1)
    (hEWSR2 : m_N * m1_2 = 2 * hc ^ 2 * A₂ * r2_2) :
    (E_soft ^ 2 < E_stiff ^ 2 ∧ E_soft < E_stiff) ∧
    (A₁ ^ 2 * K_A1 =
      A₁ ^ 2 * K_inf * (1 + surf.c_s * sn.u₁)
      + K_tau * (N₁ - sn.Z_sn) ^ 2
      + A₁ ^ 2 * K_coul * sn.Z_sn ^ 2 * sn.u₁ ^ 4) ∧
    (K_tau < 0 ∧
      K_A2 - K_surf * sn.u₂ - K_coul * sn.Z_sn ^ 2 * sn.u₂ ^ 4 <
        K_A1 - K_surf * sn.u₁ - K_coul * sn.Z_sn ^ 2 * sn.u₁ ^ 4) ∧
    (0 < m1_1 ∧ m1_1 < m1_2 ∧ m_N ^ 2 * m1_1 * E_soft ^ 2 = 2 * A₁ * hc ^ 4 * K_A1) ∧
    (0 < garg.E_exp ∧ 0 < garg.σ_exp) := by
  have h1 := blaizot_gmr_strict_monotone_in_KA
    m_N hc r2_1 K_A1 K_A_stiff E_soft E_stiff hmN hhc hr1 hK_stiff hEs hEst hGMR1 hGMR2
  have h2 := leptodermous_incompressibility_cleared
    A₁ sn.Z_sn N₁ sn.u₁ sn.δ₁ K_inf surf.c_s K_surf K_tau K_coul K_A1 hIso1 hSurf_eq hKA1
  have h3a := ktau_strictly_negative_criterion K_inf Q_0 L K_sym K_tau hKinf hL hQ hSym hKtau
  have h3b := sn_chain_negative_ktau_softening
    sn.Z_sn sn.u₁ sn.u₂ sn.δ₁ sn.δ₂ K_inf K_surf K_tau K_coul K_A1 K_A2 h3a sn.hδ_inc hKA1 hKA2
  have h4a := monopole_ewsr_strict_linear_growth
    m_N hc A₁ A₂ r2_1 r2_2 m1_1 m1_2 hmN hhc hAr1 hAr12 hEWSR1 hEWSR2
  have h4b := monopole_ewsr_and_centroid_closure_cleared m_N hc A₁ r2_1 K_A1 E_soft m1_1 hEWSR1 hGMR1
  exact ⟨h1, h2, ⟨h3a, h3b⟩, ⟨h4a.1, h4a.2.2, h4b⟩, ⟨garg.hE_pos, garg.hσ_pos⟩⟩

end Tier2QuarantineAndCapstone

end QOU.Nuclear.GiantMonopoleResonanceAndIncompressibilityBridge
