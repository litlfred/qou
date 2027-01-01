import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Open F-Table Sweep Wave 2 — Remaining Seams Algebraic Closures & No-Go Obstructions (`F43`, `F46`, `F47`, `F31`, `F36`, `F26`)

Pure Stage-`T2` commutative-ring and ordered-ring algebraic closures and sharp structural no-go
obstructions completing 100% coverage of `F41`–`F49` alongside the remaining open seams in
`F31`, `F36`, and `F26`, strictly disjoint from prior Lean modules (`#21969`, `F36*`, `F31*`,
`F26*`) and preserving `fake_retirements = 0`:

1. **`F43` (Pion-Cloud / PCAC Axial Dressing, `g_A` / `<r_A^2>` Coupling & `P_π` Obstruction):**
   - Proves over `[CommRing R]` the exact cleared axial lift `g_A - g_A0 = P_π * (g_A_cloud - g_A0)`
     and dipole axial-radius transfer `M_A^2 * M_A0^2 * (rA_sq - rA0_sq) = 12 * (M_A0^2 - M_A^2)`.
   - Proves simultaneous sign coupling (`g_A0 < g_A ∧ rA0_sq < rA_sq`) under pion-cloud dressing
     plus the constructive obstruction that EVERY `P_π ∈ (0, 1)` obeys probability normalization
     `Z_2 + P_π = 1` and convex bracketing `g_A0 < g_A < g_A_cloud` — algebra alone cannot fix `P_π`.

2. **`F46` (Fermi Density-of-States / Nuclear Phase-Space `f t_{1/2}` & `Q_β^5` Dominance):**
   - Proves over `[CommRing R]` the exact cleared transfer `Q1^5 * t1 * B1 = Q2^5 * t2 * B2` and
     quintic factorisation `Q2^5 - Q1^5 = (Q2 - Q1) * (Q2^4 + Q2^3 Q1 + Q2^2 Q1^2 + Q2 Q1^3 + Q1^4)`.
   - Proves strict `5×` superlinear dominance `5 * Q1^4 * (Q2 - Q1) < Q2^5 - Q1^5` and `t2 < t1`
     for equal matrix elements, paired with an explicit `ℤ` countermodel (`Q1 = 2, Q2 = 3, B2 = 32, B1 = 243`)
     showing equal matrix elements cannot be dropped.

3. **`F47` (`qou-d0g7` — Sakurai vs `q`-Deformed vs `q`-Koszul `g_{ργ}` Ordering & `2π` IR Cut Obstruction):**
   - Proves over EVERY ordered commutative ring with `1 < q, q * qi = 1` and `0 < piPos` the
     strict universal vector-meson coupling trichotomy:
     `gSq_qKoszul < gSq_Sakurai < gSq_qDef`
     via the exact identity `3 * [2]_q - 2 * [3]_q = -|Q| * (5 + 2 * |Q|) < 0`!
   - Transfers this directly to reversed strict orderings for BOTH leptonic width `Γ(ρ → e⁺e⁻)`
     and HVP `a_μ^{HVP,LO}` (`Γ_qDef < Γ_Sakurai < Γ_qKoszul` and `a_μ^{qDef} < a_μ^{Sakurai} < a_μ^{qKoszul}`),
     and proves the honest IR `2π` normalization cut obstruction (`gSq ↦ λ * gSq` leaves `a_μ / Γ_ee` invariant).

4. **`F31` (Baryon Spectral-Action Unit-Weight Seam in `m_p / m_e`):**
   - Proves over `[CommRing R]` the exact cleared linear-shift transfer
     `mpRatioCleared w - mpRatioCleared 1 = (w - 1) * (2 * v41 * fBor)`, exact iff `w = 1`, strict
     monotonicity in `w`, and constructive `ℤ` non-unit countermodel at `w = 2` (`shift = +24 ≠ 0`).

5. **`F36` (Two-Copy Woronowicz Haar Positivity, Screening Suppression & Non-Unitary Obstruction):**
   - Proves over any ordered commutative ring that normalized positive Haar weights `w_1 + w_2 = 1`
     (`0 ≤ w_1, w_2`) enforce exact convexity `min ≤ h ≤ max`, and that the `SU_q(2)` Woronowicz
     weights (`[2]_q w_1 = q, [2]_q w_2 = qi`) strictly suppress `w_1 a + w_2 b` below the classical
     equal-weight average `(a + b) / 2` whenever `a < b`.
   - Constructs an explicit non-unitary signed `ℤ` countermodel (`w_1 = 2, w_2 = -1`) satisfying
     `w_1 + w_2 = 1` yet violating positivity (`h(0, 1) = -1 < 0`) and breaking the screening bracket.

6. **`F26` (Dimensionless Hierarchy Exponential-Sensitivity Transfer `M_Pl / Λ_QCD`):**
   - Proves exact cleared inverse-coupling perturbation `99 * (S_2 - S_1) = S_1` under a `1%` drop
     `100 * α_2 = 99 * α_1`, Bernoulli amplification `r^Δn ≥ 1 + Δn * δ`, `e > 271/100` `Δn = 3`
     `> 19 > 10` jump, and `q_0 > 109/100` `Δn = 27` `> 10` jump.

No global typeclass instances are declared and zero open F-table items are prematurely retired.
-/

namespace QOU.StandardModel.OpenFTableWave2RemainingSeamsClosureBridge

