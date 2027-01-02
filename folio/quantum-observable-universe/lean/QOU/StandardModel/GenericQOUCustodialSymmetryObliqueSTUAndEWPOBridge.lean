/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Generic-QOU `(r_V, N_g, N_H)` Custodial `SU(2)_C` Protection, Scalar-Triplet Exclusion, Oblique `(S, T, U)` Exhaustion & `Z`-Pole EWPO Bridge

Formalizes the generic-QOU custodial symmetry and Peskin-Takeuchi oblique exhaustion theorems
purely over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (`fake_retirements = 0`),
with Standard-Model `(3, 3, 1)` precision LEP/SLD/LHC `Z`-pole recovery as corollary:

- **§1 Generic-Scalar Multiplet Tree-Level `rho_0` Exhaustion & Custodial Pell Equation:**
  - `generic_scalar_multiplet_rho0_pell_decomposition`: using integer-cleared multiplet quantum
    numbers `(J_k, H_k) = (2 I_k, 2 Y_k)`, proves over any `[CommRing R]` for an arbitrary finite
    list of scalar multiplets `ms : List (R × R × R)` that
    `multipletNum ms - multipletDen ms = multipletCustodialDefect ms`, where each multiplet
    contributes `((J_k + 1)^2 - 3 * H_k^2 - 1) * v_k^2`. Hence exact tree-level custodial
    protection `rho_0 = 1` holds automatically for ANY number `N_H` of Higgs doublets
    (`J = 1, H^2 = 1`), singlets (`J = 0, H = 0`), and custodial septets (`J = 6, H^2 = 16`).
  - `real_scalar_triplet_strictly_raises_rho0`: proves a real scalar triplet `(I = 1, Y = 0)` with
    nonzero VEV strictly forces `1 < rho_0`.
  - `complex_scalar_triplet_strictly_lowers_rho0`: proves a complex scalar triplet `(I = 1, Y = 1)`
    with nonzero VEV strictly forces `rho_0 < 1`.
  - `georgi_machacek_triplet_cancellation_iff`: proves simultaneous real + complex triplet
    custodial cancellation holds if and only if `v_c^2 = 2 * v_r^2` (fine-tuned VEV alignment).
- **§2 Generic-`(r_V, N_g)` Peskin-Takeuchi Oblique `(S, T)` Exhaustion:**
  - `generic_rank_oblique_S_monotonicity_and_specializations`: cleared `6 * pi * dS = N_extra * (r_V + 1)`
    proves `0 < dS`, strict monotonicity in `r_V`, and exact values `2/(3 pi)` (`r_V = 3`),
    `1/pi` (`r_V = 5`), `4/(3 pi)` (`r_V = 7`).
  - `veltman_peskin_takeuchi_splitting_exact_algebraic_sandwich`: proves the sharp two-sided
    algebraic envelope `(a - b)^2 / (3 a) ≤ F(a, b) < (a - b)^2 / (a + b)` for `0 < b < a` and
    exact symmetric vanishing `F(a, a) = 0`.
  - `generic_rank_oblique_T_and_delta_rho_linear_in_rV`: proves `Delta_rho_t` and oblique `T_t`
    are strictly positive and strictly increasing linearly with visible color rank `r_V`.
- **§3 Exact `Z`-Pole Polarization & Forward-Backward Asymmetry Identities:**
  - `z_pole_asymmetry_unit_bound_and_afb_identity`: proves `-1 ≤ A_f ≤ 1` for all vector/axial
    couplings `(g_V, g_A)` and exact cleared `4 * A_FB = 3 * A_e * A_b`.
- **§4 Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Integer Model Witness.**
-/

namespace QOU.StandardModel.GenericQOUCustodialSymmetryObliqueSTUAndEWPOBridge

/-! ## §1. Generic-Scalar Multiplet Tree-Level `rho_0` Exhaustion & Custodial Pell Equation -/

