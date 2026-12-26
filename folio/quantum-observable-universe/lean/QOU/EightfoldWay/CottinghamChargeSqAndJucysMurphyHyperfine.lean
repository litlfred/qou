/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Light-Quark Cottingham Charge-Square Asymmetry (`4-B`) and `H_3(R, q)` Jucys–Murphy Heavy-Meson Hyperfine Spectrum (`4-C`)

Self-contained Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice tactics,
`0` division-ring imports, `0` analytic continuum imports, `0` empirical literals) formalization of
the two algebraic pillars of Standard Model Wall 4 (`Closes #15331`) under the strict three-anchor
discipline `(Cal_e, Cal_q, Cal_pi)`:

1. **§1. Sub-Wall `4-B` — Three-Quark Charge-Square Polarization, One-Body vs Two-Body Nucleon
   Asymmetry, Cottingham Electromagnetic vs Chiral Strong-Isospin Sign Separation, and Cleared
   Cottingham–Kaplan–Manohar Identities:**
   - Separates the cleared-`9` three-quark one-body self-energy charge sum
     `S_1(q_1, q_2, q_3) = ∑_i (3 Q_i)²` from the cleared-`9` two-body pairwise electrostatic sum
     `S_2(q_1, q_2, q_3) = ∑_{i < j} (3 Q_i)(3 Q_j)` and proves the exact polarization identity
     `(∑_i 3 Q_i)² = ∑_i (3 Q_i)² + 2 ∑_{i < j} (3 Q_i)(3 Q_j)`.
   - Evaluates both invariants on the proton word `uud` (`3 Q_u = +2, 3 Q_d = -1`, total `(9, 9, 0)`)
     and neutron word `udd` (total `(0, 6, -3)`), proving that **both** the one-body Cottingham
     quark self-energy shift (`6 - 9 = -3 < 0`, cleared `-1/3`) and the two-body pairwise Coulomb
     shift (`-3 - 0 = -3 < 0`, cleared `-1/3`) are strictly negative on `(n - p)` (`ΔE_EM(n - p) < 0`,
     pushing the proton heavier than the neutron electromagnetically).
   - Contrasts `ΔE_EM(n - p) < 0` with the chiral `B_3` / `H_3(R, q)` strong-isospin crossing
     asymmetry (`0 < q - q⁻¹` on every spacetime patch where the locally varying substrate field
     satisfies `q(x) > 1`, with `q_0` serving solely as our local ambient patch benchmark), proving
     over `[IsStrictOrderedRing R]` that `Δm_{np} = (m_d - m_u)_strong + ΔE_EM > 0` with `ΔE_EM < 0`
     forces `(m_d - m_u)_strong = Δm_{np} + |ΔE_EM| > Δm_{np} > 0` and `(m_d - m_u)_strong > |ΔE_EM| > 0`.
   - Derives the cleared ring-level Cottingham + Gell-Mann–Oakes–Renner / Kaplan–Manohar bridge
     linking `(m_d - m_u)` and `m_u / m_d` (`2 m_d = S_{ud} + Δ_{du}`, `2 m_u = S_{ud} - Δ_{du}`,
     `(S_{ud} + Δ_{du}) m_u = (S_{ud} - Δ_{du}) m_d`, `4 Q_KM² (m_d - m_u) = (S² - 1)(m_u + m_d)`),
     and isolates the zero-instance premise carrier `CottinghamIntraNucleonScale4BPremise`
     (`selected = "none"`, `fitted_parameters = 0`).

2. **§2. Sub-Wall `4-C` — Universal Braid Commutativity `[J_2, J_3] = 0`, Explicit 6-Basis
   Iwahori–Hecke Algebra `H_3(R, q)`, Kazhdan–Lusztig Young-Content Spectrum, and Heavy-Meson
   Spin-Hyperfine Separation:**
   - Proves over **any** `[Monoid M]` satisfying the 3-strand Artin braid relation
     `T_1 * T_2 * T_1 = T_2 * T_1 * T_2` that the multiplicative Jucys–Murphy elements
     `J_2 = T_1²` and `J_3 = T_2 T_1² T_2` commute identically (`J_2 * J_3 = J_3 * J_2`) purely
     from associativity and the braid relation.
   - Constructs the explicit 6-basis Iwahori–Hecke algebra `H_3(R, q)` (`H3Elem R`) over any
     `[CommRing R]`, proves full associativity, Hecke skein relations `(T_i - q)(T_i + q⁻¹) = 0`,
     Artin braid relation `T_1 T_2 T_1 = T_2 T_1 T_2`, undeformed `S_3` additive Jucys–Murphy
     reductions `J_2 - 1 = (q - q⁻¹) T_1` and `J_3 - 1 = (q - q⁻¹)(T_2 + T_{121})`, `[J_2, J_3] = 0`,
     and centrality of both `J_2 + J_3` and `J_2 * J_3` across the entire 6-dimensional algebra.
   - Constructs explicit unital algebra homomorphisms onto all three `H_3(R, q)` irreducible
     representations — `(3)` (`1D` symmetric, `T_i ↦ q`), `(1,1,1)` (`1D` alternating, `T_i ↦ -q⁻¹`),
     and `(2,1)` (`2D` mixed-symmetry hook via denominator-free Kazhdan–Lusztig `W`-graph operators
     on `R × R`) — proving exact Young-content eigenvalues `(q², q⁴)` on `(3)`, `(q⁻², q⁻⁴)` on
     `(1,1,1)`, and simultaneous eigenvectors `v_+ = (q + q⁻¹, 1)` (`(q², q⁻²)`) and `v_- = (0, 1)`
     (`(q⁻², q²)`) on `(2,1)` with `J_2 + J_3 = (q² + q⁻²) · I_2` and `J_2 J_3 = I_2`.
   - Proves strict ordering of the two-strand `J_2` channel eigenvalues `q²` (three-dimensional channel)
     and `q⁻²` (one-dimensional channel), an isospin gap on the weak doublet, across every
     patch `q(x) > 1`, derives the cleared heavy-quark hyperfine cross-ratio identity cancelling the
     common eigenvalue gap `(q² - q⁻²)`, and isolates the
     zero-instance premise carrier `HeavyMesonJucysMurphyHyperfine4CPremise`
     (`selected = "none"`, `fitted_parameters = 0`).

-- Ref: [cottingham1963] W. N. Cottingham, Ann. Phys. 25 (1963) 424
-- Ref: [derujula-georgi-glashow1975] A. De Rujula, H. Georgi, and S. L. Glashow, Phys. Rev. D 12 (1975) 147
-- Ref: [jucys1974] A. A.-A. Jucys, Reports on Mathematical Physics 5 (1974) 107
-- Ref: [dipper-james1986] R. Dipper and G. D. James, Proc. London Math. Soc. (3) 52 (1986) 20
-- Ref: [murphy1992] G. E. Murphy, J. Algebra 152 (1992) 492
-- Ref: [gasser-leutwyler1982] J. Gasser and H. Leutwyler, Phys. Rept. 87 (1982) 77
-- Ref: [borsanyi-bmw2015] Sz. Borsanyi et al. (BMW Collaboration), Science 347 (2015) 1452
-/

namespace QOU.EightfoldWay.CottinghamChargeSqAndJucysMurphyHyperfine

/-- Constructive ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul_le : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul_le
    exact not_lt_of_ge hmul_le hab