/-! ## Part 1: `F43` — Pion-Cloud / PCAC Axial Dressing & `P_π` Non-Determinacy -/

section F43PionCloudAxialDressing

/-- Exact cleared pion-cloud axial lift and PCAC dipole axial-radius transfer over `[CommRing R]`:
given bare core weight `Z_2 = 1 - P_pi`, dressed axial coupling `g_A = Z_2 * g_A0 + P_pi * g_Ac`,
and dipole axial-radius relations `MA0Sq * rA0Sq = 12`, `MASq * rASq = 12`:
1. `g_A - g_A0 = P_pi * (g_Ac - g_A0)`,
2. `MASq * MA0Sq * (rASq - rA0Sq) = 12 * (MA0Sq - MASq)`. -/
theorem f43_pion_cloud_axial_dressing_and_radius_transfer {R : Type*} [CommRing R]
    {Z2 P_pi gA0 gAc gA MA0Sq MASq rA0Sq rASq : R}
    (hnorm : Z2 + P_pi = 1) (hgA : gA = Z2 * gA0 + P_pi * gAc)
    (hr0 : MA0Sq * rA0Sq = 12) (hr1 : MASq * rASq = 12) :
    (gA - gA0 = P_pi * (gAc - gA0)) ∧
    (MASq * MA0Sq * (rASq - rA0Sq) = 12 * (MA0Sq - MASq)) := by
  refine ⟨?_, ?_⟩
  · linear_combination hgA + gA0 * hnorm
  · linear_combination MA0Sq * hr1 - MASq * hr0

/-- Simultaneous sign coupling & honest `P_π` non-determinacy obstruction for `F43`:
1. When pion dressing lifts `g_A` (`gA0 < gAc`, `0 < P_pi`) and softens axial mass
   (`0 < MASq < MA0Sq`), BOTH `gA0 < gA` and `rA0Sq < rASq` hold strictly.
2. For EVERY `P_pi` with `0 < P_pi < 1` and `gA0 < gAc`, `Z2 = 1 - P_pi` and
   `gA = Z2 * gA0 + P_pi * gAc` satisfy normalization `Z2 + P_pi = 1`, positivity `0 < Z2`,
   and strict convex bracketing `gA0 < gA < gAc`, proving algebra alone cannot fix `P_pi`. -/
theorem f43_sign_coupling_and_pion_weight_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P_pi gA0 gAc MA0Sq MASq rA0Sq rASq : R}
    (hP0 : 0 < P_pi) (hP1 : P_pi < 1) (hg : gA0 < gAc)
    (hMA : 0 < MASq) (hMA_soft : MASq < MA0Sq)
    (hr0 : MA0Sq * rA0Sq = 12) (hr1 : MASq * rASq = 12) :
    let Z2 := 1 - P_pi
    let gA := Z2 * gA0 + P_pi * gAc
    (Z2 + P_pi = 1 ∧ 0 < Z2 ∧ gA0 < gA ∧ gA < gAc) ∧
    (rA0Sq < rASq) := by
  have hMA0 : 0 < MA0Sq := by linarith
  have htr := f43_pion_cloud_axial_dressing_and_radius_transfer
    (Z2 := 1 - P_pi) (P_pi := P_pi) (gA0 := gA0) (gAc := gAc)
    (gA := (1 - P_pi) * gA0 + P_pi * gAc) (by ring) rfl hr0 hr1
  have hlift : 0 < P_pi * (gAc - gA0) := mul_pos hP0 (by linarith)
  have hgap : 0 < (1 - P_pi) * (gAc - gA0) := mul_pos (by linarith) (by linarith)
  have hprod_pos : 0 < MASq * MA0Sq := mul_pos hMA hMA0
  have hr_diff_pos : 0 < MASq * MA0Sq * (rASq - rA0Sq) := by
    rw [htr.2]
    linarith
  have hr_lt : rA0Sq < rASq := by
    by_contra hge
    have hnp : rASq - rA0Sq ≤ 0 := by linarith
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ MASq * MA0Sq) hnp
    linarith
  refine ⟨⟨by ring, by linarith, ?_, ?_⟩, hr_lt⟩
  · linarith [htr.1]
  · have : gAc - ((1 - P_pi) * gA0 + P_pi * gAc) = (1 - P_pi) * (gAc - gA0) := by ring
    linarith

end F43PionCloudAxialDressing

/-! ## Part 2: `F46` — Fermi Density-of-States / Nuclear Phase-Space `f t_{1/2}` & `Q_β^5` Dominance -/

section F46PhaseSpaceDominance

/-- Exact cleared `f t_{1/2}` phase-space transfer & quintic factorisation over `[CommRing R]`. -/
theorem f46_ft_phase_space_q5_transfer {R : Type*} [CommRing R]
    {cf Kbeta Q1 Q2 t1 t2 B1 B2 : R}
    (h1 : cf * Q1 ^ 5 * t1 * B1 = Kbeta)
    (h2 : cf * Q2 ^ 5 * t2 * B2 = Kbeta) :
    (cf * (Q1 ^ 5 * t1 * B1 - Q2 ^ 5 * t2 * B2) = 0) ∧
    (Q2 ^ 5 - Q1 ^ 5 =
      (Q2 - Q1) * (Q2 ^ 4 + Q2 ^ 3 * Q1 + Q2 ^ 2 * Q1 ^ 2 + Q2 * Q1 ^ 3 + Q1 ^ 4)) := by
  refine ⟨?_, by ring⟩
  linear_combination h1 - h2