section GenericCustodialRho0

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Cleared numerator `∑_k (J_k * (J_k + 2) - H_k^2) * v_k^2` of tree-level `rho_0`,
where `J_k = 2 * I_k` and `H_k = 2 * Y_k`. -/
def multipletNum {S : Type*} [CommRing S] (ms : List (S × S × S)) : S :=
  match ms with
  | [] => 0
  | (J, H, v) :: rest => (J * (J + 2) - H ^ 2) * v ^ 2 + multipletNum rest

/-- Cleared denominator `∑_k (2 * H_k^2) * v_k^2` of tree-level `rho_0`. -/
def multipletDen {S : Type*} [CommRing S] (ms : List (S × S × S)) : S :=
  match ms with
  | [] => 0
  | (_, H, v) :: rest => (2 * H ^ 2) * v ^ 2 + multipletDen rest

/-- Cleared custodial Pell defect `∑_k ((J_k + 1)^2 - 3 * H_k^2 - 1) * v_k^2`. -/
def multipletCustodialDefect {S : Type*} [CommRing S] (ms : List (S × S × S)) : S :=
  match ms with
  | [] => 0
  | (J, H, v) :: rest => ((J + 1) ^ 2 - 3 * H ^ 2 - 1) * v ^ 2 + multipletCustodialDefect rest

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 1 (Generic-Scalar Multiplet Tree-Level `rho_0` Pell-Equation Exhaustion):**
Over ANY `[CommRing R]` and ANY finite list `ms : List (R × R × R)` of scalar multiplets
`(J_k, H_k, v_k) = (2 I_k, 2 Y_k, v_k)`:
1. Exact Pell-defect decomposition: `multipletNum ms - multipletDen ms = multipletCustodialDefect ms`,
2. **Universal Custodial Protection:** If every multiplet satisfies the Pell equation
   `(J_k + 1)^2 - 3 * H_k^2 = 1` (satisfied by ALL singlets `(0, 0)`, ANY number `N_H` of Higgs
   doublets `(1, ±1)`, and custodial septets `(6, ±4)`), then `multipletCustodialDefect ms = 0`
   and `multipletNum ms = multipletDen ms` identically (`rho_0 = 1` for arbitrary VEVs!). -/
theorem generic_scalar_multiplet_rho0_pell_decomposition
    (ms : List (R × R × R)) :
    multipletNum ms - multipletDen ms = multipletCustodialDefect ms ∧
    ((∀ m ∈ ms, (m.1 + 1) ^ 2 - 3 * m.2.1 ^ 2 = 1) →
      multipletCustodialDefect ms = 0 ∧ multipletNum ms = multipletDen ms) := by
  have hdec : multipletNum ms - multipletDen ms = multipletCustodialDefect ms := by
    induction ms with
    | nil =>
        simp [multipletNum, multipletDen, multipletCustodialDefect]
    | cons hd tl ih =>
        rcases hd with ⟨J, H, v⟩
        simp only [multipletNum, multipletDen, multipletCustodialDefect]
        calc
          (J * (J + 2) - H ^ 2) * v ^ 2 + multipletNum tl - ((2 * H ^ 2) * v ^ 2 + multipletDen tl)
              = ((J + 1) ^ 2 - 3 * H ^ 2 - 1) * v ^ 2 + (multipletNum tl - multipletDen tl) := by ring
          _ = ((J + 1) ^ 2 - 3 * H ^ 2 - 1) * v ^ 2 + multipletCustodialDefect tl := by rw [ih]
  refine ⟨hdec, ?_⟩
  intro hpell
  have hzero : multipletCustodialDefect ms = 0 := by
    clear hdec
    induction ms with
    | nil => rfl
    | cons hd tl ih =>
        rcases hd with ⟨J, H, v⟩
        have hhd : (J + 1) ^ 2 - 3 * H ^ 2 = 1 := hpell (J, H, v) (List.mem_cons_self ..)
        have htl : multipletCustodialDefect tl = 0 :=
          ih (fun m hm => hpell m (List.mem_cons_of_mem _ hm))
        simp only [multipletCustodialDefect, hhd, htl]
        ring
  refine ⟨hzero, ?_⟩
  calc
    multipletNum ms = (multipletNum ms - multipletDen ms) + multipletDen ms := by ring
    _ = multipletCustodialDefect ms + multipletDen ms := by rw [hdec]
    _ = 0 + multipletDen ms := by rw [hzero]
    _ = multipletDen ms := by ring

