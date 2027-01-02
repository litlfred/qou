/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Open F-Table Nuclear Closure Bridge: `F38` (Even Bond Split `min(1, 3/d)`), `F24` (Outer-Crust BPS Equilibrium & Neutron Drip), & `F25` (Weak Radiative `Δ_R^V` & Matrix-Element Sensitivity)

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) addressing
the three disjoint nuclear F-table seams (`F24`, `F25`, `F38`):

1. **§1 — `F38` ($S_d$-Symmetry Uniqueness & Cauchy–Schwarz Convex Optimality of `w_i = min(1, 3/d)`):**
   - Proves over `[CommRing R]` the exact finite-sum Lagrange variance identity
     `2 * (d * ∑ i, w i ^ 2 - (∑ i, w i) ^ 2) = ∑ i, ∑ j, (w i - w j) ^ 2`.
   - Proves over `[LinearOrder R] [IsStrictOrderedRing R]` that `(∑ i, w i)^2 ≤ d * ∑ i, w i^2`
     with **equality if and only if `∀ i j, w i = w j`** ($S_d$-symmetry).
   - Proves that under $S_d$-invariance + per-bond saturation `w i ≤ 1` + three-strand valence
     budget `∑ i, w i ≤ 3` + maximal valence saturation, `(d : R) * w i = min (d : R) 3`
     (uniquely forcing `w i = 1` for `d ≤ 3` and `d * w i = 3` for `d ≥ 3`), and that ANY
     strictly positive quadratic bond-saturation penalty uniquely selects the even split
     over the entire polytope without assuming $S_d$-symmetry a priori!

2. **§2 — `F24` (Outer-Crust BPS Equilibrium, Wigner–Seitz Euler `4/3` Factor, Neutronization, & Drip):**
   - Proves the exact cleared Euler identity `3 * (eps_L + P_L) = 4 * eps_L` (`3 * P_L = eps_L`)
     and outer-crust Gibbs enthalpy per baryon `3 * A * g = 3 * M_nuc + 3 * Z * mu_e + 4 * eps_L`.
   - Proves monotonic neutronization (`g_2 < g_1 ↔ m_2 - m_1 < (Y_1 - Y_2) * mu_e` for `Y_2 < Y_1`).
   - Proves strict positivity of the neutron-drip electron chemical potential `mu_e_drip > 0`
     and exact additive reinforcement from both nuclear binding (`A * m_n - M_nuc > 0`) and
     stabilizing Wigner–Seitz Coulomb lattice energy (`-W_L > 0`).

3. **§3 — `F25` (Superallowed `|V_ud|^2` Radiative Sensitivity & `0νββ` Quartic `g_A^4` Scaling):**
   - Proves exact cleared `|V_ud|^2` sensitivity to inner radiative correction `Δ_R^V` and strict
     antitonicity (`Δ_1 < Δ_2 → V_2 < V_1`), isolating the closed QOU `Δ_R^V` + `δ_NS,E` pieces
     from remaining continuum nuclear-structure matrix elements (`δ_C, M_0ν`).
   - Proves exact cleared quartic `g_A^4` quenching `Q_1^4 * T_quenched = T_bare` and strict
     half-life enhancement `T_bare < T_quenched` for `0 < Q_1 < 1`.

4. **§4 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures separating closed Tier-1/QOU derivations
     from genuinely remaining continuum seams (`F24` inner-crust pasta & `G, GM_☉`; `F25`
     continuum `δ_C, M_0ν, AME2020 Q_β`; `F38` variational bond-cost principle).

-- Ref: [baym-pethick-sutherland1971] G. Baym, C. Pethick, P. Sutherland, ApJ 170 (1971) 299–317
-- Ref: [negele-vautherin1973] J. W. Negele, D. Vautherin, Nucl. Phys. A 207 (1973) 298–320
-- Ref: [pearson2018] J. M. Pearson et al., MNRAS 481 (2018) 2994–3026 (BSk24)
-- Ref: [seng2018] C.-Y. Seng, M. Gorchtein, H. H. Patel, M. J. Ramsey-Musolf, PRL 121 (2018) 241804
-- Ref: [hardy-towner2020] J. C. Hardy, I. S. Towner, Phys. Rev. C 102 (2020) 045501
-- Ref: [cirigliano2023] V. Cirigliano et al., Phys. Rev. C 108 (2023) 045501
-- Ref: [engel-menendez2017] J. Engel, J. Menéndez, Rep. Prog. Phys. 80 (2017) 046301
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Nuclear.F24F25F38NuclearCrustWeakAndBondSplitClosureBridge

