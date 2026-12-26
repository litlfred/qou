import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Lean Wave 31 — Top-Quark W-Boson Helicity Fractions & Precision W-Boson Decay Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic
formalization of:

1. **Top-Quark `t -> W^+ b` Helicity Simplex & Goldstone-Equivalence Longitudinal Dominance:**
   - Exact massless-bottom (`B = 0`) Born helicity simplex `F_0 + F_L + F_R = 1` with `F_R = 0`,
     `0 < F_0 < 1`, `0 < F_L < 1`, and the exact Goldstone-equivalence threshold:
     `T > 2 * W <-> 2 * F_0 > 1 <-> F_0 > F_L` (where `T = m_t^2`, `W = M_W^2`).
   - Exact finite-bottom (`B >= 0`) Kallen helicity identity:
     `N_L * N_R = 4 * W^2 * T * B`, proving exact `V - A` right-handed vanishing `N_R = 0`
     at `B = 0` and strict chiral hierarchy `N_L > N_R > 0` for `B > 0`.
2. **Precision W-Boson Decay Width, CKM-Unitarity Independence & Color Discrimination:**
   - Exact branching simplex `3 * B_l + B_had = 1` with `0 < B_l < 1/3`, `0 < B_had < 1`.
   - Exact CKM row-unitarity cancellation (`U_ud + U_us + U_ub = 1`, `U_cd + U_cs + U_cb = 1`
     forces `S_CKM = 2`, independent of all CKM angles and phases).
   - Exact tree-level `N_c = 3` (`B_l = 1/9`, `B_had = 2/3`) vs `N_c = 1` (`B_l = 1/5`, `B_had = 2/5`)
     strict color separation (`15 * (B_had3 - B_had1) = 4 > 0`).
   - Exact perturbative QCD shift direction: `R_QCD > 1` strictly increases `B_had > 2/3` and
     strictly decreases `B_l < 1/9`.
3. **Nonvacuity Integer Witnesses & Wave-31 Capstone Certificate.**

Zero `sorry`, zero custom axioms, zero `[Field]`, zero `Matrix`, zero `Classical`.
-/

namespace QOU.StandardModel.TopHelicityAndWBosonDecaysBridge

/-! ## Section 1: Top-Quark W-Boson Helicity Fractions & Longitudinal Dominance -/

/-- Exact massless-bottom Born helicity simplex and Goldstone-equivalence longitudinal dominance:
    given `T = m_t^2 > 0`, `W = M_W^2 > 0`, denominator `D = T + 2 * W`, and cleared helicity
    fractions `D * F0 = T`, `D * FL = 2 * W`, `D * FR = 0`:
    1. `F0 + FL + FR = 1` and `FR = 0`,
    2. `0 < F0 < 1` and `0 < FL < 1`,
    3. `2 * W < T <-> 1 < 2 * F0` and `2 * W < T <-> FL < F0`. -/
theorem top_helicity_born_simplex_and_longitudinal_dominance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (T W F0 FL FR : R)
    (hT : 0 < T) (hW : 0 < W)
    (hF0 : (T + 2 * W) * F0 = T)
    (hFL : (T + 2 * W) * FL = 2 * W)
    (hFR : (T + 2 * W) * FR = 0) :
    F0 + FL + FR = 1 ∧
    FR = 0 ∧
    (0 < F0 ∧ F0 < 1) ∧
    (0 < FL ∧ FL < 1) ∧
    (2 * W < T ↔ 1 < 2 * F0) ∧
    (2 * W < T ↔ FL < F0) := by
  have hD : 0 < T + 2 * W := by linarith
  have hDne : T + 2 * W ≠ 0 := ne_of_gt hD
  have hFR0 : FR = 0 := by
    have hmul : (T + 2 * W) * FR = (T + 2 * W) * 0 := by rw [hFR, mul_zero]
    exact mul_left_cancel₀ hDne hmul
  have hsum : F0 + FL + FR = 1 := by
    have hmul : (T + 2 * W) * (F0 + FL + FR) = (T + 2 * W) * 1 := by
      linear_combination hF0 + hFL + hFR
    exact mul_left_cancel₀ hDne hmul
  have hF0_pos : 0 < F0 := by
    by_contra hle
    have hF0le : F0 ≤ 0 := not_lt.mp hle
    have hprod : (T + 2 * W) * F0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) hF0le
    linarith
  have hFL_pos : 0 < FL := by
    by_contra hle
    have hFLle : FL ≤ 0 := not_lt.mp hle
    have hprod : (T + 2 * W) * FL ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) hFLle
    linarith
  have hF0_lt1 : F0 < 1 := by linarith
  have hFL_lt1 : FL < 1 := by linarith
  have hdom1 : 2 * W < T ↔ 1 < 2 * F0 := by
    have hdiff : (T + 2 * W) * (2 * F0 - 1) = T - 2 * W := by
      linear_combination 2 * hF0
    constructor
    · intro hTW
      by_contra hle
      have h1 : 2 * F0 - 1 ≤ 0 := by linarith
      have hprod : (T + 2 * W) * (2 * F0 - 1) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) h1
      linarith
    · intro h2F0
      have hpos : 0 < (T + 2 * W) * (2 * F0 - 1) := mul_pos hD (by linarith)
      linarith
  have hdom2 : 2 * W < T ↔ FL < F0 := by
    have hdiff : (T + 2 * W) * (F0 - FL) = T - 2 * W := by
      linear_combination hF0 - hFL
    constructor
    · intro hTW
      by_contra hle
      have h1 : F0 - FL ≤ 0 := by linarith
      have hprod : (T + 2 * W) * (F0 - FL) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) h1
      linarith
    · intro hlt
      have hpos : 0 < (T + 2 * W) * (F0 - FL) := mul_pos hD (by linarith)
      linarith
  exact ⟨hsum, hFR0, ⟨hF0_pos, hF0_lt1⟩, ⟨hFL_pos, hFL_lt1⟩, hdom1, hdom2⟩