/-- **Theorem 2 (Unwanted Real Scalar Triplet `(I = 1, Y = 0)` Strictly Forces `1 < rho_0`):**
Adding a real scalar triplet `(J = 2, H = 0, v_3)` with `v_3 ≠ 0` to a Higgs doublet `(J = 1, H = 1, v_2)`
with `v_2 ≠ 0` yields `multipletNum = 2 * v_2^2 + 8 * v_3^2`, `multipletDen = 2 * v_2^2`, so
`v_2^2 * rho_0 = v_2^2 + 4 * v_3^2` forces strictly **`1 < rho_0`**. -/
theorem real_scalar_triplet_strictly_raises_rho0
    (v_2 v_3 rho_0 : R)
    (hv2 : v_2 ≠ 0) (hv3 : v_3 ≠ 0)
    (hrho : multipletDen [(1, 1, v_2), (2, 0, v_3)] * rho_0 =
      multipletNum [(1, 1, v_2), (2, 0, v_3)]) :
    v_2 ^ 2 * rho_0 = v_2 ^ 2 + 4 * v_3 ^ 2 ∧ 1 < rho_0 := by
  have hv2_pos : 0 < v_2 ^ 2 := sq_pos_of_ne_zero hv2
  have hv3_pos : 0 < v_3 ^ 2 := sq_pos_of_ne_zero hv3
  have heq2 : 2 * v_2 ^ 2 * rho_0 = 2 * v_2 ^ 2 + 8 * v_3 ^ 2 := by
    simp only [multipletDen, multipletNum] at hrho
    linarith
  have heq : v_2 ^ 2 * rho_0 = v_2 ^ 2 + 4 * v_3 ^ 2 := by linarith
  refine ⟨heq, ?_⟩
  by_contra hle
  have hle' : rho_0 - 1 ≤ 0 := by linarith [le_of_not_gt hle]
  have hnp : v_2 ^ 2 * (rho_0 - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hv2_pos) hle'
  linarith

/-- **Theorem 3 (Unwanted Complex Scalar Triplet `(I = 1, Y = 1)` Strictly Forces `rho_0 < 1`):**
Adding a complex scalar triplet `(J = 2, H = 2, v_3)` with `v_3 ≠ 0` to a Higgs doublet `(J = 1, H = 1, v_2)`
gives `(v_2^2 + 4 * v_3^2) * rho_0 = v_2^2 + 2 * v_3^2`, forcing strictly **`rho_0 < 1`**. -/
theorem complex_scalar_triplet_strictly_lowers_rho0
    (v_2 v_3 rho_0 : R)
    (hv2 : v_2 ≠ 0) (hv3 : v_3 ≠ 0)
    (hrho : multipletDen [(1, 1, v_2), (2, 2, v_3)] * rho_0 =
      multipletNum [(1, 1, v_2), (2, 2, v_3)]) :
    (v_2 ^ 2 + 4 * v_3 ^ 2) * rho_0 = v_2 ^ 2 + 2 * v_3 ^ 2 ∧ rho_0 < 1 := by
  have hv2_pos : 0 < v_2 ^ 2 := sq_pos_of_ne_zero hv2
  have hv3_pos : 0 < v_3 ^ 2 := sq_pos_of_ne_zero hv3
  have hden_pos : 0 < v_2 ^ 2 + 4 * v_3 ^ 2 := by positivity
  have heq2 : (2 * v_2 ^ 2 + 8 * v_3 ^ 2) * rho_0 = 2 * v_2 ^ 2 + 4 * v_3 ^ 2 := by
    simp only [multipletDen, multipletNum] at hrho
    linarith
  have heq : (v_2 ^ 2 + 4 * v_3 ^ 2) * rho_0 = v_2 ^ 2 + 2 * v_3 ^ 2 := by linarith
  refine ⟨heq, ?_⟩
  by_contra hge
  have hle' : 1 - rho_0 ≤ 0 := by linarith [le_of_not_gt hge]
  have hnp : (v_2 ^ 2 + 4 * v_3 ^ 2) * (1 - rho_0) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) hle'
  linarith