/-! ## §1. Sub-Wall `4-B`: One-Body vs Two-Body Charge-Square Asymmetry & Cottingham Sign Opposition -/

section SubWall4BCottinghamChargeAsymmetry

/-- Cleared `3×` electric charge of an up-type quark (`3 Q_u = +2`). -/
def clearedThreeQu (R : Type*) [CommRing R] : R := 2

/-- Cleared `3×` electric charge of a down-type quark (`3 Q_d = -1`). -/
def clearedThreeQd (R : Type*) [CommRing R] : R := -1

/-- Cleared `9×` one-body quark charge-square sum `∑_{i=1}^3 (3 Q_i)² = q₁² + q₂² + q₃²`. -/
def oneBodyChargeSq9 {R : Type*} [CommRing R] (q1 q2 q3 : R) : R :=
  q1 ^ 2 + q2 ^ 2 + q3 ^ 2

/-- Cleared `9×` two-body pairwise Coulomb product sum `∑_{1 ≤ i < j ≤ 3} (3 Q_i)(3 Q_j)`. -/
def twoBodyCoulombPair9 {R : Type*} [CommRing R] (q1 q2 q3 : R) : R :=
  q1 * q2 + q1 * q3 + q2 * q3

/-- Cleared `9×` squared total baryon charge `(∑_{i=1}^3 3 Q_i)²`. -/
def totalChargeSq9 {R : Type*} [CommRing R] (q1 q2 q3 : R) : R :=
  (q1 + q2 + q3) ^ 2

/-- Cleared `9×` intra-baryon electromagnetic mass-shift functional combining one-body quark
self-energy (`k₁ ≥ 0`) and two-body pairwise electrostatic repulsion (`k₂ ≥ 0`). -/
def cleared9EmBaryonShift {R : Type*} [CommRing R] (k1 k2 q1 q2 q3 : R) : R :=
  k1 * oneBodyChargeSq9 q1 q2 q3 + k2 * twoBodyCoulombPair9 q1 q2 q3

/-- **Exact Three-Body Charge Polarization Identity (`Sub-Wall 4-B`):**
Over any `[CommRing R]`, `(∑_i 3 Q_i)² = ∑_i (3 Q_i)² + 2 ∑_{i < j} (3 Q_i)(3 Q_j)`. -/
theorem three_body_charge_polarization_identity {R : Type*} [CommRing R] (q1 q2 q3 : R) :
    totalChargeSq9 q1 q2 q3 = oneBodyChargeSq9 q1 q2 q3 + 2 * twoBodyCoulombPair9 q1 q2 q3 := by
  unfold totalChargeSq9 oneBodyChargeSq9 twoBodyCoulombPair9
  ring

/-- **Proton (`uud`) vs Neutron (`udd`) One-Body and Two-Body Charge-Square Decomposition:**
In any `[CommRing R]`, evaluating at `(3 Q_u, 3 Q_d) = (2, -1)` yields:
- Proton `uud`: one-body `4 + 4 + 1 = 9`, two-body `4 - 2 - 2 = 0`, total square `9 = 9 + 2 · 0`;
- Neutron `udd`: one-body `4 + 1 + 1 = 6`, two-body `-2 - 2 + 1 = -3`, total square `0 = 6 + 2(-3)`;
- Both cleared `9×` `(n - p)` differences equal `-3` (`Δ_1body(n - p) = -1/3` and
  `Δ_2body(n - p) = -1/3`). -/
theorem proton_neutron_charge_sq_one_body_and_two_body_asymmetry {R : Type*} [CommRing R] :
    let qu := clearedThreeQu R
    let qd := clearedThreeQd R
    oneBodyChargeSq9 qu qu qd = 9 ∧
      oneBodyChargeSq9 qu qd qd = 6 ∧
      oneBodyChargeSq9 qu qd qd - oneBodyChargeSq9 qu qu qd = -3 ∧
      twoBodyCoulombPair9 qu qu qd = 0 ∧
      twoBodyCoulombPair9 qu qd qd = -3 ∧
      twoBodyCoulombPair9 qu qd qd - twoBodyCoulombPair9 qu qu qd = -3 ∧
      totalChargeSq9 qu qu qd = 9 ∧
      totalChargeSq9 qu qd qd = 0 := by
  simp only [clearedThreeQu, clearedThreeQd, oneBodyChargeSq9, twoBodyCoulombPair9, totalChargeSq9]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Strict Negativity of the Cottingham Electromagnetic `(n - p)` Shift:**
For any non-negative one-body Cottingham self-energy kernel `0 ≤ k₁` and two-body electrostatic
Coulomb kernel `0 ≤ k₂` with `0 < k₁ + k₂`, the cleared-`9` electromagnetic `(n - p)` shift equals
`-3 (k₁ + k₂) < 0` — tending unconditionally to make the proton heavier than the neutron. -/
theorem cottingham_em_shift_strictly_negative_on_neutron_minus_proton
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k1 k2 : R) (hk_pos : 0 < k1 + k2) :
    let qu := clearedThreeQu R
    let qd := clearedThreeQd R
    cleared9EmBaryonShift k1 k2 qu qd qd - cleared9EmBaryonShift k1 k2 qu qu qd =
        -3 * (k1 + k2) ∧
      cleared9EmBaryonShift k1 k2 qu qd qd - cleared9EmBaryonShift k1 k2 qu qu qd < 0 := by
  have hdiff :
      cleared9EmBaryonShift k1 k2 (clearedThreeQu R) (clearedThreeQd R) (clearedThreeQd R) -
        cleared9EmBaryonShift k1 k2 (clearedThreeQu R) (clearedThreeQu R) (clearedThreeQd R) =
      -3 * (k1 + k2) := by
    simp only [cleared9EmBaryonShift, clearedThreeQu, clearedThreeQd,
      oneBodyChargeSq9, twoBodyCoulombPair9]
    ring
  refine ⟨hdiff, ?_⟩
  rw [hdiff]
  linarith

/-- **Chiral Crossing Asymmetry vs Cottingham Sign Opposition (`Sub-Wall 4-B`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. On every spacetime patch where the locally varying substrate parameter satisfies `1 < q` and
   `q * q_inv = 1`, the chiral crossing gap `q - q_inv` and `q² - q_inv²` are strictly positive,
   so any positive strong-isospin crossing susceptibility `0 < chi_strong` produces
   `0 < chi_strong * (q - q_inv)` (`m_d > m_u` on every patch `q(x) > 1`).
2. In the Cottingham decomposition `dm_np = dm_strong + dE_em`, observing `0 < dm_np` alongside
   `dE_em < 0` forces `0 < -dE_em`, `dm_np < dm_strong`, and `-dE_em < dm_strong`
   (`(m_d - m_u)_strong > |ΔE_EM| > 0`). -/
theorem cottingham_strong_isospin_sign_opposition_and_chiral_crossing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv : R} (hq : q * q_inv = 1) (hq_gt1 : 1 < q)
    {chi_strong : R} (hchi : 0 < chi_strong)
    {dm_np dm_strong dE_em : R} (h_cott : dm_np = dm_strong + dE_em)
    (h_np_pos : 0 < dm_np) (h_em_neg : dE_em < 0) :
    0 < q - q_inv ∧
      0 < q ^ 2 - q_inv ^ 2 ∧
      0 < chi_strong * (q - q_inv) ∧
      0 < -dE_em ∧
      dm_np < dm_strong ∧
      -dE_em < dm_strong ∧
      dm_strong = dm_np + (-dE_em) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < q_inv := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hqi_lt1 : q_inv < 1 := by
    have hs : q * (1 - q_inv) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hs]; linarith))
  have hgap : 0 < q - q_inv := by linarith
  have hgap2 : 0 < q ^ 2 - q_inv ^ 2 := by
    have hfac : q ^ 2 - q_inv ^ 2 = (q - q_inv) * (q + q_inv) := by ring
    rw [hfac]
    exact mul_pos hgap (add_pos hq_pos hqi_pos)
  refine ⟨hgap, hgap2, mul_pos hchi hgap, by linarith, by linarith, by linarith, by linarith⟩