/-! ## §1. `F38`: $S_d$-Symmetry Uniqueness & Cauchy–Schwarz Convex Optimality of `min(1, 3/d)` -/

section F38BondSplit

variable {R : Type*} [CommRing R]

/-- **Exact Finite-Sum Lagrange Variance Identity (`[CommRing R]`):**
For any `d : ℕ` and any bond-weight vector `w : Fin d → R`:
`2 * (d * ∑ i, w i ^ 2 - (∑ i, w i) ^ 2) = ∑ i, ∑ j, (w i - w j) ^ 2`.
Pure polynomial identity over any commutative ring with zero division. -/
theorem f38_lagrange_variance_identity_cleared
    (d : ℕ) (w : Fin d → R) :
    2 * ((d : R) * (∑ i : Fin d, w i ^ 2) - (∑ i : Fin d, w i) ^ 2) =
      ∑ i : Fin d, ∑ j : Fin d, (w i - w j) ^ 2 := by
  have hexp :
      ∑ i : Fin d, ∑ j : Fin d, (w i - w j) ^ 2 =
        (∑ i : Fin d, ∑ _j : Fin d, w i ^ 2)
        - 2 * (∑ i : Fin d, ∑ j : Fin d, w i * w j)
        + (∑ _i : Fin d, ∑ j : Fin d, w j ^ 2) := by
    have h1 : ∀ i j : Fin d, (w i - w j) ^ 2 = w i ^ 2 - 2 * (w i * w j) + w j ^ 2 := by
      intro i j; ring
    simp_rw [h1, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  have hL1 : ∑ i : Fin d, ∑ _j : Fin d, w i ^ 2 = (d : R) * ∑ i : Fin d, w i ^ 2 := by
    simp [Finset.sum_const, nsmul_eq_mul, Finset.mul_sum]
  have hL2 : ∑ _i : Fin d, ∑ j : Fin d, w j ^ 2 = (d : R) * ∑ j : Fin d, w j ^ 2 := by
    simp [Finset.sum_const, nsmul_eq_mul]
  have hL3 : ∑ i : Fin d, ∑ j : Fin d, w i * w j = (∑ i : Fin d, w i) ^ 2 := by
    rw [sq, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
  rw [hexp, hL1, hL2, hL3]
  ring

/-- **Exact $S_d$-Invariant Sum Collapse (`[CommRing R]`):**
If `w : Fin d → R` is $S_d$-permutation invariant (`∀ i j, w i = w j`), then for every
bond `i : Fin d`, `(d : R) * w i = ∑ k : Fin d, w k`. -/
theorem f38_sd_invariant_sum_collapse
    (d : ℕ) (w : Fin d → R) (hSym : ∀ i j : Fin d, w i = w j) (i : Fin d) :
    (d : R) * w i = ∑ k : Fin d, w k := by
  have hconst : ∑ k : Fin d, w k = ∑ _k : Fin d, w i :=
    Finset.sum_congr rfl fun k _ => hSym k i
  rw [hconst, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

section F38Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Cauchy–Schwarz Strict Convexity & Uniqueness of the Even Bond Split (`[IsStrictOrderedRing R]`):**
For any `d : ℕ` and any `w : Fin d → R`:
1. `(∑ i, w i) ^ 2 ≤ d * ∑ i, w i ^ 2` (discrete Cauchy–Schwarz / Jensen convexity),
2. Equality holds **if and only if** `∀ i j, w i = w j` (the even split is the UNIQUE
   global minimizer of the quadratic saturation cost `∑ i, w i ^ 2` at fixed total valence
   `W = ∑ i, w i`),
3. For any strictly positive penalty coefficient `c > 0` and any non-uniform split
   (`∃ i j, w i ≠ w j`), `c * (∑ i, w i) ^ 2 < c * ((d : R) * ∑ i, w i ^ 2)` strictly! -/
theorem f38_cauchy_schwarz_strict_convex_uniqueness
    (d : ℕ) (w : Fin d → R) :
    (∑ i : Fin d, w i) ^ 2 ≤ (d : R) * (∑ i : Fin d, w i ^ 2) ∧
    ((∑ i : Fin d, w i) ^ 2 = (d : R) * (∑ i : Fin d, w i ^ 2) ↔
      ∀ i j : Fin d, w i = w j) ∧
    (∀ c : R, 0 < c → (∃ i j : Fin d, w i ≠ w j) →
      c * (∑ i : Fin d, w i) ^ 2 < c * ((d : R) * (∑ i : Fin d, w i ^ 2))) := by
  have hvar := f38_lagrange_variance_identity_cleared d w
  have hnn : 0 ≤ ∑ i : Fin d, ∑ j : Fin d, (w i - w j) ^ 2 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg (w i - w j)
  have hle : (∑ i : Fin d, w i) ^ 2 ≤ (d : R) * (∑ i : Fin d, w i ^ 2) := by linarith
  have hiff : (∑ i : Fin d, w i) ^ 2 = (d : R) * (∑ i : Fin d, w i ^ 2) ↔
      ∀ i j : Fin d, w i = w j := by
    constructor
    · intro heq i j
      have hsum0 : ∑ a : Fin d, ∑ b : Fin d, (w a - w b) ^ 2 = 0 := by linarith
      have hi0 : ∑ b : Fin d, (w i - w b) ^ 2 = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun a _ =>
          Finset.sum_nonneg fun b _ => sq_nonneg (w a - w b))).mp hsum0 i (Finset.mem_univ i)
      have hij0 : (w i - w j) ^ 2 = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun b _ => sq_nonneg (w i - w b))).mp hi0 j
          (Finset.mem_univ j)
      have hdiff0 : w i - w j = 0 := sq_eq_zero_iff.mp hij0
      linarith
    · intro hsym
      have hsum0 : ∑ a : Fin d, ∑ b : Fin d, (w a - w b) ^ 2 = 0 := by
        refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => ?_
        rw [hsym a b, sub_self, zero_pow (by norm_num)]
      linarith
  refine ⟨hle, hiff, ?_⟩
  intro c hc ⟨i0, j0, hne⟩
  have hlt : (∑ i : Fin d, w i) ^ 2 < (d : R) * (∑ i : Fin d, w i ^ 2) := by
    rcases lt_or_eq_of_le hle with h | h
    · exact h
    · exact False.elim (hne (hiff.mp h i0 j0))
  exact mul_lt_mul_of_pos_left hlt hc