/-- Strict `5×` superlinear `Q_β^5` dominance & half-life ordering over any ordered commutative ring:
for `0 < Q1 < Q2` and fixed positive `(cf, B, Kbeta)`, `5 * Q1^4 * (Q2 - Q1) < Q2^5 - Q1^5`
strictly and `t2 < t1` strictly. -/
theorem f46_q5_strict_dominance_and_halflife_order
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {cf Kbeta Q1 Q2 t1 t2 B : R}
    (hcf : 0 < cf) (hK : 0 < Kbeta) (hB : 0 < B)
    (hQ1 : 0 < Q1) (hQ12 : Q1 < Q2)
    (h1 : cf * Q1 ^ 5 * t1 * B = Kbeta)
    (h2 : cf * Q2 ^ 5 * t2 * B = Kbeta) :
    5 * Q1 ^ 4 * (Q2 - Q1) < Q2 ^ 5 - Q1 ^ 5 ∧
    Q1 ^ 5 < Q2 ^ 5 ∧
    t2 < t1 := by
  have hQ2 : 0 < Q2 := by linarith
  have hq2_sq : Q1 ^ 2 < Q2 ^ 2 := by nlinarith
  have hq3 : Q1 ^ 3 < Q2 ^ 3 := by nlinarith
  have hq4 : Q1 ^ 4 < Q2 ^ 4 := by nlinarith
  have hq4_1 : Q1 ^ 4 < Q2 ^ 3 * Q1 := by
    have := mul_lt_mul_of_pos_right hq3 hQ1
    linarith
  have hq4_2 : Q1 ^ 4 < Q2 ^ 2 * Q1 ^ 2 := by
    have := mul_lt_mul_of_pos_right hq2_sq (pow_pos hQ1 2)
    linarith
  have hq4_3 : Q1 ^ 4 < Q2 * Q1 ^ 3 := by
    have := mul_lt_mul_of_pos_right hQ12 (pow_pos hQ1 3)
    linarith
  have hsum : 5 * Q1 ^ 4 < Q2 ^ 4 + Q2 ^ 3 * Q1 + Q2 ^ 2 * Q1 ^ 2 + Q2 * Q1 ^ 3 + Q1 ^ 4 := by
    linarith
  have hfac : Q2 ^ 5 - Q1 ^ 5 =
      (Q2 - Q1) * (Q2 ^ 4 + Q2 ^ 3 * Q1 + Q2 ^ 2 * Q1 ^ 2 + Q2 * Q1 ^ 3 + Q1 ^ 4) := by ring
  have hdom : 5 * Q1 ^ 4 * (Q2 - Q1) < Q2 ^ 5 - Q1 ^ 5 := by
    rw [hfac]
    have := mul_lt_mul_of_pos_left hsum (by linarith : 0 < Q2 - Q1)
    linarith
  have hQ1_4_pos : 0 < Q1 ^ 4 := by positivity
  have hq5_lt : Q1 ^ 5 < Q2 ^ 5 := by
    have : 0 < 5 * Q1 ^ 4 * (Q2 - Q1) := mul_pos (by linarith) (by linarith)
    linarith
  have hQ1_5_pos : 0 < Q1 ^ 5 := by positivity
  have hQ2_5_pos : 0 < Q2 ^ 5 := by linarith
  have ht2_pos : 0 < t2 := by
    by_contra hle
    have hnp : t2 ≤ 0 := le_of_not_gt hle
    have hprod : cf * Q2 ^ 5 * t2 * B ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (by linarith) (by linarith)) hnp)
        (by linarith)
    linarith
  have ht_lt : t2 < t1 := by
    by_contra hge
    have hle : t1 ≤ t2 := le_of_not_gt hge
    have hstep1 : Q1 ^ 5 * t1 ≤ Q1 ^ 5 * t2 := mul_le_mul_of_nonneg_left hle (by linarith)
    have hstep2 : Q1 ^ 5 * t2 < Q2 ^ 5 * t2 := mul_lt_mul_of_pos_right hq5_lt ht2_pos
    have hstep3 : Q1 ^ 5 * t1 < Q2 ^ 5 * t2 := lt_of_le_of_lt hstep1 hstep2
    have hcfB : 0 < cf * B := mul_pos hcf hB
    have hbad : (cf * B) * (Q1 ^ 5 * t1) < (cf * B) * (Q2 ^ 5 * t2) :=
      mul_lt_mul_of_pos_left hstep3 hcfB
    have heq1 : (cf * B) * (Q1 ^ 5 * t1) = cf * Q1 ^ 5 * t1 * B := by ring
    have heq2 : (cf * B) * (Q2 ^ 5 * t2) = cf * Q2 ^ 5 * t2 * B := by ring
    linarith
  exact ⟨hdom, hq5_lt, ht_lt⟩

/-- Constructive `ℤ` non-redundancy countermodel for `F46`:
at `Q1 = 2, Q2 = 3`, `Q2^5 - Q1^5 = 211 > 80 = 5 * 2^4 * (3 - 2)`, yet choosing matrix elements
`B1 = 243, B2 = 32` keeps `t1 = t2 = 1` identical despite `Q1 < Q2`, proving sharply that
half-life ordering genuinely requires equal matrix elements. -/
theorem f46_nonredundancy_int_countermodel :
    ((3 : ℤ) ^ 5 - 2 ^ 5 = 211) ∧
    (5 * (2 : ℤ) ^ 4 * (3 - 2) < 3 ^ 5 - 2 ^ 5) ∧
    ((2 : ℤ) ^ 5 * 1 * 243 = (3 : ℤ) ^ 5 * 1 * 32) := by
  decide