/-- Exact finite-bottom (`B = m_b^2 >= 0`) Born `V - A` Kallen helicity identity:
    with `K^2 = (T - W - B)^2 - 4 * W * B`, unnormalized weights
    `N0 = (T - B)^2 - W * (T + B)`, `NL = W * (T + B - W + K)`, `NR = W * (T + B - W - K)`:
    1. Exact chirality product identity: `NL * NR = 4 * W^2 * T * B`,
    2. Exact total-weight identity: `N0 + NL + NR = (T - B)^2 + W * (T + B - 2 * W)`,
    3. Exact massless limit (`B = 0`, `K = T - W`): `NR = 0`, `NL = 2 * W * (T - W)`,
       `N0 = T * (T - W)`,
    4. Exact finite-mass hierarchy (`B > 0`, `T > W > 0`, `K > 0`, `T + B > W`):
       `0 < NR` and `NR < NL`. -/
theorem top_helicity_finite_mb_kallen_chirality_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (T W B K : R)
    (hK2 : K ^ 2 = (T - W - B) ^ 2 - 4 * W * B) :
    let N0 := (T - B) ^ 2 - W * (T + B)
    let NL := W * (T + B - W + K)
    let NR := W * (T + B - W - K)
    (NL * NR = 4 * W ^ 2 * T * B) ∧
    (N0 + NL + NR = (T - B) ^ 2 + W * (T + B - 2 * W)) ∧
    ((B = 0 ∧ K = T - W) → NR = 0 ∧ NL = 2 * W * (T - W) ∧ N0 = T * (T - W)) ∧
    ((0 < T ∧ 0 < W ∧ 0 < B ∧ 0 < K ∧ W < T + B) → 0 < NR ∧ NR < NL) := by
  dsimp only
  have hprod : W * (T + B - W + K) * (W * (T + B - W - K)) = 4 * W ^ 2 * T * B := by
    linear_combination -(W ^ 2) * hK2
  have hsum :
      (T - B) ^ 2 - W * (T + B) + W * (T + B - W + K) + W * (T + B - W - K) =
      (T - B) ^ 2 + W * (T + B - 2 * W) := by
    ring
  have hB0 : (B = 0 ∧ K = T - W) →
      W * (T + B - W - K) = 0 ∧
      W * (T + B - W + K) = 2 * W * (T - W) ∧
      (T - B) ^ 2 - W * (T + B) = T * (T - W) := by
    rintro ⟨rfl, rfl⟩
    refine ⟨by ring, by ring, by ring⟩
  have hpos : (0 < T ∧ 0 < W ∧ 0 < B ∧ 0 < K ∧ W < T + B) →
      0 < W * (T + B - W - K) ∧ W * (T + B - W - K) < W * (T + B - W + K) := by
    rintro ⟨hT, hW, hB, hK, hWTB⟩
    have hNL_pos : 0 < W * (T + B - W + K) := mul_pos hW (by linarith)
    have hRHS_pos : 0 < 4 * W ^ 2 * T * B := by
      have hW2 : 0 < W ^ 2 := by rw [sq]; exact mul_pos hW hW
      have h4W2 : 0 < 4 * W ^ 2 := by linarith
      exact mul_pos (mul_pos h4W2 hT) hB
    have hNR_pos : 0 < W * (T + B - W - K) := by
      by_contra hle
      have hNRle : W * (T + B - W - K) ≤ 0 := not_lt.mp hle
      have hmul : W * (T + B - W + K) * (W * (T + B - W - K)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hNL_pos) hNRle
      linarith
    have hNR_lt_NL : W * (T + B - W - K) < W * (T + B - W + K) := by
      have hdiff : W * (T + B - W + K) - W * (T + B - W - K) = 2 * (W * K) := by ring
      have hWK : 0 < W * K := mul_pos hW hK
      linarith
    exact ⟨hNR_pos, hNR_lt_NL⟩
  exact ⟨hprod, hsum, hB0, hpos⟩