/-- **Cleared Cottingham + Kaplan–Manohar Light-Quark Ratio Bridge (`Sub-Wall 4-B`):**
Linking the chiral quark sum `S_ud = m_u + m_d` and Cottingham strong-isospin difference
`delta_du = m_d - m_u` to the cleared Kaplan–Manohar ellipse `4 Q_KM² (m_d² - m_u²) = 4 m_s² - S_ud²`:
1. `2 m_d = S_ud + delta_du`, `2 m_u = S_ud - delta_du`, and `(S_ud + delta_du) m_u = (S_ud - delta_du) m_d`;
2. `m_d² - m_u² = S_ud * delta_du`, linearizing the Kaplan–Manohar numerator in `delta_du`;
3. Under the strange-to-average ratio `2 m_s = S_rat * S_ud`, `S_ud` factors out identically to give
   `4 Q_KM² * S_ud * delta_du - (4 m_s² - S_ud²) = S_ud * (4 Q_KM² * delta_du - (S_rat² - 1) * S_ud)`,
   and `4 Q_KM² * delta_du = (S_rat² - 1) * S_ud` implies the division-free ratio identity
   `(4 Q_KM² + S_rat² - 1) * m_u = (4 Q_KM² - S_rat² + 1) * m_d`;
4. Over `[LinearOrder R] [IsStrictOrderedRing R]`, `0 < delta_du`, `0 < Q_sq`, `1 < S_rat²`, and
   `S_rat² < 4 Q_sq + 1` together with `4 Q_sq * delta_du = (S_rat² - 1) * S_ud` force
   `0 < S_ud`, `0 < m_u`, and `m_u < m_d`. -/
theorem cleared_cottingham_kaplan_manohar_ratio_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_u m_d m_s S_ud delta_du Q_sq S_rat : R)
    (hS : S_ud = m_u + m_d) (hD : delta_du = m_d - m_u) :
    (2 * m_d = S_ud + delta_du ∧
      2 * m_u = S_ud - delta_du ∧
      (S_ud + delta_du) * m_u = (S_ud - delta_du) * m_d ∧
      m_d ^ 2 - m_u ^ 2 = S_ud * delta_du) ∧
    (2 * m_s = S_rat * S_ud →
      4 * Q_sq * (m_d ^ 2 - m_u ^ 2) - (4 * m_s ^ 2 - S_ud ^ 2) =
        S_ud * (4 * Q_sq * delta_du - (S_rat ^ 2 - 1) * S_ud)) ∧
    (4 * Q_sq * delta_du = (S_rat ^ 2 - 1) * S_ud →
      (4 * Q_sq + S_rat ^ 2 - 1) * m_u = (4 * Q_sq - S_rat ^ 2 + 1) * m_d) ∧
    (4 * Q_sq * delta_du = (S_rat ^ 2 - 1) * S_ud →
      0 < delta_du → 0 < Q_sq → 1 < S_rat ^ 2 → S_rat ^ 2 < 4 * Q_sq + 1 →
      0 < S_ud ∧ 0 < m_u ∧ m_u < m_d) := by
  subst hS hD
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨by ring, by ring, by ring, by ring⟩
  · intro h_ms
    have h4ms : 4 * m_s ^ 2 = (2 * m_s) ^ 2 := by ring
    rw [h4ms, h_ms]
    ring
  · intro h_lin
    linear_combination -h_lin
  · intro h_lin h_dpos hQ_pos hS_gt1 hS_upper
    have h4Q_pos : 0 < 4 * Q_sq := by linarith
    have h_lhs_pos : 0 < 4 * Q_sq * (m_d - m_u) := mul_pos h4Q_pos h_dpos
    have h_rhs_pos : 0 < (S_rat ^ 2 - 1) * (m_u + m_d) := by
      rw [← h_lin]
      exact h_lhs_pos
    have hSud_pos : 0 < m_u + m_d :=
      pos_of_pos_mul_pos (by linarith) h_rhs_pos
    have h_2mu_scaled :
        (4 * Q_sq) * (2 * m_u) = (4 * Q_sq - S_rat ^ 2 + 1) * (m_u + m_d) := by
      linear_combination -h_lin
    have h_prod_pos : 0 < (4 * Q_sq) * (2 * m_u) := by
      rw [h_2mu_scaled]
      exact mul_pos (by linarith) hSud_pos
    have h_2mu_pos : 0 < 2 * m_u := pos_of_pos_mul_pos h4Q_pos h_prod_pos
    have h2_pos : (0 : R) < 2 := by norm_num
    have hmu_pos : 0 < m_u := pos_of_pos_mul_pos h2_pos h_2mu_pos
    have hmu_lt_md : m_u < m_d := by linarith
    exact ⟨hSud_pos, hmu_pos, hmu_lt_md⟩

/-- Zero-instance open premise carrier isolating the un-derived Cottingham dispersive loop integral
`ΔE_EM(n - p)` and nucleon isospin scalar/tensor scale `Z_N = (m_n - m_p)_strong / (m_d - m_u)`
from `(Cal_e, Cal_q, Cal_pi)` (`Sub-Wall 4-B`, `selected = "none"`, `fitted_parameters = 0`). -/
class CottinghamIntraNucleonScale4BPremise (R : Type*) [CommRing R] where
  derivedCottinghamEmShiftMeV : R
  derivedNucleonScalarChargeZn : R

end SubWall4BCottinghamChargeAsymmetry

/-! ## §2. Sub-Wall `4-C`: Commuting `H_3(R, q)` Jucys–Murphy Elements & Heavy-Meson Hyperfine Spectrum -/

section SubWall4CJucysMurphyHyperfine

/-- **Universal Monoid Braid Commutativity `[J_2, J_3] = 0` (`Sub-Wall 4-C`):**
In **any** `[Monoid M]` whose generators `T₁, T₂` satisfy the 3-strand Artin braid relation
`T₁ T₂ T₁ = T₂ T₁ T₂`, the multiplicative Jucys–Murphy elements `J₂ = T₁²` and
`J₃ = T₂ T₁² T₂` commute identically (`J₂ J₃ = J₃ J₂`), prior to imposing any quadratic skein law. -/
theorem braid_jucys_murphy_commute {M : Type*} [Monoid M] {T1 T2 : M}
    (hB : T1 * T2 * T1 = T2 * T1 * T2) :
    (T1 * T1) * (T2 * (T1 * T1) * T2) = (T2 * (T1 * T1) * T2) * (T1 * T1) := by
  have hSwap : (T1 * T2 * T1) * (T2 * T1 * T2) = (T2 * T1 * T2) * (T1 * T2 * T1) := by
    rw [hB]
  calc
    (T1 * T1) * (T2 * (T1 * T1) * T2)
        = ((T1 * (T1 * T2 * T1)) * T1) * T2 := by simp only [mul_assoc]
    _ = ((T1 * (T2 * T1 * T2)) * T1) * T2 := by rw [hB]
    _ = (T1 * T2 * T1) * (T2 * T1 * T2) := by simp only [mul_assoc]
    _ = (T2 * T1 * T2) * (T1 * T2 * T1) := hSwap
    _ = ((T2 * T1) * (T2 * T1 * T2)) * T1 := by simp only [mul_assoc]
    _ = ((T2 * T1) * (T1 * T2 * T1)) * T1 := by rw [← hB]
    _ = (T2 * (T1 * T1) * T2) * (T1 * T1) := by simp only [mul_assoc]