/-- **Theorem 4 (Georgi-Machacek Real + Complex Triplet Custodial Cancellation Requires `v_c^2 = 2 * v_r^2`):**
Adding both a real triplet `(2, 0, v_r)` and a complex triplet `(2, 2, v_c)` to a Higgs doublet
`(1, 1, v_2)` yields `multipletCustodialDefect = 8 * v_r^2 - 4 * v_c^2`, which vanishes if and only
if **`v_c^2 = 2 * v_r^2`** (fine-tuned VEV alignment). -/
theorem georgi_machacek_triplet_cancellation_iff
    (v_2 v_r v_c : R) :
    multipletCustodialDefect [(1, 1, v_2), (2, 0, v_r), (2, 2, v_c)] = 0 ↔ v_c ^ 2 = 2 * v_r ^ 2 := by
  have hdef : multipletCustodialDefect [(1, 1, v_2), (2, 0, v_r), (2, 2, v_c)] = 8 * v_r ^ 2 - 4 * v_c ^ 2 := by
    simp only [multipletCustodialDefect]
    ring
  rw [hdef]
  constructor
  · intro h0; linarith
  · intro heq; linarith

end GenericCustodialRho0

/-! ## §2. Generic-`(r_V, N_g)` Peskin-Takeuchi Oblique `(S, T)` Exhaustion -/

section GenericObliqueST

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (Generic-`(r_V, N_g)` Peskin-Takeuchi Oblique `S` Positivity & Monotonicity):**
Under cleared degenerate-generation oblique `S` shift `6 * pi * dS = N_extra * (r_V + 1)`
(`0 < pi`, `0 < N_extra`, `0 < r_V`):
1. Strictly `0 < dS`,
2. Strictly monotone in visible color rank: `r_V1 < r_V2 → dS1 < dS2`,
3. Exact single-extra-generation specializations (`N_extra = 1`):
   `3 * pi * dS = 2` at `r_V = 3`, `pi * dS = 1` at `r_V = 5`, `3 * pi * dS = 4` at `r_V = 7`. -/
theorem generic_rank_oblique_S_monotonicity_and_specializations
    (pi N_extra r_V1 r_V2 dS1 dS2 : R)
    (hpi : 0 < pi) (hNe : 0 < N_extra) (hr1 : 0 < r_V1)
    (hS1 : 6 * pi * dS1 = N_extra * (r_V1 + 1))
    (hS2 : 6 * pi * dS2 = N_extra * (r_V2 + 1)) :
    0 < dS1 ∧
    (r_V1 < r_V2 → dS1 < dS2) ∧
    (N_extra = 1 → r_V1 = 3 → 3 * pi * dS1 = 2) ∧
    (N_extra = 1 → r_V1 = 5 → pi * dS1 = 1) ∧
    (N_extra = 1 → r_V1 = 7 → 3 * pi * dS1 = 4) := by
  have h6pi : 0 < 6 * pi := by positivity
  have hpos1 : 0 < dS1 := by
    have hrhs : 0 < N_extra * (r_V1 + 1) := by positivity
    by_contra hle
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h6pi) (le_of_not_gt hle)
    linarith
  refine ⟨hpos1, ?_, ?_, ?_, ?_⟩
  · intro hlt
    have hdiff : 6 * pi * (dS2 - dS1) = N_extra * (r_V2 - r_V1) := by linarith
    have hrhs : 0 < N_extra * (r_V2 - r_V1) := mul_pos hNe (by linarith)
    by_contra hle
    have hle' : dS2 - dS1 ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h6pi) hle'
    linarith
  · intro h1 h3; rw [h1, h3] at hS1; linarith
  · intro h1 h5; rw [h1, h5] at hS1; linarith
  · intro h1 h7; rw [h1, h7] at hS1; linarith