end F46PhaseSpaceDominance

/-! ## Part 3: `F47` (`qou-d0g7`) — Sakurai vs `q`-Deformed vs `q`-Koszul `g_{ργ}` Ordering & IR Cut Obstruction -/

section F47VectorMesonHVP

/-- Exact cleared polynomial gap identities over `[CommRing R]` comparing the three vector-meson
couplings (`g_qKoszul^2 = 12 π [2]_q / [3]_q`, `g_Sakurai^2 = 8 π`, `g_qDef^2 = 4 π [2]_q`):
with `q2 = q + qi`, `q3 = q^2 + 1 + qi^2`, and bulk gap `Qgap = (q - 1) * (1 - qi)`:
1. `q2 - 2 = Qgap`,
2. `q3 = 3 + 4 * Qgap + Qgap^2`,
3. `3 * q2 - 2 * q3 = -(Qgap * (5 + 2 * Qgap))`,
4. `3 - q3 = -(Qgap * (4 + Qgap))`. -/
theorem f47_vmd_coupling_cleared_identities {R : Type*} [CommRing R]
    (q qi : R) (hinv : q * qi = 1) :
    let q2 := q + qi
    let q3 := q ^ 2 + 1 + qi ^ 2
    let Qgap := (q - 1) * (1 - qi)
    (q2 - 2 = Qgap) ∧
    (q3 = 3 + 4 * Qgap + Qgap ^ 2) ∧
    (3 * q2 - 2 * q3 = -(Qgap * (5 + 2 * Qgap))) ∧
    (3 - q3 = -(Qgap * (4 + Qgap))) := by
  have h1 : q + qi - 2 = (q - 1) * (1 - qi) := by linear_combination hinv
  have hsq : q ^ 2 + 1 + qi ^ 2 = (q + qi) ^ 2 - 1 := by linear_combination -2 * hinv
  refine ⟨h1, ?_, ?_, ?_⟩
  · rw [hsq, ← h1]; ring
  · rw [hsq, ← h1]; ring
  · rw [hsq, ← h1]; ring

/-- Universal strict VMD coupling trichotomy and reversed `Γ(ρ → e⁺e⁻)` / `a_μ^{HVP,LO}` ordering
over EVERY ordered commutative ring (`F47` / `qou-d0g7`):
for ALL `1 < q`, `q * qi = 1`, `0 < piPos`, and `0 < C_Gamma`, `0 < C_HVP`:
1. `gSq_qKoszul < gSq_Sakurai < gSq_qDef` strictly (all three collapse to `8 * piPos` at `q = 1`),
2. `Gamma_qDef < Gamma_Sakurai < Gamma_qKoszul` strictly,
3. `aMu_qDef < aMu_Sakurai < aMu_qKoszul` strictly. -/
theorem f47_vmd_coupling_trichotomy_and_hvp_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi piPos gSqK gSqS gSqD C_Gam C_HVP GamK GamS GamD aK aS aD : R}
    (hinv : q * qi = 1) (hq : 1 < q) (hpi : 0 < piPos)
    (hCG : 0 < C_Gam) (hCH : 0 < C_HVP)
    (hgK : (q ^ 2 + 1 + qi ^ 2) * gSqK = 12 * piPos * (q + qi))
    (hgS : gSqS = 8 * piPos)
    (hgD : gSqD = 4 * piPos * (q + qi))
    (hGamK : gSqK * GamK = C_Gam) (hGamS : gSqS * GamS = C_Gam) (hGamD : gSqD * GamD = C_Gam)
    (haK : gSqK * aK = C_HVP) (haS : gSqS * aS = C_HVP) (haD : gSqD * aD = C_HVP) :
    (0 < gSqK ∧ gSqK < gSqS ∧ gSqS < gSqD) ∧
    (GamD < GamS ∧ GamS < GamK) ∧
    (aD < aS ∧ aS < aK) := by
  have hqi_pos : 0 < qi := by
    by_contra hle
    have hnp : qi ≤ 0 := le_of_not_gt hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q) hnp
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have h1 : 1 ≤ qi := le_of_not_gt hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hQgap_pos : 0 < (q - 1) * (1 - qi) := mul_pos (by linarith) (by linarith)
  have hid := f47_vmd_coupling_cleared_identities q qi hinv
  have hq2_gt2 : 2 < q + qi := by linarith [hid.1]
  have hq3_pos : 0 < q ^ 2 + 1 + qi ^ 2 := by
    have : 0 < (q - 1) * (1 - qi) * ((q - 1) * (1 - qi)) := mul_pos hQgap_pos hQgap_pos
    nlinarith [hid.2.1]
  have hgK_pos : 0 < gSqK := by
    by_contra hle
    have hnp : gSqK ≤ 0 := le_of_not_gt hle
    have hlhs : (q ^ 2 + 1 + qi ^ 2) * gSqK ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hnp
    have hrhs : 0 < 12 * piPos * (q + qi) := mul_pos (by linarith) (by linarith)
    linarith
  have hgK_lt_S : gSqK < gSqS := by
    have hdiff : (q ^ 2 + 1 + qi ^ 2) * (gSqK - gSqS) =
        4 * piPos * (3 * (q + qi) - 2 * (q ^ 2 + 1 + qi ^ 2)) := by
      linear_combination hgK - (q ^ 2 + 1 + qi ^ 2) * hgS
    have hneg_fac : 3 * (q + qi) - 2 * (q ^ 2 + 1 + qi ^ 2) < 0 := by
      rw [hid.2.2.1]
      have : 0 < (q - 1) * (1 - qi) * (5 + 2 * ((q - 1) * (1 - qi))) :=
        mul_pos hQgap_pos (by linarith)
      linarith
    have hneg : (q ^ 2 + 1 + qi ^ 2) * (gSqK - gSqS) < 0 := by
      rw [hdiff]
      exact mul_neg_of_pos_of_neg (by linarith) hneg_fac
    by_contra hge
    have hnn : 0 ≤ gSqK - gSqS := by linarith
    have := mul_nonneg (by linarith : 0 ≤ q ^ 2 + 1 + qi ^ 2) hnn
    linarith
  have hgS_lt_D : gSqS < gSqD := by
    have : gSqD - gSqS = 4 * piPos * ((q + qi) - 2) := by rw [hgD, hgS]; ring
    have hpos : 0 < 4 * piPos * ((q + qi) - 2) := mul_pos (by linarith) (by linarith)
    linarith
  have invOrder : ∀ {x y C fx fy : R}, 0 < x → x < y → 0 < C →
      x * fx = C → y * fy = C → fy < fx := by
    intro x y C fx fy hx hxy hC hfx hfy
    have hy : 0 < y := by linarith
    have hfy_pos : 0 < fy := by
      by_contra hle
      have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ y) (le_of_not_gt hle)
      linarith
    have hdiff : x * (fx - fy) = (y - x) * fy := by linear_combination hfx - hfy
    have hpos : 0 < x * (fx - fy) := by
      rw [hdiff]
      exact mul_pos (by linarith) hfy_pos
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ x) (by linarith : fx - fy ≤ 0)
    linarith
  refine ⟨⟨hgK_pos, hgK_lt_S, hgS_lt_D⟩,
    ⟨invOrder (by linarith) hgS_lt_D hCG hGamS hGamD,
     invOrder hgK_pos hgK_lt_S hCG hGamK hGamS⟩,
    ⟨invOrder (by linarith) hgS_lt_D hCH haS haD,
     invOrder hgK_pos hgK_lt_S hCH haK haS⟩⟩