/-- Explicit 6-basis element `c₀ · 1 + c₁ · T₁ + c₂ · T₂ + c₁₂ · T₁T₂ + c₂₁ · T₂T₁ + c₁₂₁ · T₁T₂T₁`
of the 3-strand Iwahori–Hecke algebra `H_3(R, q)` with skein parameter `h = q - q⁻¹`
(`T_i² = h T_i + 1`). -/
@[ext]
structure H3Elem (R : Type*) where
  c0 : R
  c1 : R
  c2 : R
  c12 : R
  c21 : R
  c121 : R
  deriving DecidableEq

namespace H3Elem

/-- Additive zero of `H_3(R, q)`. -/
def zero {R : Type*} [CommRing R] : H3Elem R := ⟨0, 0, 0, 0, 0, 0⟩

/-- Multiplicative identity `1 = J_1` of `H_3(R, q)`. -/
def one {R : Type*} [CommRing R] : H3Elem R := ⟨1, 0, 0, 0, 0, 0⟩

/-- First Hecke generator `T_1`. -/
def t1 {R : Type*} [CommRing R] : H3Elem R := ⟨0, 1, 0, 0, 0, 0⟩

/-- Second Hecke generator `T_2`. -/
def t2 {R : Type*} [CommRing R] : H3Elem R := ⟨0, 0, 1, 0, 0, 0⟩

/-- Basis element `T_1 T_2`. -/
def t12 {R : Type*} [CommRing R] : H3Elem R := ⟨0, 0, 0, 1, 0, 0⟩

/-- Basis element `T_2 T_1`. -/
def t21 {R : Type*} [CommRing R] : H3Elem R := ⟨0, 0, 0, 0, 1, 0⟩

/-- Longest-word basis element `T_{w_0} = T_1 T_2 T_1 = T_2 T_1 T_2`. -/
def t121 {R : Type*} [CommRing R] : H3Elem R := ⟨0, 0, 0, 0, 0, 1⟩

/-- Addition on `H_3(R, q)`. -/
def add {R : Type*} [CommRing R] (a b : H3Elem R) : H3Elem R :=
  ⟨a.c0 + b.c0, a.c1 + b.c1, a.c2 + b.c2, a.c12 + b.c12, a.c21 + b.c21, a.c121 + b.c121⟩

/-- Subtraction on `H_3(R, q)`. -/
def sub {R : Type*} [CommRing R] (a b : H3Elem R) : H3Elem R :=
  ⟨a.c0 - b.c0, a.c1 - b.c1, a.c2 - b.c2, a.c12 - b.c12, a.c21 - b.c21, a.c121 - b.c121⟩

/-- Scalar multiplication on `H_3(R, q)`. -/
def smul {R : Type*} [CommRing R] (r : R) (a : H3Elem R) : H3Elem R :=
  ⟨r * a.c0, r * a.c1, r * a.c2, r * a.c12, r * a.c21, r * a.c121⟩

/-- Left multiplication by `T_1` under `T_1² = h T_1 + 1` and `T_1 T_2 T_1 = T_{121}`. -/
def mulT1Left {R : Type*} [CommRing R] (h : R) (b : H3Elem R) : H3Elem R :=
  ⟨b.c1, b.c0 + h * b.c1, b.c12, b.c2 + h * b.c12, b.c121, b.c21 + h * b.c121⟩

/-- Left multiplication by `T_2` under `T_2² = h T_2 + 1` and `T_2 T_1 T_2 = T_{121}`. -/
def mulT2Left {R : Type*} [CommRing R] (h : R) (b : H3Elem R) : H3Elem R :=
  ⟨b.c2, b.c21, b.c0 + h * b.c2, b.c121, b.c1 + h * b.c21, b.c12 + h * b.c121⟩

/-- Flat closed-form bilinear associative multiplication on `H_3(R, q)` with skein parameter
`h = q - q⁻¹` (avoiding nested `let`-tree blowup in kernel `whnf` reduction). -/
def mul {R : Type*} [CommRing R] (h : R) (a b : H3Elem R) : H3Elem R where
  c0 := a.c0 * b.c0 + a.c1 * b.c1 + a.c2 * b.c2 + a.c12 * b.c21 + a.c21 * b.c12 + a.c121 * b.c121
  c1 := a.c0 * b.c1 + a.c1 * b.c0 + a.c1 * b.c1 * h + a.c2 * b.c21 + a.c12 * b.c2 +
    a.c12 * b.c21 * h + a.c21 * b.c121 + a.c121 * b.c12 + a.c121 * b.c121 * h
  c2 := a.c0 * b.c2 + a.c1 * b.c12 + a.c2 * b.c0 + a.c2 * b.c2 * h + a.c12 * b.c121 +
    a.c21 * b.c1 + a.c21 * b.c12 * h + a.c121 * b.c21 + a.c121 * b.c121 * h
  c12 := a.c0 * b.c12 + a.c1 * b.c2 + a.c1 * b.c12 * h + a.c2 * b.c121 + a.c12 * b.c0 +
    a.c12 * b.c2 * h + a.c12 * b.c121 * h + a.c21 * b.c21 + a.c21 * b.c121 * h + a.c121 * b.c1 +
    a.c121 * b.c12 * h + a.c121 * b.c21 * h + a.c121 * b.c121 * h ^ 2
  c21 := a.c0 * b.c21 + a.c1 * b.c121 + a.c2 * b.c1 + a.c2 * b.c21 * h + a.c12 * b.c12 +
    a.c12 * b.c121 * h + a.c21 * b.c0 + a.c21 * b.c1 * h + a.c21 * b.c121 * h + a.c121 * b.c2 +
    a.c121 * b.c12 * h + a.c121 * b.c21 * h + a.c121 * b.c121 * h ^ 2
  c121 := a.c0 * b.c121 + a.c1 * b.c21 + a.c1 * b.c121 * h + a.c2 * b.c12 + a.c2 * b.c121 * h +
    a.c12 * b.c1 + a.c12 * b.c12 * h + a.c12 * b.c21 * h + a.c12 * b.c121 * h ^ 2 +
    a.c21 * b.c2 + a.c21 * b.c12 * h + a.c21 * b.c21 * h + a.c21 * b.c121 * h ^ 2 +
    a.c121 * b.c0 + a.c121 * b.c1 * h + a.c121 * b.c2 * h + a.c121 * b.c12 * h ^ 2 +
    a.c121 * b.c21 * h ^ 2 + a.c121 * b.c121 * h + a.c121 * b.c121 * h ^ 3