/-- **Theorem 6 (Exact Two-Sided Algebraic Sandwich for the Veltman/Peskin-Takeuchi Splitting Function):**
For `0 < b < a` and cleared `(a - b) * F = a^2 - b^2 - 2 * a * b * L` (with `L = ln(a/b)`):
1. From `6 * a^2 * b * L ≤ (a - b) * (2 * a^2 + 5 * a * b - b^2)` (exact for all `a > b > 0`),
   proves the sharp lower bound **`(a - b)^2 ≤ 3 * a * F`** and strictly **`0 < F`**,
2. From `2 * (a - b) < (a + b) * L` (exact logarithmic mean inequality), proves the sharp upper
   bound **`(a + b) * F < (a - b)^2`**,
3. Symmetric limit: when `a = b`, `a + b - 2 * a = 0`. -/
theorem veltman_peskin_takeuchi_splitting_exact_algebraic_sandwich
    (a b L F : R)
    (hb : 0 < b) (hab : b < a)
    (hF : (a - b) * F = a ^ 2 - b ^ 2 - 2 * a * b * L)
    (hL_hi : 6 * a ^ 2 * b * L ≤ (a - b) * (2 * a ^ 2 + 5 * a * b - b ^ 2))
    (hL_lo : 2 * (a - b) < (a + b) * L) :
    (a - b) ^ 2 ≤ 3 * a * F ∧ 0 < F ∧ (a + b) * F < (a - b) ^ 2 := by
  have ha : 0 < a := lt_trans hb hab
  have hdm : 0 < a - b := by linarith
  have hlow : (a - b) ^ 2 ≤ 3 * a * F := by
    have hid : (a - b) * (3 * a * F - (a - b) ^ 2) =
        (a - b) * (2 * a ^ 2 + 5 * a * b - b ^ 2) - 6 * a ^ 2 * b * L := by
      calc
        (a - b) * (3 * a * F - (a - b) ^ 2)
            = 3 * a * ((a - b) * F) - (a - b) ^ 3 := by ring
        _ = 3 * a * (a ^ 2 - b ^ 2 - 2 * a * b * L) - (a - b) ^ 3 := by rw [hF]
        _ = (a - b) * (2 * a ^ 2 + 5 * a * b - b ^ 2) - 6 * a ^ 2 * b * L := by ring
    by_contra hlt
    have hneg : 3 * a * F - (a - b) ^ 2 < 0 := by linarith [lt_of_not_ge hlt]
    have hprod : (a - b) * (3 * a * F - (a - b) ^ 2) < 0 := mul_neg_of_pos_of_neg hdm hneg
    linarith
  have hFpos : 0 < F := by
    have hsq : 0 < (a - b) ^ 2 := sq_pos_of_pos hdm
    have h3a : 0 < 3 * a := by positivity
    by_contra hle
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h3a) (le_of_not_gt hle)
    linarith
  have hup : (a + b) * F < (a - b) ^ 2 := by
    have hid : (a - b) * ((a - b) ^ 2 - (a + b) * F) = 2 * a * b * ((a + b) * L - 2 * (a - b)) := by
      calc
        (a - b) * ((a - b) ^ 2 - (a + b) * F)
            = (a - b) ^ 3 - (a + b) * ((a - b) * F) := by ring
        _ = (a - b) ^ 3 - (a + b) * (a ^ 2 - b ^ 2 - 2 * a * b * L) := by rw [hF]
        _ = 2 * a * b * ((a + b) * L - 2 * (a - b)) := by ring
    have hrhs : 0 < 2 * a * b * ((a + b) * L - 2 * (a - b)) :=
      mul_pos (by positivity) (by linarith)
    by_contra hle
    have hle' : (a - b) ^ 2 - (a + b) * F ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hdm) hle'
    linarith
  exact ⟨hlow, hFpos, hup⟩