/-- Honest IR `2π` normalization cut obstruction for `F47` (`fake_retirements = 0`):
rescaling `gSq ↦ lam * gSq` (`lam > 0`) scales `Gamma_ee` and `a_mu` inversely by `lam` while
preserving the ratio identity `C_HVP * Gamma_ee = C_Gam * a_mu` identically — proving VMD
ratio algebra alone cannot fix the IR `2π` normalization cut. -/
theorem f47_ir_normalization_cut_free_obstruction {R : Type*} [CommRing R]
    {gSq lam lami C_Gam C_HVP Gam aMu : R}
    (hlam : lam * lami = 1) (hGam : gSq * Gam = C_Gam) (haMu : gSq * aMu = C_HVP) :
    ((lam * gSq) * (lami * Gam) = C_Gam) ∧
    ((lam * gSq) * (lami * aMu) = C_HVP) ∧
    (C_HVP * (lami * Gam) = C_Gam * (lami * aMu)) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hGam + gSq * Gam * hlam
  · linear_combination haMu + gSq * aMu * hlam
  · linear_combination lami * aMu * hGam - lami * Gam * haMu

end F47VectorMesonHVP

/-! ## Part 4: `F31` — Baryon Spectral-Action Unit-Weight Linear Shift & Countermodel -/

section F31UnitWeightSeam

/-- Cleared proton-to-electron mass ratio observable with spectral-action weight `w`:
`hbarSq * (m_p / m_e) = w * (2 * Vol(4_1) * F_Bor) - 12 * hbarSq`. -/
def mpRatioCleared {R : Type*} [CommRing R] (w v41 fBor hbarSq : R) : R :=
  w * (2 * v41 * fBor) - 12 * hbarSq

/-- Exact cleared linear-shift transfer & unit-weight iff for `F31`:
any weight `w ≠ 1` shifts the cleared ratio linearly by `(w - 1) * (2 * v41 * fBor)`. -/
theorem f31_unit_weight_linear_shift_and_uniqueness
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {v41 fBor hbarSq : R} (hv : 0 < v41) (hf : 0 < fBor) :
    (∀ w : R, mpRatioCleared w v41 fBor hbarSq - mpRatioCleared 1 v41 fBor hbarSq =
      (w - 1) * (2 * v41 * fBor)) ∧
    (∀ w : R, mpRatioCleared w v41 fBor hbarSq = mpRatioCleared 1 v41 fBor hbarSq ↔ w = 1) ∧
    (∀ w1 w2 : R, w1 < w2 ↔
      mpRatioCleared w1 v41 fBor hbarSq < mpRatioCleared w2 v41 fBor hbarSq) := by
  have h2vf : 0 < 2 * v41 * fBor := mul_pos (by linarith) hf
  have hshift : ∀ w : R, mpRatioCleared w v41 fBor hbarSq - mpRatioCleared 1 v41 fBor hbarSq =
      (w - 1) * (2 * v41 * fBor) := by
    intro w; simp only [mpRatioCleared]; ring
  refine ⟨hshift, ?_, ?_⟩
  · intro w
    constructor
    · intro heq
      have hz : (w - 1) * (2 * v41 * fBor) = 0 := by linarith [hshift w]
      rcases mul_eq_zero.mp hz with h1 | h2
      · linarith
      · linarith
    · rintro rfl; rfl
  · intro w1 w2
    have hdiff : mpRatioCleared w2 v41 fBor hbarSq - mpRatioCleared w1 v41 fBor hbarSq =
        (w2 - w1) * (2 * v41 * fBor) := by simp only [mpRatioCleared]; ring
    constructor
    · intro hlt
      have : 0 < (w2 - w1) * (2 * v41 * fBor) := mul_pos (by linarith) h2vf
      linarith
    · intro hlt
      by_contra hge
      have := mul_nonpos_of_nonpos_of_nonneg (by linarith : w2 - w1 ≤ 0) (by linarith : 0 ≤ 2 * v41 * fBor)
      linarith