/-- Equivalence of flat `mul` with the left-multiplication generator expansion. -/
theorem mul_eq_generator_sum {R : Type*} [CommRing R] (h : R) (a b : H3Elem R) :
    mul h a b =
      let b1 := mulT1Left h b
      let b2 := mulT2Left h b
      let b12 := mulT1Left h b2
      let b21 := mulT2Left h b1
      let b121 := mulT1Left h b21
      add (smul a.c0 b)
        (add (smul a.c1 b1)
          (add (smul a.c2 b2)
            (add (smul a.c12 b12)
              (add (smul a.c21 b21) (smul a.c121 b121))))) := by
  ext <;> simp only [mul, mulT1Left, mulT2Left, add, smul] <;> ring

/-- First Jucys–Murphy element `J_1 = 1 ∈ H_3(R, q)`. -/
def j1 {R : Type*} [CommRing R] : H3Elem R := one

/-- Second multiplicative Jucys–Murphy element `J_2 = T_1² = 1 + h T_1 ∈ H_3(R, q)`. -/
def j2 {R : Type*} [CommRing R] (h : R) : H3Elem R := ⟨1, h, 0, 0, 0, 0⟩

/-- Third multiplicative Jucys–Murphy element `J_3 = T_2 T_1² T_2 = 1 + h T_2 + h T_{121} ∈ H_3(R, q)`. -/
def j3 {R : Type*} [CommRing R] (h : R) : H3Elem R := ⟨1, 0, h, 0, 0, h⟩

/-- `j2 h` is definitionally equal in `H_3(R, q)` to `T_1 * T_1` and `j3 h` to `T_2 * J_2 * T_2`. -/
theorem j2_and_j3_product_forms {R : Type*} [CommRing R] (h : R) :
    mul h t1 t1 = j2 h ∧ mul h (mul h t2 (j2 h)) t2 = j3 h := by
  constructor
  · ext <;> simp only [mul, t1, j2] <;> ring
  · ext <;> simp only [mul, t2, j2, j3] <;> ring

/-- **Associativity and Unitality of the 6-Basis Iwahori–Hecke Algebra `H_3(R, q)`:**
Holds identically over any `[CommRing R]` for every parameter `h ∈ R`. -/
theorem mul_assoc_and_unital {R : Type*} [CommRing R] (h : R) (a b c : H3Elem R) :
    mul h (mul h a b) c = mul h a (mul h b c) ∧
      mul h one a = a ∧
      mul h a one = a := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp only [mul] <;> ring
  · ext <;> simp only [mul, one] <;> ring
  · ext <;> simp only [mul, one] <;> ring