/-! ## Section 2: Precision W-Boson Decay Width, CKM Unitarity & Color Discrimination -/

/-- Exact W-boson branching simplex, CKM row-unitarity independence, and QCD shift direction:
    given leptonic partial width `Gl > 0`, color count `Nc > 0`, CKM two-row sum
    `SCKM = (Uud + Uus + Uub) + (Ucd + Ucs + Ucb)`, QCD factor `RQCD > 0`,
    hadronic width `Ghad = Nc * SCKM * RQCD * Gl`, total width `GW = 3 * Gl + Ghad`,
    and cleared branching ratios `GW * Bl = Gl`, `GW * Bhad = Ghad`:
    1. Exact simplex `3 * Bl + Bhad = 1`, `0 < Bl`, `3 * Bl < 1`, `0 < Bhad < 1`,
    2. CKM row unitarity (`Uud + Uus + Uub = 1` and `Ucd + Ucs + Ucb = 1`) forces
       `SCKM = 2` and `Ghad = 2 * Nc * RQCD * Gl`,
    3. For `Nc = 3` and `SCKM = 2`: `(3 + 6 * RQCD) * (3 * Bhad - 2) = 6 * (RQCD - 1)` and
       `(3 + 6 * RQCD) * (1 - 9 * Bl) = 6 * (RQCD - 1)`, so `1 < RQCD` implies
       `2 < 3 * Bhad` and `9 * Bl < 1`. -/