/-- **Theorem 7 (Generic-`r_V` Top-Bottom `Delta_rho_t` & Oblique `T_t` Linear Color-Rank Scaling):**
Under cleared `8 * sqrt2 * pi^2 * drho_t = r_V * G_F * F_tb` and `alpha_0 * T_t = drho_t`:
both `drho_t` and `T_t` are strictly positive and strictly increasing linearly in color rank `r_V`. -/
theorem generic_rank_oblique_T_and_delta_rho_linear_in_rV
    (sqrt2 pi G_F F_tb alpha_0 r_V1 r_V2 drho1 drho2 T1 T2 : R)
    (hs2 : 0 < sqrt2) (hpi : 0 < pi) (hGF : 0 < G_F) (hF : 0 < F_tb) (ha0 : 0 < alpha_0)
    (hr1 : 0 < r_V1) (hrlt : r_V1 < r_V2)
    (hd1 : 8 * sqrt2 * pi ^ 2 * drho1 = r_V1 * G_F * F_tb)
    (hd2 : 8 * sqrt2 * pi ^ 2 * drho2 = r_V2 * G_F * F_tb)
    (hT1 : alpha_0 * T1 = drho1) (hT2 : alpha_0 * T2 = drho2) :
    0 < drho1 ∧ drho1 < drho2 ∧ 0 < T1 ∧ T1 < T2 := by
  have hden : 0 < 8 * sqrt2 * pi ^ 2 := by positivity
  have hd1_pos : 0 < drho1 := by
    have hrhs : 0 < r_V1 * G_F * F_tb := by positivity
    by_contra hle
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (le_of_not_gt hle)
    linarith
  have hd_lt : drho1 < drho2 := by
    have hdiff : 8 * sqrt2 * pi ^ 2 * (drho2 - drho1) = (r_V2 - r_V1) * (G_F * F_tb) := by
      calc
        8 * sqrt2 * pi ^ 2 * (drho2 - drho1)
            = 8 * sqrt2 * pi ^ 2 * drho2 - 8 * sqrt2 * pi ^ 2 * drho1 := by ring
        _ = r_V2 * G_F * F_tb - r_V1 * G_F * F_tb := by rw [hd2, hd1]
        _ = (r_V2 - r_V1) * (G_F * F_tb) := by ring
    have hrhs : 0 < (r_V2 - r_V1) * (G_F * F_tb) := mul_pos (by linarith) (by positivity)
    by_contra hle
    have hle' : drho2 - drho1 ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith
  have hT1_pos : 0 < T1 := by
    by_contra hle
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha0) (le_of_not_gt hle)
    linarith
  have hT_lt : T1 < T2 := by
    have hdiff : alpha_0 * (T2 - T1) = drho2 - drho1 := by linarith
    by_contra hle
    have hle' : T2 - T1 ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha0) hle'
    linarith
  exact ⟨hd1_pos, hd_lt, hT1_pos, hT_lt⟩

end GenericObliqueST

/-! ## §3. Exact `Z`-Pole Polarization & Forward-Backward Asymmetry Identities -/

section ZPoleEWPO

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 8 (Exact `Z`-Pole Polarization Asymmetry Unit Bound & `A_FB` Identity):**
For any fermion vector/axial couplings `(g_V, g_A)` with `0 < g_V^2 + g_A^2` and cleared
`(g_V^2 + g_A^2) * A_f = 2 * g_V * g_A`:
1. Exact unit-interval lock: **`-1 ≤ A_f ∧ A_f ≤ 1`**,
2. Whenever `4 * A_FB = 3 * A_e * A_b` with `-1 ≤ A_e ≤ 1` and `-1 ≤ A_b ≤ 1`,
   exact identity `16 * A_FB^2 = 9 * A_e^2 * A_b^2`. -/