/-- **Hecke Quadratic Skein Relations and Artin Braid Relations in `H_3(R, q)`:**
For any `q, q_inv ∈ R` with `q * q_inv = 1`:
1. `(T_1 - q · 1)(T_1 + q_inv · 1) = 0` and `(T_2 - q · 1)(T_2 + q_inv · 1) = 0`;
2. `T_1 T_2 T_1 = T_{121}` and `T_2 T_1 T_2 = T_{121}`. -/
theorem hecke_quadratic_skein_and_braid_relations {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    mul (q - q_inv) (sub t1 (smul q one)) (add t1 (smul q_inv one)) = zero ∧
      mul (q - q_inv) (sub t2 (smul q one)) (add t2 (smul q_inv one)) = zero ∧
      mul (q - q_inv) (mul (q - q_inv) t1 t2) t1 = t121 ∧
      mul (q - q_inv) (mul (q - q_inv) t2 t1) t2 = t121 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp only [mul, t1, one, add, sub, smul, zero]
    · linear_combination -hq
    · ring
    · ring
    · ring
    · ring
    · ring
  · ext <;> simp only [mul, t2, one, add, sub, smul, zero]
    · linear_combination -hq
    · ring
    · ring
    · ring
    · ring
    · ring
  · ext <;> simp only [mul, t1, t2, t121] <;> ring
  · ext <;> simp only [mul, t1, t2, t121] <;> ring

/-- **Jucys–Murphy Undeformed `S_3` Transposition Expansions and Commutativity `[J_2, J_3] = 0`:**
For every skein parameter `h ∈ R` (in particular `h = q - q⁻¹`):
1. `J_2 - 1 = h · T_1` and `J_3 - 1 = h · (T_2 + T_{121})` (recovering the undeformed `S_3`
   additive Jucys–Murphy elements `X_2 = (12)` and `X_3 = (23) + (13)` at first order in `h`);
2. `J_2 * J_3 = J_3 * J_2` (`[J_2, J_3] = 0`) and `J_2 * J_3 = ⟨1, h, h, h², h², h + h³⟩`. -/
theorem jucys_murphy_undeformed_limits_and_commute {R : Type*} [CommRing R] (h : R) :
    sub (j2 h) one = smul h t1 ∧
      sub (j3 h) one = smul h (add t2 t121) ∧
      mul h (j2 h) (j3 h) = mul h (j3 h) (j2 h) ∧
      mul h (j2 h) (j3 h) = ⟨1, h, h, h ^ 2, h ^ 2, h + h ^ 3⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp only [j2, t1, one, sub, smul] <;> ring
  · ext <;> simp only [j3, t2, t121, one, add, sub, smul] <;> ring
  · ext <;> simp only [j2, j3, mul] <;> ring
  · ext <;> simp only [j2, j3, mul] <;> ring

/-- **Full Algebra Centrality of Elementary Symmetric Jucys–Murphy Polynomials in `H_3(R, q)`:**
For every skein parameter `h ∈ R` (in particular `h = q - q⁻¹`) and every `x ∈ H_3(R, q)`, both
`J_2 + J_3` and `J_2 * J_3` commute identically with `x`. -/
theorem jucys_murphy_sum_and_product_central {R : Type*} [CommRing R] (h : R) (x : H3Elem R) :
    mul h (add (j2 h) (j3 h)) x = mul h x (add (j2 h) (j3 h)) ∧
      mul h (mul h (j2 h) (j3 h)) x = mul h x (mul h (j2 h) (j3 h)) := by
  have hJP : mul h (j2 h) (j3 h) = ⟨1, h, h, h ^ 2, h ^ 2, h + h ^ 3⟩ :=
    (jucys_murphy_undeformed_limits_and_commute h).2.2.2
  refine ⟨?_, ?_⟩
  · ext <;> simp only [j2, j3, mul, add] <;> ring
  · rw [hJP]
    ext <;> simp only [mul] <;> ring

end H3Elem

/-- Coordinate-free `2 × 2` linear operator on `R × R` for the 2D mixed-symmetry hook
representation `(2, 1)` of `H_3(R, q)` (`0` array/grid imports, `0` denominators). -/
@[ext]
structure End2 (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R
  deriving DecidableEq

/-- Identity operator `I_2` on `R × R`. -/
def end2Id {R : Type*} [CommRing R] : End2 R := ⟨1, 0, 0, 1⟩

/-- Addition of `End2 R` operators. -/
def end2Add {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a21 + B.a21, A.a22 + B.a22⟩

/-- Scalar multiplication on `End2 R`. -/
def end2Smul {R : Type*} [CommRing R] (r : R) (A : End2 R) : End2 R :=
  ⟨r * A.a11, r * A.a12, r * A.a21, r * A.a22⟩

/-- Composition of `End2 R` operators. -/
def end2Mul {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21,
   A.a11 * B.a12 + A.a12 * B.a22,
   A.a21 * B.a11 + A.a22 * B.a21,
   A.a21 * B.a12 + A.a22 * B.a22⟩

/-- Action of `End2 R` on a 2-component vector `v ∈ R × R`. -/
def end2Act {R : Type*} [CommRing R] (A : End2 R) (v : R × R) : R × R :=
  (A.a11 * v.1 + A.a12 * v.2, A.a21 * v.1 + A.a22 * v.2)

/-- `1D` totally symmetric representation `λ = (3)` of `H_3(R, q)` (`T_i ↦ q`). -/
def repSym {R : Type*} [CommRing R] (q : R) (x : H3Elem R) : R :=
  x.c0 + x.c1 * q + x.c2 * q + x.c12 * q ^ 2 + x.c21 * q ^ 2 + x.c121 * q ^ 3

/-- `1D` totally alternating representation `λ = (1, 1, 1)` of `H_3(R, q)` (`T_i ↦ -q⁻¹`). -/
def repAlt {R : Type*} [CommRing R] (q_inv : R) (x : H3Elem R) : R :=
  x.c0 - x.c1 * q_inv - x.c2 * q_inv + x.c12 * q_inv ^ 2 + x.c21 * q_inv ^ 2 - x.c121 * q_inv ^ 3

/-- Denominator-free Kazhdan–Lusztig `W`-graph `2D` hook representation `λ = (2, 1)` of `H_3(R, q)`:
`T_1 ↦ ⟨q, 0, 1, -q⁻¹⟩`, `T_2 ↦ ⟨-q⁻¹, 1, 0, q⟩`. -/
def repHook {R : Type*} [CommRing R] (q q_inv : R) (x : H3Elem R) : End2 R :=
  let m1 : End2 R := ⟨1, 0, 0, 1⟩
  let mt1 : End2 R := ⟨q, 0, 1, -q_inv⟩
  let mt2 : End2 R := ⟨-q_inv, 1, 0, q⟩
  let mt12 : End2 R := ⟨-1, q, -q_inv, 0⟩
  let mt21 : End2 R := ⟨0, -q_inv, q, -1⟩
  let mt121 : End2 R := ⟨0, -1, -1, 0⟩
  end2Add (end2Smul x.c0 m1)
    (end2Add (end2Smul x.c1 mt1)
      (end2Add (end2Smul x.c2 mt2)
        (end2Add (end2Smul x.c12 mt12)
          (end2Add (end2Smul x.c21 mt21) (end2Smul x.c121 mt121)))))

theorem repSym_mulT1Left {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    (b : H3Elem R) :
    repSym q (H3Elem.mulT1Left (q - q_inv) b) = q * repSym q b := by
  simp only [repSym, H3Elem.mulT1Left]
  linear_combination (-b.c1 - b.c12 * q - b.c121 * q ^ 2) * hq

theorem repSym_mulT2Left {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    (b : H3Elem R) :
    repSym q (H3Elem.mulT2Left (q - q_inv) b) = q * repSym q b := by
  simp only [repSym, H3Elem.mulT2Left]
  linear_combination (-b.c2 - b.c21 * q - b.c121 * q ^ 2) * hq

theorem repAlt_mulT1Left {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    (b : H3Elem R) :
    repAlt q_inv (H3Elem.mulT1Left (q - q_inv) b) = (-q_inv) * repAlt q_inv b := by
  simp only [repAlt, H3Elem.mulT1Left]
  linear_combination (-b.c1 + b.c12 * q_inv - b.c121 * q_inv ^ 2) * hq

theorem repAlt_mulT2Left {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    (b : H3Elem R) :
    repAlt q_inv (H3Elem.mulT2Left (q - q_inv) b) = (-q_inv) * repAlt q_inv b := by
  simp only [repAlt, H3Elem.mulT2Left]
  linear_combination (-b.c2 + b.c21 * q_inv - b.c121 * q_inv ^ 2) * hq

theorem repHook_mulT1Left {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    (b : H3Elem R) :
    repHook q q_inv (H3Elem.mulT1Left (q - q_inv) b) =
      end2Mul ⟨q, 0, 1, -q_inv⟩ (repHook q q_inv b) := by
  ext <;> simp only [repHook, H3Elem.mulT1Left, end2Add, end2Smul, end2Mul]
  · linear_combination (-b.c1 + b.c2) * hq
  · linear_combination (-b.c12 + b.c21) * hq
  · linear_combination (-b.c12 + b.c21) * hq
  · linear_combination (-b.c1 + b.c2) * hq

theorem repHook_mulT2Left {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    (b : H3Elem R) :
    repHook q q_inv (H3Elem.mulT2Left (q - q_inv) b) =
      end2Mul ⟨-q_inv, 1, 0, q⟩ (repHook q q_inv b) := by
  ext <;> simp only [repHook, H3Elem.mulT2Left, end2Add, end2Smul, end2Mul]
  · linear_combination (b.c1 - b.c2) * hq
  · linear_combination (b.c12 - b.c21) * hq
  · linear_combination (b.c12 - b.c21) * hq
  · linear_combination (b.c1 - b.c2) * hq

/-- **Unital Algebra-Homomorphism Property of All Three `H_3(R, q)` Irreps `(3)`, `(1,1,1)`, `(2,1)`:**
Over any `[CommRing R]` with `q * q_inv = 1`, `repSym`, `repAlt`, and `repHook` preserve identity,
addition, and `H_3(R, q)` multiplication identically (`0` denominators). -/
theorem h3_irreps_are_unital_algebra_homomorphisms {R : Type*} [CommRing R]
    {q q_inv : R} (hq : q * q_inv = 1) (a b : H3Elem R) :
    let h := q - q_inv
    repSym q H3Elem.one = 1 ∧
      repSym q (H3Elem.mul h a b) = repSym q a * repSym q b ∧
      repAlt q_inv H3Elem.one = 1 ∧
      repAlt q_inv (H3Elem.mul h a b) = repAlt q_inv a * repAlt q_inv b ∧
      repHook q q_inv H3Elem.one = end2Id ∧
      repHook q q_inv (H3Elem.mul h a b) = end2Mul (repHook q q_inv a) (repHook q q_inv b) := by
  have hSymAdd : ∀ u v : H3Elem R, repSym q (H3Elem.add u v) = repSym q u + repSym q v := by
    intro u v; simp only [repSym, H3Elem.add]; ring
  have hSymSmul : ∀ (r : R) (u : H3Elem R), repSym q (H3Elem.smul r u) = r * repSym q u := by
    intro r u; simp only [repSym, H3Elem.smul]; ring
  have hAltAdd : ∀ u v : H3Elem R, repAlt q_inv (H3Elem.add u v) = repAlt q_inv u + repAlt q_inv v := by
    intro u v; simp only [repAlt, H3Elem.add]; ring
  have hAltSmul : ∀ (r : R) (u : H3Elem R), repAlt q_inv (H3Elem.smul r u) = r * repAlt q_inv u := by
    intro r u; simp only [repAlt, H3Elem.smul]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [repSym, H3Elem.one]
  · rw [H3Elem.mul_eq_generator_sum]
    simp only [hSymAdd, hSymSmul, repSym_mulT1Left hq, repSym_mulT2Left hq]
    simp only [repSym]
    ring
  · simp [repAlt, H3Elem.one]
  · rw [H3Elem.mul_eq_generator_sum]
    simp only [hAltAdd, hAltSmul, repAlt_mulT1Left hq, repAlt_mulT2Left hq]
    simp only [repAlt]
    ring
  · ext <;> simp [repHook, H3Elem.one, end2Id, end2Add, end2Smul]
  · ext <;> simp only [H3Elem.mul, repHook, end2Add, end2Smul, end2Mul]
    · linear_combination
        (-(a.c1 - a.c2) * (b.c1 - b.c2) + (a.c12 - a.c21) * (b.c12 - b.c21)) * hq
    · linear_combination
        (-(a.c1 - a.c2) * (b.c12 - b.c21) + (a.c12 - a.c21) * (b.c1 - b.c2)) * hq
    · linear_combination
        (-(a.c1 - a.c2) * (b.c12 - b.c21) + (a.c12 - a.c21) * (b.c1 - b.c2)) * hq
    · linear_combination
        (-(a.c1 - a.c2) * (b.c1 - b.c2) + (a.c12 - a.c21) * (b.c12 - b.c21)) * hq

/-- **Exact Young-Content Eigenvalue Spectrum of `(J_2, J_3)` Across `(3)`, `(1,1,1)`, `(2,1)`:**
Over any `[CommRing R]` with `q * q_inv = 1` and `h = q - q_inv`:
1. On `(3)` (`repSym`): `(J_2, J_3) ↦ (q², q⁴)`, `J_2 + J_3 ↦ q² + q⁴`, `J_2 J_3 ↦ q⁶`;
2. On `(1,1,1)` (`repAlt`): `(J_2, J_3) ↦ (q⁻², q⁻⁴)`, `J_2 + J_3 ↦ q⁻² + q⁻⁴`, `J_2 J_3 ↦ q⁻⁶`;
3. On `(2,1)` (`repHook`):
   - `J_2 ↦ ⟨q², 0, q - q⁻¹, q⁻²⟩` and `J_3 ↦ ⟨q⁻², 0, -(q - q⁻¹), q²⟩` (both lower-triangular!);
   - Central sum `J_2 + J_3 ↦ (q² + q⁻²) · I_2` and central product `J_2 J_3 ↦ I_2`;
   - Division-free simultaneous eigenvectors `v_+ = (q + q⁻¹, 1)` with eigenvalue pair `(q², q⁻²)`
     and `v_- = (0, 1)` with eigenvalue pair `(q⁻², q²)`. -/
theorem jucys_murphy_young_content_spectrum_all_irreps {R : Type*} [CommRing R]
    {q q_inv : R} (hq : q * q_inv = 1) :
    let h := q - q_inv
    let vPlus : R × R := (q + q_inv, 1)
    let vMinus : R × R := (0, 1)
    repSym q (H3Elem.j2 h) = q ^ 2 ∧
      repSym q (H3Elem.j3 h) = q ^ 4 ∧
      repSym q (H3Elem.add (H3Elem.j2 h) (H3Elem.j3 h)) = q ^ 2 + q ^ 4 ∧
      repSym q (H3Elem.mul h (H3Elem.j2 h) (H3Elem.j3 h)) = q ^ 6 ∧
      repAlt q_inv (H3Elem.j2 h) = q_inv ^ 2 ∧
      repAlt q_inv (H3Elem.j3 h) = q_inv ^ 4 ∧
      repAlt q_inv (H3Elem.add (H3Elem.j2 h) (H3Elem.j3 h)) = q_inv ^ 2 + q_inv ^ 4 ∧
      repAlt q_inv (H3Elem.mul h (H3Elem.j2 h) (H3Elem.j3 h)) = q_inv ^ 6 ∧
      repHook q q_inv (H3Elem.j2 h) = ⟨q ^ 2, 0, q - q_inv, q_inv ^ 2⟩ ∧
      repHook q q_inv (H3Elem.j3 h) = ⟨q_inv ^ 2, 0, -(q - q_inv), q ^ 2⟩ ∧
      repHook q q_inv (H3Elem.add (H3Elem.j2 h) (H3Elem.j3 h)) =
        end2Smul (q ^ 2 + q_inv ^ 2) end2Id ∧
      repHook q q_inv (H3Elem.mul h (H3Elem.j2 h) (H3Elem.j3 h)) = end2Id ∧
      end2Act (repHook q q_inv (H3Elem.j2 h)) vPlus = (q ^ 2 * vPlus.1, q ^ 2 * vPlus.2) ∧
      end2Act (repHook q q_inv (H3Elem.j3 h)) vPlus =
        (q_inv ^ 2 * vPlus.1, q_inv ^ 2 * vPlus.2) ∧
      end2Act (repHook q q_inv (H3Elem.j2 h)) vMinus =
        (q_inv ^ 2 * vMinus.1, q_inv ^ 2 * vMinus.2) ∧
      end2Act (repHook q q_inv (H3Elem.j3 h)) vMinus = (q ^ 2 * vMinus.1, q ^ 2 * vMinus.2) := by
  have hHom23 := h3_irreps_are_unital_algebra_homomorphisms hq (H3Elem.j2 (q - q_inv))
    (H3Elem.j3 (q - q_inv))
  have hSymJ2 : repSym q (H3Elem.j2 (q - q_inv)) = q ^ 2 := by
    simp only [repSym, H3Elem.j2]
    linear_combination -hq
  have hSymJ3 : repSym q (H3Elem.j3 (q - q_inv)) = q ^ 4 := by
    simp only [repSym, H3Elem.j3]
    linear_combination -(1 + q ^ 2) * hq
  have hAltJ2 : repAlt q_inv (H3Elem.j2 (q - q_inv)) = q_inv ^ 2 := by
    simp only [repAlt, H3Elem.j2]
    linear_combination -hq
  have hAltJ3 : repAlt q_inv (H3Elem.j3 (q - q_inv)) = q_inv ^ 4 := by
    simp only [repAlt, H3Elem.j3]
    linear_combination -(1 + q_inv ^ 2) * hq
  have hHookJ2 : repHook q q_inv (H3Elem.j2 (q - q_inv)) = ⟨q ^ 2, 0, q - q_inv, q_inv ^ 2⟩ := by
    ext <;> simp only [repHook, H3Elem.j2, end2Add, end2Smul]
    · linear_combination -hq
    · ring
    · ring
    · linear_combination -hq
  have hHookJ3 :
      repHook q q_inv (H3Elem.j3 (q - q_inv)) = ⟨q_inv ^ 2, 0, -(q - q_inv), q ^ 2⟩ := by
    ext <;> simp only [repHook, H3Elem.j3, end2Add, end2Smul]
    · linear_combination -hq
    · ring
    · ring
    · linear_combination -hq
  refine ⟨hSymJ2, hSymJ3, ?_, ?_, hAltJ2, hAltJ3, ?_, ?_, hHookJ2, hHookJ3, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have hAdd : repSym q (H3Elem.add (H3Elem.j2 (q - q_inv)) (H3Elem.j3 (q - q_inv))) =
        repSym q (H3Elem.j2 (q - q_inv)) + repSym q (H3Elem.j3 (q - q_inv)) := by
      simp only [repSym, H3Elem.add]; ring
    rw [hAdd, hSymJ2, hSymJ3]
  · rw [hHom23.2.1, hSymJ2, hSymJ3]; ring
  · have hAdd : repAlt q_inv (H3Elem.add (H3Elem.j2 (q - q_inv)) (H3Elem.j3 (q - q_inv))) =
        repAlt q_inv (H3Elem.j2 (q - q_inv)) + repAlt q_inv (H3Elem.j3 (q - q_inv)) := by
      simp only [repAlt, H3Elem.add]; ring
    rw [hAdd, hAltJ2, hAltJ3]
  · rw [hHom23.2.2.2.1, hAltJ2, hAltJ3]; ring
  · have hAdd : repHook q q_inv (H3Elem.add (H3Elem.j2 (q - q_inv)) (H3Elem.j3 (q - q_inv))) =
        end2Add (repHook q q_inv (H3Elem.j2 (q - q_inv)))
          (repHook q q_inv (H3Elem.j3 (q - q_inv))) := by
      ext <;> simp only [repHook, H3Elem.add, end2Add, end2Smul] <;> ring
    rw [hAdd, hHookJ2, hHookJ3]
    ext <;> simp only [end2Add, end2Smul, end2Id] <;> ring
  · rw [hHom23.2.2.2.2.2, hHookJ2, hHookJ3]
    have hq2 : q ^ 2 * q_inv ^ 2 = 1 := by linear_combination (q * q_inv + 1) * hq
    ext <;> simp only [end2Mul, end2Id]
    · linear_combination hq2
    · ring
    · ring
    · linear_combination hq2
  · rw [hHookJ2]; simp only [end2Act]; refine Prod.ext (by ring) (by ring)
  · rw [hHookJ3]; simp only [end2Act]; refine Prod.ext (by ring) (by ring)
  · rw [hHookJ2]; simp only [end2Act]; refine Prod.ext (by ring) (by ring)
  · rw [hHookJ3]; simp only [end2Act]; refine Prod.ext (by ring) (by ring)

/-- **Strict Ordering of the Two-Strand Channel Eigenvalues & Cleared Heavy-Quark
Hyperfine Cross-Ratio Identity (`Sub-Wall 4-C`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, on every spacetime patch with `1 < q`
and `q * q_inv = 1`:
1. The gap between the 2-strand `J_2` eigenvalues `q²` (three-dimensional channel of `V ⊗ V`) and `q⁻²`
   (one-dimensional channel) satisfies the relation below. On the weak doublet `V` it is an isospin gap;
   no spin factor on a quark strand is derived.
   `q² - q⁻² = (q - q⁻¹)(q + q⁻¹) > 0`;
2. The three `H_3(R, q)` central `J_2 + J_3` eigenvalues satisfy the strict hierarchy
   `q⁻² + q⁻⁴ < q² + q⁻² < q² + q⁴` (`(1,1,1) < (2,1) < (3)`);
3. For any two heavy-meson spin doublets (`(J/ψ, η_c)`, `(D*⁰, D⁰)`, `(Υ(1S), η_b)`) satisfying
   the cleared Jucys–Murphy hyperfine contact law `m_Q * m_qbar * dM = kappa * wf_origin * (q² - q⁻²)`,
   the universal Jucys–Murphy eigenvalue gap `(q² - q⁻²)` cancels identically in cross-ratios:
   `m_Q1 * m_qbar1 * wf2 * dM1 = m_Q2 * m_qbar2 * wf1 * dM2` (or under `wf1 = wf2`,
   `m_Q1 * m_qbar1 * dM1 = m_Q2 * m_qbar2 * dM2`). -/
theorem heavy_meson_hyperfine_gap_ordering_and_cross_ratio
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv : R} (hq : q * q_inv = 1) (hq_gt1 : 1 < q)
    (m_Q1 m_qbar1 m_Q2 m_qbar2 wf1 wf2 dM1 dM2 kappa : R) :
    0 < q ^ 2 - q_inv ^ 2 ∧
      q_inv ^ 2 + q_inv ^ 4 < q ^ 2 + q_inv ^ 2 ∧
      q ^ 2 + q_inv ^ 2 < q ^ 2 + q ^ 4 ∧
      ((m_Q1 * m_qbar1 * dM1 = kappa * wf1 * (q ^ 2 - q_inv ^ 2) →
        m_Q2 * m_qbar2 * dM2 = kappa * wf2 * (q ^ 2 - q_inv ^ 2) →
        m_Q1 * m_qbar1 * wf2 * dM1 = m_Q2 * m_qbar2 * wf1 * dM2)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < q_inv := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hqi_lt1 : q_inv < 1 := by
    have hs : q * (1 - q_inv) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hs]; linarith))
  have hqi2_pos : 0 < q_inv ^ 2 := pow_pos hqi_pos 2
  have hqi2_lt_qi : q_inv ^ 2 < q_inv := by
    have hsub : q_inv - q_inv ^ 2 = q_inv * (1 - q_inv) := by ring
    have hpos : 0 < q_inv - q_inv ^ 2 := by
      rw [hsub]; exact mul_pos hqi_pos (by linarith)
    linarith
  have hq_lt_q2 : q < q ^ 2 := by
    have hsub : q ^ 2 - q = q * (q - 1) := by ring
    have hpos : 0 < q ^ 2 - q := by
      rw [hsub]; exact mul_pos hq_pos (by linarith)
    linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hfac : q ^ 2 - q_inv ^ 2 = (q - q_inv) * (q + q_inv) := by ring
    rw [hfac]
    exact mul_pos (by linarith) (add_pos hq_pos hqi_pos)
  · have hdiff : (q ^ 2 + q_inv ^ 2) - (q_inv ^ 2 + q_inv ^ 4) =
        (q - q_inv ^ 2) * (q + q_inv ^ 2) := by ring
    have hpos : 0 < (q ^ 2 + q_inv ^ 2) - (q_inv ^ 2 + q_inv ^ 4) := by
      rw [hdiff]
      exact mul_pos (by linarith) (add_pos hq_pos hqi2_pos)
    linarith
  · have hdiff : (q ^ 2 + q ^ 4) - (q ^ 2 + q_inv ^ 2) =
        (q ^ 2 - q_inv) * (q ^ 2 + q_inv) := by ring
    have hq2_pos : 0 < q ^ 2 := pow_pos hq_pos 2
    have hpos : 0 < (q ^ 2 + q ^ 4) - (q ^ 2 + q_inv ^ 2) := by
      rw [hdiff]
      exact mul_pos (by linarith) (add_pos hq2_pos hqi_pos)
    linarith
  · intro h1_eq h2_eq
    linear_combination wf2 * h1_eq - wf1 * h2_eq

/-- Zero-instance open premise carrier isolating the un-derived heavy-meson spatial contact density
`|ψ_{Q q̄}(0)|² / (m_Q · m_{q̄})` and parameter-free meson-braid embedding into `H_3(R, q)` from
`(Cal_e, Cal_q, Cal_pi)` (`Sub-Wall 4-C`, `selected = "none"`, `fitted_parameters = 0`). -/
class HeavyMesonJucysMurphyHyperfine4CPremise (R : Type*) [CommRing R] where
  derivedContactScaleMeV : R
  derivedWavefunctionRatioPsiSq : R

end SubWall4CJucysMurphyHyperfine

end QOU.EightfoldWay.CottinghamChargeSqAndJucysMurphyHyperfine