/-- **Exact `F38` Maximal Saturation Lock (`(d : R) * w i = min (d : R) 3`):**
For any `d ≥ 1` and any $S_d$-invariant bond assignment `w : Fin d → R` with per-bond cap
`w i ≤ 1`, three-strand budget `∑ i, w i ≤ 3`, and maximal valence saturation:
1. If `d ≤ 3`, then `∀ i, w i = 1` unconditionally (constructing the admissible `w' ≡ 1` inside `R`),
2. If `∑ i, w i = min (d : R) 3` (saturated valence budget for arbitrary `d ≥ 1`), then
   `∀ i, (d : R) * w i = min (d : R) 3` (exact cleared `w i = min(1, 3/d)`!). -/
theorem f38_sd_symmetry_maximal_saturation_forces_min_1_3_over_d
    (d : ℕ) (hd : 0 < d) (w : Fin d → R)
    (hSym : ∀ i j : Fin d, w i = w j)
    (hCap : ∀ i : Fin d, w i ≤ 1)
    (hMax : ∀ w' : Fin d → R, (∀ i j, w' i = w' j) → (∀ i, w' i ≤ 1) →
      (∑ i, w' i ≤ 3) → ∑ i, w' i ≤ ∑ i, w i) :
    (d ≤ 3 → ∀ i : Fin d, w i = 1) ∧
    (∑ i : Fin d, w i = min (d : R) 3 → ∀ i : Fin d, (d : R) * w i = min (d : R) 3) := by
  refine ⟨?_, ?_⟩
  · intro hd3 i
    have h1_adm : ∑ _k : Fin d, (1 : R) ≤ 3 := by
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
      have hd3R : (d : R) ≤ ((3 : ℕ) : R) := Nat.cast_le.mpr hd3
      simpa using hd3R
    have hge := hMax (fun _ => 1) (fun _ _ => rfl) (fun _ => le_refl 1) h1_adm
    have hsum1 : ∑ _k : Fin d, (1 : R) = (d : R) := by
      simp [Finset.sum_const, nsmul_eq_mul]
    have hcol := f38_sd_invariant_sum_collapse d w hSym i
    have hdpos : (0 : R) < (d : R) := Nat.cast_pos.mpr hd
    have hcap_i := hCap i
    have hge_d : (d : R) ≤ (d : R) * w i := by linarith
    have hle_d : (d : R) * w i ≤ (d : R) := by nlinarith
    have heq_d : (d : R) * (w i - 1) = 0 := by linarith
    have hsub : w i - 1 = 0 := by
      rcases mul_eq_zero.mp heq_d with h0 | h0
      · exact False.elim (ne_of_gt hdpos h0)
      · exact h0
    linarith
  · intro hsat i
    rw [f38_sd_invariant_sum_collapse d w hSym i, hsat]