theorem w_boson_branching_simplex_ckm_unitarity_and_qcd_shift
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Gl Nc Uud Uus Uub Ucd Ucs Ucb RQCD Ghad GW Bl Bhad : R)
    (hGl : 0 < Gl) (hNc : 0 < Nc) (hRQCD : 0 < RQCD)
    (hRow1 : Uud + Uus + Uub = 1) (hRow2 : Ucd + Ucs + Ucb = 1)
    (hGhad : Ghad = Nc * ((Uud + Uus + Uub) + (Ucd + Ucs + Ucb)) * RQCD * Gl)
    (hGW : GW = 3 * Gl + Ghad)
    (hBl : GW * Bl = Gl) (hBhad : GW * Bhad = Ghad) :
    (3 * Bl + Bhad = 1) ∧
    (0 < Bl ∧ 3 * Bl < 1) ∧
    (0 < Bhad ∧ Bhad < 1) ∧
    (Ghad = 2 * Nc * RQCD * Gl) ∧
    (Nc = 3 →
      (3 + 6 * RQCD) * (3 * Bhad - 2) = 6 * (RQCD - 1) ∧
      (3 + 6 * RQCD) * (1 - 9 * Bl) = 6 * (RQCD - 1) ∧
      (1 < RQCD → 2 < 3 * Bhad ∧ 9 * Bl < 1)) := by
  have hGhad2 : Ghad = 2 * Nc * RQCD * Gl := by
    rw [hGhad, hRow1, hRow2]
    ring
  have hGhad_pos : 0 < Ghad := by
    rw [hGhad2]
    have h2Nc : 0 < 2 * Nc := by linarith
    exact mul_pos (mul_pos h2Nc hRQCD) hGl
  have hGW_pos : 0 < GW := by linarith
  have hGW_ne : GW ≠ 0 := ne_of_gt hGW_pos
  have hsum : 3 * Bl + Bhad = 1 := by
    have hmul : GW * (3 * Bl + Bhad) = GW * 1 := by
      linear_combination 3 * hBl + hBhad - hGW
    exact mul_left_cancel₀ hGW_ne hmul
  have hBl_pos : 0 < Bl := by
    by_contra hle
    have h1 : Bl ≤ 0 := not_lt.mp hle
    have hprod : GW * Bl ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hGW_pos) h1
    linarith
  have hBhad_pos : 0 < Bhad := by
    by_contra hle
    have h1 : Bhad ≤ 0 := not_lt.mp hle
    have hprod : GW * Bhad ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hGW_pos) h1
    linarith
  have h3Bl_lt1 : 3 * Bl < 1 := by linarith
  have hBhad_lt1 : Bhad < 1 := by linarith
  have hNc3 : Nc = 3 →
      (3 + 6 * RQCD) * (3 * Bhad - 2) = 6 * (RQCD - 1) ∧
      (3 + 6 * RQCD) * (1 - 9 * Bl) = 6 * (RQCD - 1) ∧
      (1 < RQCD → 2 < 3 * Bhad ∧ 9 * Bl < 1) := by
    intro hN3
    have hGl_ne : Gl ≠ 0 := ne_of_gt hGl
    have hGW3 : GW = (3 + 6 * RQCD) * Gl := by
      rw [hGW, hGhad2, hN3]; ring
    have hGhad3 : Ghad = 6 * RQCD * Gl := by
      rw [hGhad2, hN3]; ring
    have hBhad_id : (3 + 6 * RQCD) * Bhad = 6 * RQCD := by
      have hmul : Gl * ((3 + 6 * RQCD) * Bhad) = Gl * (6 * RQCD) := by
        linear_combination hBhad - Bhad * hGW3 + hGhad3
      exact mul_left_cancel₀ hGl_ne hmul
    have hBl_id : (3 + 6 * RQCD) * Bl = 1 := by
      have hmul : Gl * ((3 + 6 * RQCD) * Bl) = Gl * 1 := by
        linear_combination hBl - Bl * hGW3
      exact mul_left_cancel₀ hGl_ne hmul
    have hshift_had : (3 + 6 * RQCD) * (3 * Bhad - 2) = 6 * (RQCD - 1) := by
      linear_combination 3 * hBhad_id
    have hshift_l : (3 + 6 * RQCD) * (1 - 9 * Bl) = 6 * (RQCD - 1) := by
      linear_combination -9 * hBl_id
    have hdir : 1 < RQCD → 2 < 3 * Bhad ∧ 9 * Bl < 1 := by
      intro hR1
      have hden : 0 < 3 + 6 * RQCD := by linarith
      have hhad_gt : 2 < 3 * Bhad := by
        by_contra hle
        have h1 : 3 * Bhad - 2 ≤ 0 := by linarith
        have hprod : (3 + 6 * RQCD) * (3 * Bhad - 2) ≤ 0 :=
          mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) h1
        linarith
      have hl_lt : 9 * Bl < 1 := by
        by_contra hle
        have h1 : 1 - 9 * Bl ≤ 0 := by linarith
        have hprod : (3 + 6 * RQCD) * (1 - 9 * Bl) ≤ 0 :=
          mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) h1
        linarith
      exact ⟨hhad_gt, hl_lt⟩
    exact ⟨hshift_had, hshift_l, hdir⟩
  exact ⟨hsum, ⟨hBl_pos, h3Bl_lt1⟩, ⟨hBhad_pos, hBhad_lt1⟩, hGhad2, hNc3⟩

/-- Exact tree-level `N_c = 3` vs `N_c = 1` color discrimination in W-boson branching fractions
    (with `S_CKM = 2`, `R_QCD = 1`):
    - `N_c = 3`: `9 * Bl3 = 1` (`1/9`), `3 * Bhad3 = 2` (`2/3`),
    - `N_c = 1`: `5 * Bl1 = 1` (`1/5`), `5 * Bhad1 = 2` (`2/5`),
    - Strict ordering: `Bhad1 < Bhad3` (`15 * (Bhad3 - Bhad1) = 4 > 0`) and
      `Bl3 < Bl1` (`45 * (Bl1 - Bl3) = 4 > 0`). -/