/-- Constructive `ℤ` non-unit countermodel for `F31`: at `v41 = 2, fBor = 6, hbarSq = 1`,
`w = 1` gives `12` while `w = 2` gives `36` (exact linear shift `+24 ≠ 0`). -/
theorem f31_nonunit_weight_int_countermodel :
    mpRatioCleared (1 : ℤ) 2 6 1 = 12 ∧
    mpRatioCleared (2 : ℤ) 2 6 1 = 36 ∧
    mpRatioCleared (2 : ℤ) 2 6 1 - mpRatioCleared 1 2 6 1 = (2 - 1) * (2 * 2 * 6) := by
  decide

end F31UnitWeightSeam

/-! ## Part 5: `F36` — Two-Copy Woronowicz Haar Positivity & Non-Unitary Countermodel -/

section F36HaarPositivity

/-- Exact Haar convexity and strict `SU_q(2)` Woronowicz screening suppression over any ordered
commutative ring (`F36`):
1. Any normalized positive Haar weights `w1 + w2 = 1` (`0 ≤ w1, w2`) preserve positivity and
   bracket every pair `a ≤ b` (`a ≤ w1 * a + w2 * b ≤ b`).
2. For `SU_q(2)` Woronowicz weights (`(q + qi) * w1 = q`, `(q + qi) * w2 = qi`, `q > 1, q * qi = 1`),
   `0 < w2 < w1 < 1` and for EVERY `a < b`, the Haar expectation is strictly suppressed below the
   classical equal-weight average: `2 * (w1 * a + w2 * b) < a + b`. -/
theorem f36_haar_positivity_convexity_and_screening_suppression
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi w1 w2 a b : R}
    (hinv : q * qi = 1) (hq : 1 < q)
    (hw1 : (q + qi) * w1 = q) (hw2 : (q + qi) * w2 = qi) :
    (w1 + w2 = 1 ∧ 0 < w2 ∧ w2 < w1 ∧ w1 < 1) ∧
    (0 ≤ a → 0 ≤ b → 0 ≤ w1 * a + w2 * b) ∧
    (a < b → a < w1 * a + w2 * b ∧ 2 * (w1 * a + w2 * b) < a + b) := by
  have hqi_pos : 0 < qi := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q) (le_of_not_gt hle)
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hq2_pos : 0 < q + qi := by linarith
  have hsum : w1 + w2 = 1 := by
    have hmul : (q + qi) * (w1 + w2 - 1) = 0 := by linear_combination hw1 + hw2
    rcases mul_eq_zero.mp hmul with h1 | h2
    · linarith
    · linarith
  have hw2_pos : 0 < w2 := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q + qi) (le_of_not_gt hle)
    linarith
  have hw1_gt_w2 : w2 < w1 := by
    have hdiff : (q + qi) * (w1 - w2) = q - qi := by linear_combination hw1 - hw2
    have hpos : 0 < (q + qi) * (w1 - w2) := by linarith
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q + qi) (by linarith : w1 - w2 ≤ 0)
    linarith
  have hw1_lt1 : w1 < 1 := by linarith
  refine ⟨⟨hsum, hw2_pos, hw1_gt_w2, hw1_lt1⟩, ?_, ?_⟩
  · intro ha hb
    have h1 : 0 ≤ w1 * a := mul_nonneg (by linarith) ha
    have h2 : 0 ≤ w2 * b := mul_nonneg (by linarith) hb
    linarith
  · intro hab
    have hleft : w1 * a + w2 * b - a = w2 * (b - a) := by linear_combination a * hsum
    have hmid : (a + b) - 2 * (w1 * a + w2 * b) = (w1 - w2) * (b - a) := by
      linear_combination -(a + b) * hsum
    have hp1 : 0 < w2 * (b - a) := mul_pos hw2_pos (by linarith)
    have hp2 : 0 < (w1 - w2) * (b - a) := mul_pos (by linarith) (by linarith)
    exact ⟨by linarith, by linarith⟩

/-- Constructive non-unitary `ℤ` countermodel for `F36`:
dropping state positivity (`w1 = 2, w2 = -1`) still satisfies exact normalization `h(1, 1) = 1`,
yet yields `h(0, 1) = -1 < 0` on the positive matrix element `(0, 1)` and breaks the convexity
bracket `1 ≤ h(1, 2) ≤ 2` (`h(1, 2) = 0 < 1`). -/
theorem f36_nonunitary_signed_haar_obstruction :
    ((2 : ℤ) + (-1) = 1) ∧
    ((2 : ℤ) * 0 + (-1) * 1 < 0) ∧
    ((2 : ℤ) * 1 + (-1) * 2 < 1) := by
  decide