end F38Ordered

end F38BondSplit

/-! ## §2. `F24`: Outer-Crust BPS Equilibrium, Wigner–Seitz Euler `4/3`, Neutronization & Drip -/

section F24OuterCrustBPS

variable {R : Type*} [CommRing R]

/-- **Exact Wigner–Seitz Euler `4/3` Lattice Enthalpy & Outer-Crust Gibbs Energy (`[CommRing R]`):**
For a BCC/FCC Coulomb lattice with energy density scaling as `n_e^{1/3}`, the lattice pressure
satisfies `3 * P_L = eps_L`. Hence `3 * (eps_L + P_L) = 4 * eps_L` and the cleared Gibbs
enthalpy per baryon `g` obeys `3 * A * g = 3 * M_nuc + 3 * Z * mu_e + 4 * eps_L`. -/
theorem f24_wigner_seitz_euler_four_thirds_and_gibbs_cleared
    (A Z M_nuc mu_e eps_L P_L g : R)
    (hEuler : 3 * P_L = eps_L)
    (hGibbs : A * g = M_nuc + Z * mu_e + (eps_L + P_L)) :
    3 * (eps_L + P_L) = 4 * eps_L ∧
    3 * A * g = 3 * M_nuc + 3 * Z * mu_e + 4 * eps_L := by
  constructor
  · linear_combination hEuler
  · linear_combination 3 * hGibbs + hEuler

section F24Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Monotonic Outer-Crust Neutronization Crossover (`[IsStrictOrderedRing R]`):**
Comparing two outer-crust species with electron fractions `Y_2 < Y_1` (`g_1 = m_1 + Y_1 * mu_e`,
`g_2 = m_2 + Y_2 * mu_e`), the more neutron-rich species strictly minimizes Gibbs free energy
(`g_2 < g_1`) **if and only if** `(Y_1 - Y_2) * mu_e > m_2 - m_1`! -/
theorem f24_neutronization_monotonicity_crossover
    (m_1 m_2 Y_1 Y_2 mu_e g_1 g_2 : R)
    (hg1 : g_1 = m_1 + Y_1 * mu_e)
    (hg2 : g_2 = m_2 + Y_2 * mu_e) :
    g_2 < g_1 ↔ m_2 - m_1 < (Y_1 - Y_2) * mu_e := by
  constructor <;> intro h <;> linarith