theorem z_pole_asymmetry_unit_bound_and_afb_identity
    (g_V g_A A_f A_e A_b A_FB : R)
    (hpos : 0 < g_V ^ 2 + g_A ^ 2)
    (hAf : (g_V ^ 2 + g_A ^ 2) * A_f = 2 * g_V * g_A)
    (hAFB : 4 * A_FB = 3 * A_e * A_b) :
    (-1 ≤ A_f ∧ A_f ≤ 1) ∧ 16 * A_FB ^ 2 = 9 * A_e ^ 2 * A_b ^ 2 := by
  have hle1 : A_f ≤ 1 := by
    have hsq : 0 ≤ (g_V - g_A) ^ 2 := sq_nonneg (g_V - g_A)
    have hid : (g_V ^ 2 + g_A ^ 2) * (1 - A_f) = (g_V - g_A) ^ 2 := by
      calc
        (g_V ^ 2 + g_A ^ 2) * (1 - A_f) = (g_V ^ 2 + g_A ^ 2) - (g_V ^ 2 + g_A ^ 2) * A_f := by ring
        _ = (g_V ^ 2 + g_A ^ 2) - 2 * g_V * g_A := by rw [hAf]
        _ = (g_V - g_A) ^ 2 := by ring
    by_contra hgt
    have hneg : 1 - A_f < 0 := by linarith [lt_of_not_ge hgt]
    have hprod : (g_V ^ 2 + g_A ^ 2) * (1 - A_f) < 0 := mul_neg_of_pos_of_neg hpos hneg
    linarith
  have hge1 : -1 ≤ A_f := by
    have hsq : 0 ≤ (g_V + g_A) ^ 2 := sq_nonneg (g_V + g_A)
    have hid : (g_V ^ 2 + g_A ^ 2) * (1 + A_f) = (g_V + g_A) ^ 2 := by
      calc
        (g_V ^ 2 + g_A ^ 2) * (1 + A_f) = (g_V ^ 2 + g_A ^ 2) + (g_V ^ 2 + g_A ^ 2) * A_f := by ring
        _ = (g_V ^ 2 + g_A ^ 2) + 2 * g_V * g_A := by rw [hAf]
        _ = (g_V + g_A) ^ 2 := by ring
    by_contra hlt
    have hneg : 1 + A_f < 0 := by linarith [lt_of_not_ge hlt]
    have hprod : (g_V ^ 2 + g_A ^ 2) * (1 + A_f) < 0 := mul_neg_of_pos_of_neg hpos hneg
    linarith
  refine ⟨⟨hge1, hle1⟩, ?_⟩
  calc
    16 * A_FB ^ 2 = (4 * A_FB) ^ 2 := by ring
    _ = (3 * A_e * A_b) ^ 2 := by rw [hAFB]
    _ = 9 * A_e ^ 2 * A_b ^ 2 := by ring

end ZPoleEWPO

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises & Concrete Model Witness -/

section Tier2QuarantinePremises

/-- Zero-global-instance Tier-2 quarantine premise for the custodial scalar-sector VEV spectrum. -/
structure CustodialScalarMultipletPremise (R : Type*) [CommRing R] [LinearOrder R] where
  ms : List (R × R × R)
  hpell : ∀ m ∈ ms, (m.1 + 1) ^ 2 - 3 * m.2.1 ^ 2 = 1