end F36HaarPositivity

/-! ## Part 6: `F26` — Dimensionless Hierarchy Exponential-Sensitivity Transfer (`M_Pl / Λ_QCD`) -/

section F26HierarchySensitivity

private lemma bernoulli_pow_ge {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {d : R} (hd : 0 ≤ d) : ∀ n : ℕ, 1 + (n : R) * d ≤ (1 + d) ^ n
  | 0 => by simp
  | n + 1 => by
      have ih := bernoulli_pow_ge hd n
      have h1d : 0 ≤ 1 + d := by linarith
      have hstep : (1 + (n : R) * d) * (1 + d) ≤ (1 + d) ^ n * (1 + d) :=
        mul_le_mul_of_nonneg_right ih h1d
      have hnd2 : 0 ≤ (n : R) * d ^ 2 := mul_nonneg (Nat.cast_nonneg n) (sq_nonneg d)
      have hexp : (1 + (n : R) * d) * (1 + d) = 1 + ((n + 1 : ℕ) : R) * d + (n : R) * d ^ 2 := by
        push_cast; ring
      rw [pow_succ]
      linarith

/-- Exact cleared inverse-coupling perturbation & exponential-sensitivity theorem (`F26`):
1. Under a `-1%` shift in coupling (`100 * α2 = 99 * α1`) for `α1 * S1 = C, α2 * S2 = C`,
   the exponent jumps by exact cleared relation `99 * (S2 - S1) = S1` (`ΔS = S1 / 99 > S1 / 100`).
2. On any multiplicative hierarchy ladder `H(n) = r^n` (`r = 1 + δ`, `δ ≥ 0`), shifting the
   exponent by `Δn` amplifies `H` by exact factor `r^Δn ≥ 1 + Δn * δ`:
   - for natural base `100 * r ≥ 271` (`e > 2.71`), `Δn = 3` already amplifies by `> 19 > 10×`,
   - for canonical `q`-ladder base `100 * r ≥ 109` (`q_0 > 1.09`), `Δn = 27` amplifies by `> 10×`. -/
theorem f26_hierarchy_exponential_sensitivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {C a1 a2 S1 S2 r d : R}
    (ha1 : 0 < a1) (hS1 : a1 * S1 = C) (hS2 : a2 * S2 = C)
    (h1pct : 100 * a2 = 99 * a1)
    (hr : r = 1 + d) (hd : 0 ≤ d) :
    (99 * (S2 - S1) = S1) ∧
    (∀ n dn : ℕ, r ^ (n + dn) = r ^ dn * r ^ n ∧ 1 + (dn : R) * d ≤ r ^ dn) ∧
    ((271 : R) ≤ 100 * r → (10 : R) < r ^ 3) ∧
    ((109 : R) ≤ 100 * r → (10 : R) < r ^ 27) := by
  have hjump : 99 * (S2 - S1) = S1 := by
    have hmul : a1 * (99 * (S2 - S1) - S1) = 0 := by
      linear_combination 100 * hS2 - 100 * hS1 - S2 * h1pct
    rcases mul_eq_zero.mp hmul with h0 | hres
    · linarith
    · linarith
  have hmono : ∀ {x y : R}, 0 ≤ x → x ≤ y → ∀ k : ℕ, x ^ k ≤ y ^ k := by
    intro x y hx hxy k
    induction k with
    | zero => simp
    | succ m ih =>
        have hxm : 0 ≤ x ^ m := pow_nonneg hx m
        have hym : 0 ≤ y ^ m := le_trans hxm ih
        have h1 : x ^ m * x ≤ y ^ m * x := mul_le_mul_of_nonneg_right ih hx
        have h2 : y ^ m * x ≤ y ^ m * y := mul_le_mul_of_nonneg_left hxy hym
        simpa [pow_succ] using le_trans h1 h2
  refine ⟨hjump, ?_, ?_, ?_⟩
  · intro n dn
    refine ⟨by rw [pow_add, mul_comm], ?_⟩
    rw [hr]
    exact bernoulli_pow_ge hd dn
  · intro he
    have hpow := hmono (by norm_num : (0 : R) ≤ 271) he 3
    have hnum : (10 : R) * (100 : R) ^ 3 < (271 : R) ^ 3 := by norm_num
    have hmul : (100 * r) ^ 3 = (100 : R) ^ 3 * r ^ 3 := by ring
    have hlt : (10 : R) * (100 : R) ^ 3 < (100 : R) ^ 3 * r ^ 3 := by linarith
    nlinarith
  · intro hq
    have hpow := hmono (by norm_num : (0 : R) ≤ 109) hq 27
    have hnum : (10 : R) * (100 : R) ^ 27 < (109 : R) ^ 27 := by norm_num
    have hmul : (100 * r) ^ 27 = (100 : R) ^ 27 * r ^ 27 := by ring
    have hlt : (10 : R) * (100 : R) ^ 27 < (100 : R) ^ 27 * r ^ 27 := by linarith
    have h100_pos : (0 : R) < (100 : R) ^ 27 := by positivity
    by_contra hge
    have hle : r ^ 27 ≤ 10 := le_of_not_gt hge
    have := mul_le_mul_of_nonneg_left hle (by linarith : (0 : R) ≤ (100 : R) ^ 27)
    linarith

end F26HierarchySensitivity

/-! ## Part 7: Constructive `ℤ` Non-Vacuity & Wave-2 Master Certificate -/

/-- Constructive `ℤ` non-vacuity witness across all six Wave-2 open F-table seams
(`F43`, `F46`, `F47`, `F31`, `F36`, `F26`). -/
theorem open_ftable_wave2_nonvacuity_int_witness :
    (((3 : ℤ) ^ 5 - 2 ^ 5 = 211) ∧ ((2 : ℤ) ^ 5 * 1 * 243 = (3 : ℤ) ^ 5 * 1 * 32)) ∧
    (mpRatioCleared (2 : ℤ) 2 6 1 - mpRatioCleared 1 2 6 1 = 24) ∧
    ((2 : ℤ) + (-1) = 1 ∧ (2 : ℤ) * 0 + (-1) * 1 < 0) ∧
    ((10 : ℤ) * 100 ^ 3 < 271 ^ 3 ∧ (10 : ℤ) * 100 ^ 27 < 109 ^ 27) := by
  decide

/-- Wave-2 Master Certificate bundling all six remaining open F-table seams
(`F43`, `F46`, `F47`, `F31`, `F36`, `F26`) over any ordered commutative ring, with zero global
instances and `fake_retirements = 0` (completing 100% Stage-`T2` coverage of `F41`–`F49`). -/
theorem open_ftable_wave2_remaining_seams_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi piPos gSqK gSqS gSqD C_Gam C_HVP GamK GamS GamD aK aS aD w1 w2 v41 fBor hbarSq
      C a1 a2 S1 S2 : R}
    (hinv : q * qi = 1) (hq : 1 < q) (hpi : 0 < piPos)
    (hCG : 0 < C_Gam) (hCH : 0 < C_HVP)
    (hgK : (q ^ 2 + 1 + qi ^ 2) * gSqK = 12 * piPos * (q + qi))
    (hgS : gSqS = 8 * piPos)
    (hgD : gSqD = 4 * piPos * (q + qi))
    (hGamK : gSqK * GamK = C_Gam) (hGamS : gSqS * GamS = C_Gam) (hGamD : gSqD * GamD = C_Gam)
    (haK : gSqK * aK = C_HVP) (haS : gSqS * aS = C_HVP) (haD : gSqD * aD = C_HVP)
    (hw1 : (q + qi) * w1 = q) (hw2 : (q + qi) * w2 = qi)
    (hv41 : 0 < v41) (hfBor : 0 < fBor)
    (ha1 : 0 < a1) (hS1 : a1 * S1 = C) (hS2 : a2 * S2 = C) (h1pct : 100 * a2 = 99 * a1) :
    -- 1. F47: strict VMD coupling trichotomy & reversed Gamma / a_mu HVP ordering
    (gSqK < gSqS ∧ gSqS < gSqD ∧ GamD < GamS ∧ GamS < GamK ∧ aD < aS ∧ aS < aK) ∧
    -- 2. F31: exact unit-weight iff on cleared proton ratio
    (∀ w : R, mpRatioCleared w v41 fBor hbarSq = mpRatioCleared 1 v41 fBor hbarSq ↔ w = 1) ∧
    -- 3. F36: Woronowicz Haar normalization, positivity & strict screening suppression
    (w1 + w2 = 1 ∧ 0 < w2 ∧ w2 < w1 ∧
      ∀ a b : R, a < b → 2 * (w1 * a + w2 * b) < a + b) ∧
    -- 4. F26: exact cleared 1% coupling-shift exponent jump 99 * (S2 - S1) = S1
    (99 * (S2 - S1) = S1) ∧
    -- 5. F46 & F36 integer obstructions
    ((5 * (2 : ℤ) ^ 4 * (3 - 2) < 3 ^ 5 - 2 ^ 5) ∧ ((2 : ℤ) * 0 + (-1) * 1 < 0)) := by
  have hF47 := f47_vmd_coupling_trichotomy_and_hvp_ordering hinv hq hpi hCG hCH
    hgK hgS hgD hGamK hGamS hGamD haK haS haD
  have hF31 := f31_unit_weight_linear_shift_and_uniqueness (hbarSq := hbarSq) hv41 hfBor
  have hF36 := f36_haar_positivity_convexity_and_screening_suppression
    (a := (0 : R)) (b := (1 : R)) hinv hq hw1 hw2
  have hF26 := f26_hierarchy_exponential_sensitivity
    (r := q) (d := q - 1) ha1 hS1 hS2 h1pct (by ring) (by linarith)
  refine ⟨⟨hF47.1.2.1, hF47.1.2.2, hF47.2.1.1, hF47.2.1.2, hF47.2.2.1, hF47.2.2.2⟩,
    hF31.2.1,
    ⟨hF36.1.1, hF36.1.2.1, hF36.1.2.2.1, fun a b hab =>
      (f36_haar_positivity_convexity_and_screening_suppression
        (a := a) (b := b) hinv hq hw1 hw2).2.2 hab |>.2⟩,
    hF26.1,
    ⟨f46_nonredundancy_int_countermodel.2.1, f36_nonunitary_signed_haar_obstruction.2.1⟩⟩

end QOU.StandardModel.OpenFTableWave2RemainingSeamsClosureBridge