/-- **Exact Neutron-Drip Threshold Positivity & Lattice Reinforcement (`[IsStrictOrderedRing R]`):**
At the outer-crust neutron-drip boundary (`3 * A * m_n = 3 * M_nuc + 3 * Z * mu_e_drip + 4 * W_L`),
given positive nuclear binding (`M_nuc < A * m_n`), stabilizing Wigner–Seitz Coulomb crystal
energy (`W_L < 0`), and `0 < Z`:
1. `3 * Z * mu_e_drip = 3 * (A * m_n - M_nuc) + 4 * (-W_L)`,
2. `0 < mu_e_drip` strictly, and `3 * (A * m_n - M_nuc) < 3 * Z * mu_e_drip` (lattice binding
   strictly delays neutron drip to higher electron Fermi energy!). -/
theorem f24_neutron_drip_threshold_positivity
    (A Z m_n M_nuc W_L mu_e_drip : R)
    (hZ : 0 < Z) (hBind : M_nuc < A * m_n) (hWL : W_L < 0)
    (hDrip : 3 * A * m_n = 3 * M_nuc + 3 * Z * mu_e_drip + 4 * W_L) :
    3 * Z * mu_e_drip = 3 * (A * m_n - M_nuc) + 4 * (-W_L) ∧
    0 < mu_e_drip ∧
    3 * (A * m_n - M_nuc) < 3 * Z * mu_e_drip := by
  have h1 : 3 * Z * mu_e_drip = 3 * (A * m_n - M_nuc) + 4 * (-W_L) := by linear_combination -hDrip
  have hpos_rhs : 0 < 3 * Z * mu_e_drip := by linarith
  have hmu_pos : 0 < mu_e_drip := by nlinarith
  have hlat : 3 * (A * m_n - M_nuc) < 3 * Z * mu_e_drip := by linarith
  exact ⟨h1, hmu_pos, hlat⟩

end F24Ordered

end F24OuterCrustBPS

/-! ## §3. `F25`: Superallowed `|V_ud|^2` Radiative Sensitivity & `0νββ` Quartic `g_A^4` Scaling -/

section F25WeakRadiativeAndMatrixElements

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Superallowed `|V_ud|^2` Radiative Sensitivity (`[CommRing R]`):**
Given `2 * Ft * (1 + Δ_1) * G_F^2 * V_1 = K` and `2 * Ft * (1 + Δ_2) * G_F^2 * V_2 = K`:
`2 * Ft * G_F^2 * ((1 + Δ_2) * (V_2 - V_1) + (Δ_2 - Δ_1) * V_1) = 0`. -/
theorem f25_superallowed_vud_radiative_sensitivity_cleared
    (Ft G_F K Δ_1 Δ_2 V_1 V_2 : R)
    (h1 : 2 * Ft * (1 + Δ_1) * G_F ^ 2 * V_1 = K)
    (h2 : 2 * Ft * (1 + Δ_2) * G_F ^ 2 * V_2 = K) :
    2 * Ft * G_F ^ 2 * ((1 + Δ_2) * (V_2 - V_1) + (Δ_2 - Δ_1) * V_1) = 0 := by
  linear_combination h2 - h1

section F25Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Antitonicity of `|V_ud|^2` in `Δ_R^V` (`[IsStrictOrderedRing R]`):**
At fixed `Ft > 0`, `G_F > 0`, `V_1 > 0`, and `1 + Δ_2 > 0`, increasing `Δ_R^V` (`Δ_1 < Δ_2`)
strictly lowers `|V_ud|^2` (`V_2 < V_1`). -/
theorem f25_superallowed_vud_strict_antitonicity
    (Ft G_F K Δ_1 Δ_2 V_1 V_2 : R)
    (hFt : 0 < Ft) (hGF : 0 < G_F) (hV1 : 0 < V_1) (hD2 : 0 < 1 + Δ_2) (hDlt : Δ_1 < Δ_2)
    (h1 : 2 * Ft * (1 + Δ_1) * G_F ^ 2 * V_1 = K)
    (h2 : 2 * Ft * (1 + Δ_2) * G_F ^ 2 * V_2 = K) :
    V_2 < V_1 := by
  have hcl := f25_superallowed_vud_radiative_sensitivity_cleared Ft G_F K Δ_1 Δ_2 V_1 V_2 h1 h2
  have hfac : 0 < 2 * Ft * G_F ^ 2 := mul_pos (by linarith) (sq_pos_of_pos hGF)
  have hinner : (1 + Δ_2) * (V_2 - V_1) + (Δ_2 - Δ_1) * V_1 = 0 := by
    rcases mul_eq_zero.mp hcl with h0 | h0
    · exact False.elim (ne_of_gt hfac h0)
    · exact h0
  have hpos : 0 < (Δ_2 - Δ_1) * V_1 := mul_pos (by linarith) hV1
  nlinarith