theorem w_boson_tree_level_color_discrimination_nc3_vs_nc1
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Bl3 Bhad3 Bl1 Bhad1 : R)
    (hBl3 : 9 * Bl3 = 1) (hBhad3 : 3 * Bhad3 = 2)
    (hBl1 : 5 * Bl1 = 1) (hBhad1 : 5 * Bhad1 = 2) :
    (3 * Bl3 + Bhad3 = 1) ∧
    (3 * Bl1 + Bhad1 = 1) ∧
    (15 * (Bhad3 - Bhad1) = 4) ∧
    (45 * (Bl1 - Bl3) = 4) ∧
    (Bhad1 < Bhad3) ∧
    (Bl3 < Bl1) := by
  have hsum3 : 3 * Bl3 + Bhad3 = 1 := by linarith
  have hsum1 : 3 * Bl1 + Bhad1 = 1 := by linarith
  have hdiff_had : 15 * (Bhad3 - Bhad1) = 4 := by
    linear_combination 5 * hBhad3 - 3 * hBhad1
  have hdiff_l : 45 * (Bl1 - Bl3) = 4 := by
    linear_combination 9 * hBl1 - 5 * hBl3
  have hhad_lt : Bhad1 < Bhad3 := by linarith
  have hl_lt : Bl3 < Bl1 := by linarith
  exact ⟨hsum3, hsum1, hdiff_had, hdiff_l, hhad_lt, hl_lt⟩

/-! ## Section 3: Nonvacuity Witnesses & Wave-31 Capstone Package -/

/-- Concrete integer satisfiability witnesses confirming every Wave-31 hypothesis is nonvacuous. -/
theorem nonvacuity_int_witnesses :
    (∃ T W : ℤ, 0 < T ∧ 0 < W ∧ 2 * W < T) ∧
    (∃ T W B K : ℤ, 0 < T ∧ 0 < W ∧ 0 < B ∧ 0 < K ∧ W < T + B ∧
      K ^ 2 = (T - W - B) ^ 2 - 4 * W * B) ∧
    (∃ Gl Nc RQCD : ℤ, 0 < Gl ∧ Nc = 3 ∧ 1 < RQCD) := by
  refine ⟨⟨5, 2, by decide, by decide, by decide⟩, ?_, ⟨226, 3, 2, by decide, rfl, by decide⟩⟩
  refine ⟨10, 4, 1, 3, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Unified Wave-31 capstone packaging top-quark longitudinal dominance, finite-`m_b` chirality
    product, and W-boson CKM-unitarity + `N_c = 3` QCD branching shift. -/
theorem wave31_top_helicity_and_w_boson_capstone_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (T W B K F0 FL FR : R)
    (hT : 0 < T) (hW : 0 < W) (hTW : 2 * W < T)
    (hF0 : (T + 2 * W) * F0 = T)
    (hFL : (T + 2 * W) * FL = 2 * W)
    (hFR : (T + 2 * W) * FR = 0)
    (hK2 : K ^ 2 = (T - W - B) ^ 2 - 4 * W * B)
    (Gl Uud Uus Uub Ucd Ucs Ucb RQCD Ghad GW Bl Bhad : R)
    (hGl : 0 < Gl) (hR1 : 1 < RQCD)
    (hRow1 : Uud + Uus + Uub = 1) (hRow2 : Ucd + Ucs + Ucb = 1)
    (hGhad : Ghad = 3 * ((Uud + Uus + Uub) + (Ucd + Ucs + Ucb)) * RQCD * Gl)
    (hGW : GW = 3 * Gl + Ghad)
    (hBl : GW * Bl = Gl) (hBhad : GW * Bhad = Ghad) :
    (F0 + FL + FR = 1 ∧ 1 < 2 * F0 ∧ FL < F0) ∧
    (W * (T + B - W + K) * (W * (T + B - W - K)) = 4 * W ^ 2 * T * B) ∧
    (3 * Bl + Bhad = 1 ∧ 2 < 3 * Bhad ∧ 9 * Bl < 1) := by
  have h1 := top_helicity_born_simplex_and_longitudinal_dominance T W F0 FL FR hT hW hF0 hFL hFR
  have h2 := top_helicity_finite_mb_kallen_chirality_identity T W B K hK2
  have hRQCD : 0 < RQCD := by linarith
  have h3 := w_boson_branching_simplex_ckm_unitarity_and_qcd_shift
    Gl 3 Uud Uus Uub Ucd Ucs Ucb RQCD Ghad GW Bl Bhad
    hGl (by have h01 : (0 : R) < 1 := zero_lt_one; linarith) hRQCD hRow1 hRow2 hGhad hGW hBl hBhad
  have h3c := h3.2.2.2.2 rfl
  have h3d := h3c.2.2 hR1
  exact ⟨⟨h1.1, h1.2.2.2.2.1.mp hTW, h1.2.2.2.2.2.mp hTW⟩, h2.1, ⟨h3.1, h3d.1, h3d.2⟩⟩

end QOU.StandardModel.TopHelicityAndWBosonDecaysBridge