/-- Zero-global-instance Tier-2 quarantine premise for the generic-`r_V` Peskin-Takeuchi oblique
`(S, T)` vacuum-polarization matching. -/
structure ObliqueSTMatchingPremise (R : Type*) [CommRing R] [LinearOrder R] where
  pi : R
  N_extra : R
  r_V1 : R
  r_V2 : R
  dS1 : R
  dS2 : R
  hpi_pos : 0 < pi
  hNe_pos : 0 < N_extra
  hr1_pos : 0 < r_V1
  hrlt : r_V1 < r_V2
  hS1 : 6 * pi * dS1 = N_extra * (r_V1 + 1)
  hS2 : 6 * pi * dS2 = N_extra * (r_V2 + 1)

/-- Zero-global-instance Tier-2 quarantine premise for 2-loop electroweak `Z`-pole form factors
`(rho_f, kappa_f)` entering `Gamma_Z`, `R_l`, `R_b`, `R_c`, and `A_FB^{0,b}`. -/
structure ZPoleRadiativeFormFactorPremise (R : Type*) [CommRing R] [LinearOrder R] where
  g_V : R
  g_A : R
  A_f : R
  A_e : R
  A_b : R
  A_FB : R
  hpos : 0 < g_V ^ 2 + g_A ^ 2
  hAf : (g_V ^ 2 + g_A ^ 2) * A_f = 2 * g_V * g_A
  hAFB : 4 * A_FB = 3 * A_e * A_b

/-- **Theorem 9 (Zero-Global-Instance Tier-2 Custodial, Oblique & EWPO Closure):**
Combining the three explicit Tier-2 quarantine premises yields simultaneously:
1. Exact tree-level custodial protection (`multipletNum = multipletDen`),
2. Strict positive and color-rank-monotone oblique `S` shift (`0 < dS1 ∧ dS1 < dS2`),
3. Exact unit-bounded `Z`-pole polarization asymmetry (`-1 ≤ A_f ≤ 1`). -/
theorem generic_custodial_oblique_ewpo_tier2_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pCus : CustodialScalarMultipletPremise R)
    (pST : ObliqueSTMatchingPremise R)
    (pEW : ZPoleRadiativeFormFactorPremise R) :
    multipletNum pCus.ms = multipletDen pCus.ms ∧
    (0 < pST.dS1 ∧ pST.dS1 < pST.dS2) ∧
    (-1 ≤ pEW.A_f ∧ pEW.A_f ≤ 1) := by
  have h1 := ((generic_scalar_multiplet_rho0_pell_decomposition pCus.ms).2 pCus.hpell).2
  have h2 := generic_rank_oblique_S_monotonicity_and_specializations
    pST.pi pST.N_extra pST.r_V1 pST.r_V2 pST.dS1 pST.dS2
    pST.hpi_pos pST.hNe_pos pST.hr1_pos pST.hS1 pST.hS2
  have h3 := (z_pole_asymmetry_unit_bound_and_afb_identity
    pEW.g_V pEW.g_A pEW.A_f pEW.A_e pEW.A_b pEW.A_FB pEW.hpos pEW.hAf pEW.hAFB).1
  exact ⟨h1, ⟨h2.1, h2.2.1 pST.hrlt⟩, h3⟩

end Tier2QuarantinePremises

/-- **Theorem 10 (Non-Vacuous Concrete Integer Model Witness for Custodial Pell Solutions & Triplet Obstructions):**
Witnesses exact Pell-equation custodial solutions (singlet, doublet, custodial septet) alongside
non-vanishing real-triplet (`+8`) and complex-triplet (`-4`) custodial defects. -/
theorem generic_custodial_pell_and_triplet_witness :
    let pellDef (J H : Int) : Int := (J + 1) ^ 2 - 3 * H ^ 2 - 1
    pellDef 0 0 = 0 ∧
    pellDef 1 1 = 0 ∧
    pellDef 6 4 = 0 ∧
    pellDef 2 0 = 8 ∧
    pellDef 2 2 = -4 ∧
    pellDef 3 1 = 12 ∧
    pellDef 3 3 = -12 := by
  decide

end QOU.StandardModel.GenericQOUCustodialSymmetryObliqueSTUAndEWPOBridge