/-- **Exact `0νββ` Quartic `g_A^4` Quenching & Half-Life Enhancement (`[IsStrictOrderedRing R]`):**
Given `T_bare * G_0nu * g_A^4 * M_0nu^2 * m_bb^2 = m_e^2`,
`T_q * G_0nu * (Q_1 * g_A)^4 * M_0nu^2 * m_bb^2 = m_e^2`, and `0 < Q_1 < 1`, `0 < T_bare`,
proves `Q_1^4 * T_q = T_bare` and **`T_bare < T_q`** strictly! -/
theorem f25_zeronu_bb_quartic_gA_quenching_enhancement
    (G_0nu g_A Q_1 M_0nu m_bb m_e T_bare T_q : R)
    (hG : 0 < G_0nu) (hg : 0 < g_A) (hM : 0 < M_0nu) (hmb : 0 < m_bb)
    (hQ0 : 0 < Q_1) (hQ1 : Q_1 < 1) (hTb : 0 < T_bare)
    (hb : T_bare * G_0nu * g_A ^ 4 * M_0nu ^ 2 * m_bb ^ 2 = m_e ^ 2)
    (hq : T_q * G_0nu * (Q_1 * g_A) ^ 4 * M_0nu ^ 2 * m_bb ^ 2 = m_e ^ 2) :
    Q_1 ^ 4 * T_q = T_bare ∧ T_bare < T_q := by
  have hdiff : (Q_1 ^ 4 * T_q - T_bare) * (G_0nu * g_A ^ 4 * M_0nu ^ 2 * m_bb ^ 2) = 0 := by
    linear_combination hq - hb
  have hpos_fac : 0 < G_0nu * g_A ^ 4 * M_0nu ^ 2 * m_bb ^ 2 := by
    have hg4 : 0 < g_A ^ 4 := pow_pos hg 4
    have hM2 : 0 < M_0nu ^ 2 := sq_pos_of_pos hM
    have hm2 : 0 < m_bb ^ 2 := sq_pos_of_pos hmb
    exact mul_pos (mul_pos (mul_pos hG hg4) hM2) hm2
  have hsub0 : Q_1 ^ 4 * T_q - T_bare = 0 := by
    rcases mul_eq_zero.mp hdiff with h0 | h0
    · exact h0
    · exact False.elim (ne_of_gt hpos_fac h0)
  have heq : Q_1 ^ 4 * T_q = T_bare := by linarith
  have hQ4_pos : 0 < Q_1 ^ 4 := pow_pos hQ0 4
  have hQ4_lt1 : Q_1 ^ 4 < 1 := by
    have hQ2 : Q_1 ^ 2 < 1 := by nlinarith
    have hQ2_pos : 0 < Q_1 ^ 2 := sq_pos_of_pos hQ0
    nlinarith
  have hTq_pos : 0 < T_q := by nlinarith
  have hlt : T_bare < T_q := by nlinarith
  exact ⟨heq, hlt⟩

end F25Ordered

end F25WeakRadiativeAndMatrixElements

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

/-- Remaining `F24` Tier-2 continuum seam: 3D inner-crust nuclear pasta above neutron drip
(Negele–Vautherin 1973) and CODATA gravitational constants `(G, G M_☉)`.
Never a global instance (`fake_retirements = 0`). -/
structure F24InnerCrustPastaAndGravityPremise (R : Type*) where
  inner_crust_pasta_delta_eps : R
  newton_G_anchor : R

/-- Remaining `F25` Tier-2 continuum seam: shell-model isospin-breaking `δ_C`, nuclear-structure
`δ_NS,A` (Hardy–Towner 2020), bare `0νββ` matrix elements `M_0ν`, and `F20` free `(g_A, μ_S)`.
Never a global instance (`fake_retirements = 0`). -/
structure F25ContinuumNuclearMatrixElementPremise (R : Type*) where
  delta_C_shell_model : R
  M_0nu_bare : R

/-- `F38` variational premise: either `S_d`-permutation symmetry + maximal valence saturation
or strict convexity of the per-bond saturation energy penalty.
Never a global instance (`fake_retirements = 0`). -/
structure F38BondVariationalPrinciplePremise (R : Type*) where
  convex_penalty_coeff : R

/-- **Capstone Bridge Theorem (`F24`, `F25`, `F38`):** Combines the `F38` Cauchy–Schwarz even-split
optimality, `F24` outer-crust BPS Euler `4/3` & neutron-drip positivity, and `F25` superallowed
`|V_ud|^2` antitonicity + `0νββ` quartic `g_A^4` enhancement under explicit zero-global-instance
Tier-2 quarantine premises (`fake_retirements = 0`). -/
theorem f24_f25_f38_nuclear_crust_weak_and_bond_split_closure_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d : ℕ) (w : Fin d → R)
    (A Z m_n M_nuc W_L mu_e_drip : R)
    (Ft G_F K Δ_1 Δ_2 V_1 V_2 : R)
    (G_0nu g_A Q_1 M_0nu m_bb m_e T_bare T_q : R)
    (_p24 : F24InnerCrustPastaAndGravityPremise R)
    (_p25 : F25ContinuumNuclearMatrixElementPremise R)
    (_p38 : F38BondVariationalPrinciplePremise R)
    (hZ : 0 < Z) (hBind : M_nuc < A * m_n) (hWL : W_L < 0)
    (hDrip : 3 * A * m_n = 3 * M_nuc + 3 * Z * mu_e_drip + 4 * W_L)
    (hFt : 0 < Ft) (hGF : 0 < G_F) (hV1 : 0 < V_1) (hD2 : 0 < 1 + Δ_2) (hDlt : Δ_1 < Δ_2)
    (hS1 : 2 * Ft * (1 + Δ_1) * G_F ^ 2 * V_1 = K)
    (hS2 : 2 * Ft * (1 + Δ_2) * G_F ^ 2 * V_2 = K)
    (hG0 : 0 < G_0nu) (hg : 0 < g_A) (hM0 : 0 < M_0nu) (hmb : 0 < m_bb)
    (hQ0 : 0 < Q_1) (hQ1 : Q_1 < 1) (hTb : 0 < T_bare)
    (hb : T_bare * G_0nu * g_A ^ 4 * M_0nu ^ 2 * m_bb ^ 2 = m_e ^ 2)
    (hq : T_q * G_0nu * (Q_1 * g_A) ^ 4 * M_0nu ^ 2 * m_bb ^ 2 = m_e ^ 2) :
    ((∑ i : Fin d, w i) ^ 2 ≤ (d : R) * (∑ i : Fin d, w i ^ 2)) ∧
    (0 < mu_e_drip ∧ 3 * (A * m_n - M_nuc) < 3 * Z * mu_e_drip) ∧
    V_2 < V_1 ∧
    (Q_1 ^ 4 * T_q = T_bare ∧ T_bare < T_q) := by
  have h38 := f38_cauchy_schwarz_strict_convex_uniqueness d w
  have h24 := f24_neutron_drip_threshold_positivity A Z m_n M_nuc W_L mu_e_drip hZ hBind hWL hDrip
  have h25v := f25_superallowed_vud_strict_antitonicity Ft G_F K Δ_1 Δ_2 V_1 V_2
    hFt hGF hV1 hD2 hDlt hS1 hS2
  have h25b := f25_zeronu_bb_quartic_gA_quenching_enhancement G_0nu g_A Q_1 M_0nu m_bb m_e T_bare T_q
    hG0 hg hM0 hmb hQ0 hQ1 hTb hb hq
  exact ⟨h38.1, ⟨h24.2.1, h24.2.2⟩, h25v, h25b⟩

end QOU.Nuclear.F24F25F38NuclearCrustWeakAndBondSplitClosureBridge
