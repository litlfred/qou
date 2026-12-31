/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# F26 Stage-2 Geometric Attack: Exact `A_4^*` Simplicial Regge–Einstein–Hilbert Hinge Action vs. Christ–Friedberg–Lee Wilson Plaquette Action

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`;
zero placeholders, zero custom axioms, field-free, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`,
zero `Classical`, zero global instances, zero measured numerical literals) algebraic formalization
of the 4D `A_4^*` Delaunay–Voronoi simplicial geometry and its exact Regge–Einstein–Hilbert vs.
Wilson Yang–Mills coupling ratio:

1. **Section 1 — Exact 4D `A_4^*` Delaunay & Voronoi Permutohedron `Π_4` Combinatorics:**
   - Delaunay triangulation `f`-vector per unit cell `(N_0, N_1, N_2, N_3, N_4) = (1, 15, 50, 60, 24)`
     with exact 4-torus Euler characteristic `1 - 15 + 50 - 60 + 24 = 0` and Dehn–Sommerville
     identity `2 * 60 = 5 * 24`.
   - Dual Voronoi permutohedron `Π_4` `f`-vector `(f_0, f_1, f_2, f_3) = (120, 240, 150, 30)` with
     exact 3-sphere Euler characteristic `120 - 240 + 150 - 30 = 0`, exact cell-duality incidences
     `(2*15=30, 3*50=150, 4*60=240, 5*24=120)`, and cleared 4-simplex / cell volume locks
     `24 * V_simplex = V_cell`, `s5 * V_cell = a^4` (`s5^2 = 5`).
2. **Section 2 — Exact `ℚ(√5)` Hodge-Star `3 : 1` Ratio, `6 V_cell` Bivector Volume Sum Rule, &
   Exact Constant-Curvature Regge Continuum Limit:**
   - Orbit I (`20` triangles/cell, dual to `20` regular hexagons of `Π_4`): `10 A_I = √3 √5 a^2`,
     `25 A_I^* = 3 √3 a^2` ⇒ exact `√3`-free Hodge-star weight `25 w_I = 6 √5`.
   - Orbit II (`30` triangles/cell, dual to `30` squares of `Π_4`): `5 A_II = √5 a^2`,
     `25 A_II^* = 2 a^2` ⇒ exact Hodge-star weight `25 w_II = 2 √5`.
   - Proves the exact **`3 : 1`** Voronoi Hodge-star ratio `25 w_I = 3 (25 w_II)`, the exact total
     CFL Wilson weight `25 W_CFL = 180 √5` (`625 W_CFL^2 = 162000`), the exact `√5`-free
     Regge–Wilson area ratio `25 W_CFL a^2 = 15 (3 - √3) (sum A_h)`, the exact 4D bivector
     volume sum rule `250 sum (A_h A_h^*) = 1500 V_cell` (i.e. `sum A_h A_h^* = 6 V_cell`),
     and exact continuum recovery `2 M_Pl_bar^2 sum (A_h ε_h) = M_Pl_bar^2 R V_cell` at constant
     curvature (`ε_h = K A_h^*`, `R = 12 K`).
3. **Section 3 — Cleared `A_4^*` Regge–Wilson Action Equipartition & Dynkin Scaling:**
   - Equating the discrete Regge hinge coefficient against the CFL Wilson plaquette coefficient on
     the same `A_4^*` unit cell yields `4 π T_R Σ_R M_Pl_bar^2 = W_CFL u_GUT Λ_cell^2` and
     `T_R Σ_R M_Pl^2 = 2 W_CFL u_GUT Λ_cell^2`.
4. **Section 4 — Tree-Level Square-Root Obstruction Theorem & Dynkin Monotonicity:**
   - Over `[LinearOrder R] [IsStrictOrderedRing R]`, proves that for `3 < π`, `u_GUT < 50`,
     `W_CFL < Σ_R`, and any GUT representation with `1 ≤ 2 T_R` (`SU(5)` `5`, `SO(10)` `10/16/45`),
     tree-level `A_4^*` Regge–Wilson equipartition obeys the strict ceiling `M_Pl_bar^2 < 9 Λ_cell^2`
     (`M_Pl_bar < 3 Λ_cell`), mathematically unable to bridge `R_bar_UV ∈ [68.5, 500.5]` without
     a separate scale separation `Λ_cell ≫ M_GUT` or non-equipartition mechanism, and proves
     strict Dynkin-index suppression (`T_1 < T_2 → M_Pl_bar_2^2 < M_Pl_bar_1^2`).
5. **Section 5 — `q`-Deformed Aether-Cell Dressing Ladder (`[2]_q, [3]_q, S_{cell,4}, ℏ_q^2`) &
   Quadratic `G_N` Amplification:**
   - Proves `2 < [2]_q < [3]_q`, `inv_S4 = q * inv_hb2`, and the strict hierarchy
     `0 < inv_hb2 < inv_S4 < [2]_q * inv_S4 < [3]_q * inv_S4`, plus exact quadratic `G_N`
     sensitivity `G_N_pred * R_cand^2 = G_N_obs * R_bar_UV^2`.
6. **Section 6 — Bundled `A4StarReggeWilsonBridge` Structure & Non-Vacuous `ℤ` Witness.**
-/

namespace QOU.StandardModel.F26A4StarReggeHilbertVsWilsonActionBridge

/-! ## Section 1: Exact 4D `A_4^*` Delaunay & Voronoi Permutohedron `Π_4` Combinatorics -/

section A4StarCombinatoricsRing

variable {R : Type*} [CommRing R]

/-- **Theorem 1.1 (Exact 4D `A_4^*` Delaunay / Voronoi `f`-Vector & Incidence Duality):**
Over any `[CommRing R]`, the 4D `A_4^*` Delaunay triangulation per unit cell
`(N_0, N_1, N_2, N_3, N_4) = (1, 15, 50, 60, 24)` and the dual Voronoi permutohedron `Π_4`
`(f_0, f_1, f_2, f_3) = (120, 240, 150, 30)` satisfy:
1. Exact 4-torus Euler characteristic `N_0 - N_1 + N_2 - N_3 + N_4 = 0`;
2. Exact 3-sphere permutohedron Euler characteristic `f_0 - f_1 + f_2 - f_3 = 0`;
3. Exact 4D Dehn–Sommerville identity `2 * N_3 = 5 * N_4`;
4. Exact Voronoi–Delaunay cell-sharing dualities (`2*15 = 30`, `3*50 = 150`, `4*60 = 240`, `5*24 = 120`);
5. Exact two-orbit decompositions (`5 + 10 = 15` edges, `20 + 30 = 50` hinges/plaquettes,
   `10 + 20 = 30` facets, `60 + 90 = 150` Voronoi 2-faces). -/
theorem a4star_delaunay_voronoi_f_vector_duality :
    ((1 : R) - 15 + 50 - 60 + 24 = 0) ∧
    ((120 : R) - 240 + 150 - 30 = 0) ∧
    (2 * (60 : R) = 5 * 24) ∧
    (2 * (15 : R) = 30 ∧ 3 * (50 : R) = 150 ∧ 4 * (60 : R) = 240 ∧ 5 * (24 : R) = 120) ∧
    ((5 : R) + 10 = 15 ∧ (20 : R) + 30 = 50 ∧ (10 : R) + 20 = 30 ∧ (60 : R) + 90 = 150) := by
  refine ⟨by ring, by ring, by ring, ⟨by ring, by ring, by ring, by ring⟩,
    ⟨by ring, by ring, by ring, by ring⟩⟩

/-- **Theorem 1.2 (Cleared `A_4^*` Unit-Cell & Schläfli 4-Simplex Volume Locks):**
Over any `[CommRing R]` with `s5^2 = 5`, `s5 * V_cell = a^4`, and `24 * V_simplex = V_cell`,
the cleared volume relations `5 * V_cell = s5 * a^4`, `5 * V_cell^2 = a^8`,
`24 * s5 * V_simplex = a^4`, and `2880 * V_simplex^2 = a^8` hold identically. -/
theorem a4star_simplex_and_cell_volume_cleared
    (a s5 V_cell V_simplex : R)
    (hs5 : s5 ^ 2 = 5)
    (h_cell : s5 * V_cell = a ^ 4)
    (h_simp : 24 * V_simplex = V_cell) :
    5 * V_cell = s5 * a ^ 4 ∧
    5 * V_cell ^ 2 = a ^ 8 ∧
    24 * s5 * V_simplex = a ^ 4 ∧
    2880 * V_simplex ^ 2 = a ^ 8 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination -V_cell * hs5 + s5 * h_cell
  · linear_combination -V_cell ^ 2 * hs5 + (s5 * V_cell + a ^ 4) * h_cell
  · linear_combination s5 * h_simp + h_cell
  · linear_combination -V_cell ^ 2 * hs5 +
      (s5 * V_cell + a ^ 4) * h_cell + 5 * (24 * V_simplex + V_cell) * h_simp

end A4StarCombinatoricsRing

/-! ## Section 2: Exact `ℚ(√5)` Hodge-Star `3 : 1` Ratio & `6 V_cell` Bivector Sum Rule -/

section A4StarHodgeStarRing

variable {R : Type*} [CommRing R]

/-- **Theorem 2.1 (Exact `A_4^*` Two-Orbit Hodge-Star Weights, `3 : 1` Ratio, & `√5`-Free
Regge–Wilson Area Ratio):**
Over any `[CommRing R]` with `s5^2 = 5` and `s3^2 = 3`, given the cleared Delaunay hinge areas
(`10 * A_I = s3 * s5 * a^2`, `5 * A_II = s5 * a^2`), dual Voronoi 2-face areas
(`25 * A_I_star = 3 * s3 * a^2`, `25 * A_II_star = 2 * a^2`), Hodge-star weights
(`25 * w_I = 6 * s5`, `25 * w_II = 2 * s5`), total CFL Wilson weight
`W_CFL = 20 * w_I + 30 * w_II`, and total Regge hinge area `sum_A_h = 20 * A_I + 30 * A_II`:
1. Cleared Hodge-star identities: `250 * (w_I * A_I) = 250 * A_I_star` (`√3` cancels!) and
   `125 * (w_II * A_II) = 125 * A_II_star`;
2. Exact **`3 : 1`** Voronoi Hodge-star ratio: `25 * w_I = 3 * (25 * w_II)`;
3. Exact total CFL Wilson weight: `25 * W_CFL = 180 * s5` and `625 * W_CFL^2 = 162000`;
4. Exact total Regge hinge area: `sum_A_h = 2 * s5 * (s3 + 3) * a^2` and the exact `√5`-free
   Regge–Wilson ratios **`25 * (3 + s3) * W_CFL * a^2 = 90 * sum_A_h`** and
   **`25 * W_CFL * a^2 = 15 * (3 - s3) * sum_A_h`**. -/
theorem a4star_hodge_star_three_to_one_and_regge_wilson_ratio
    (a s5 s3 A_I A_II A_I_star A_II_star w_I w_II W_CFL sum_A_h : R)
    (hs5 : s5 ^ 2 = 5)
    (hs3 : s3 ^ 2 = 3)
    (h_AI : 10 * A_I = s3 * s5 * a ^ 2)
    (h_AII : 5 * A_II = s5 * a ^ 2)
    (h_AIs : 25 * A_I_star = 3 * s3 * a ^ 2)
    (h_AIIs : 25 * A_II_star = 2 * a ^ 2)
    (h_wI : 25 * w_I = 6 * s5)
    (h_wII : 25 * w_II = 2 * s5)
    (h_W : W_CFL = 20 * w_I + 30 * w_II)
    (h_sumA : sum_A_h = 20 * A_I + 30 * A_II) :
    250 * (w_I * A_I) = 250 * A_I_star ∧
    125 * (w_II * A_II) = 125 * A_II_star ∧
    25 * w_I = 3 * (25 * w_II) ∧
    25 * W_CFL = 180 * s5 ∧
    625 * W_CFL ^ 2 = 162000 ∧
    sum_A_h = 2 * s5 * (s3 + 3) * a ^ 2 ∧
    25 * (3 + s3) * W_CFL * a ^ 2 = 90 * sum_A_h ∧
    25 * W_CFL * a ^ 2 = 15 * (3 - s3) * sum_A_h := by
  have h_W_val : 25 * W_CFL = 180 * s5 := by
    linear_combination 25 * h_W + 20 * h_wI + 30 * h_wII
  have h_sumA_val : sum_A_h = 2 * s5 * (s3 + 3) * a ^ 2 := by
    linear_combination h_sumA + 2 * h_AI + 6 * h_AII
  refine ⟨?_, ?_, ?_, h_W_val, ?_, h_sumA_val, ?_, ?_⟩
  · linear_combination 10 * A_I * h_wI + 6 * s5 * h_AI + 6 * s3 * a ^ 2 * hs5 - 10 * h_AIs
  · linear_combination 5 * A_II * h_wII + 2 * s5 * h_AII + 2 * a ^ 2 * hs5 - 5 * h_AIIs
  · linear_combination h_wI - 3 * h_wII
  · linear_combination (25 * W_CFL + 180 * s5) * h_W_val + 32400 * hs5
  · linear_combination (3 + s3) * a ^ 2 * h_W_val - 90 * h_sumA_val
  · linear_combination a ^ 2 * h_W_val - 15 * (3 - s3) * h_sumA_val + 30 * s5 * a ^ 2 * hs3

/-- **Theorem 2.2 (Exact 4D Bivector Volume Sum Rule `∑ A_h A_h^* = 6 V_cell` & Exact
Constant-Curvature Regge–Einstein–Hilbert Continuum Recovery):**
Over any `[CommRing R]` with `s5^2 = 5`, `s3^2 = 3`, `s5 * V_cell = a^4`, and the cleared
Orbit-I / Orbit-II areas:
1. Cleared bivector volume sum rule:
   `250 * (20 * (A_I * A_I_star) + 30 * (A_II * A_II_star)) = 1500 * V_cell`
   (i.e. `∑_{h=1}^{50} A_h A_h^* = 6 V_cell = C(4,2) V_cell`);
2. On a constant-curvature 4-manifold (`ε_I = K * A_I_star`, `ε_II = K * A_II_star`,
   `R_curv = 12 * K`), the discrete Regge–Einstein–Hilbert action per unit cell equals the
   exact continuum Einstein–Hilbert action with ratio identically `1`:
   `250 * (2 * (M_Pl_bar^2 * (20 * A_I * ε_I + 30 * A_II * ε_II))) = 250 * (M_Pl_bar^2 * R_curv * V_cell)`. -/
theorem a4star_bivector_volume_sum_rule_and_regge_continuum_exact
    (a s5 s3 V_cell A_I A_II A_I_star A_II_star K R_curv ε_I ε_II M_Pl_bar : R)
    (hs5 : s5 ^ 2 = 5)
    (hs3 : s3 ^ 2 = 3)
    (h_cell : s5 * V_cell = a ^ 4)
    (h_AI : 10 * A_I = s3 * s5 * a ^ 2)
    (h_AII : 5 * A_II = s5 * a ^ 2)
    (h_AIs : 25 * A_I_star = 3 * s3 * a ^ 2)
    (h_AIIs : 25 * A_II_star = 2 * a ^ 2)
    (h_eI : ε_I = K * A_I_star)
    (h_eII : ε_II = K * A_II_star)
    (h_R : R_curv = 12 * K) :
    250 * (20 * (A_I * A_I_star) + 30 * (A_II * A_II_star)) = 1500 * V_cell ∧
    250 * (2 * (M_Pl_bar ^ 2 * (20 * A_I * ε_I + 30 * A_II * ε_II))) =
      250 * (M_Pl_bar ^ 2 * R_curv * V_cell) := by
  have h_pI : 250 * (A_I * A_I_star) = 9 * s5 * a ^ 4 := by
    linear_combination 25 * A_I_star * h_AI + s3 * s5 * a ^ 2 * h_AIs + 3 * s5 * a ^ 4 * hs3
  have h_pII : 250 * (A_II * A_II_star) = 4 * s5 * a ^ 4 := by
    linear_combination 50 * A_II_star * h_AII + 2 * s5 * a ^ 2 * h_AIIs
  have h_5V : 5 * V_cell = s5 * a ^ 4 := by
    linear_combination -V_cell * hs5 + s5 * h_cell
  have h_vol : 250 * (20 * (A_I * A_I_star) + 30 * (A_II * A_II_star)) = 1500 * V_cell := by
    linear_combination 20 * h_pI + 30 * h_pII - 300 * h_5V
  refine ⟨h_vol, ?_⟩
  linear_combination 10000 * M_Pl_bar ^ 2 * A_I * h_eI +
    15000 * M_Pl_bar ^ 2 * A_II * h_eII + 2 * M_Pl_bar ^ 2 * K * h_vol -
    250 * M_Pl_bar ^ 2 * V_cell * h_R

end A4StarHodgeStarRing

/-! ## Section 3: Cleared `A_4^*` Regge–Wilson Action Equipartition & Dynkin Scaling -/

section ReggeWilsonEquipartitionRing

variable {R : Type*} [CommRing R]

/-- **Theorem 3.1 (Cleared `A_4^*` Regge–Wilson Action Equipartition Ratio):**
Over any `[CommRing R]`, equating the discrete Regge cell coupling `β_grav = M_Pl_bar^2 * sum_A_h`
with the Christ–Friedberg–Lee Wilson cell coupling `β_YM` (`4 * π * T_R * β_YM = W_CFL * u_GUT`,
where `u_GUT = α_GUT⁻¹`), with `sum_A_h = Σ_R * sqrtV`, `sqrtV * Λ_cell^2 = 1`, and
`M_Pl^2 = 8 * π * M_Pl_bar^2`, yields the exact cleared scaling laws:
1. `4 * π * T_R * sig_R * M_Pl_bar^2 = W_CFL * u_GUT * Λ_cell^2`;
2. `T_R * sig_R * M_Pl^2 = 2 * W_CFL * u_GUT * Λ_cell^2` (cleared by `2`);
3. For fundamental `SU(5)` (`2 * T_R = 1`), `2 * π * sig_R * M_Pl_bar^2 = W_CFL * u_GUT * Λ_cell^2`. -/
theorem a4star_regge_wilson_equipartition_ratio
    (M_Pl M_Pl_bar Λ_cell sum_A_h sqrtV sig_R W_CFL u_GUT T_R β_grav β_YM piVal : R)
    (h_bg : β_grav = M_Pl_bar ^ 2 * sum_A_h)
    (h_bym : 4 * piVal * T_R * β_YM = W_CFL * u_GUT)
    (h_eq : β_grav = β_YM)
    (h_sig : sum_A_h = sig_R * sqrtV)
    (h_lam : sqrtV * Λ_cell ^ 2 = 1)
    (h_red : M_Pl ^ 2 = 8 * piVal * M_Pl_bar ^ 2) :
    4 * piVal * T_R * sig_R * M_Pl_bar ^ 2 = W_CFL * u_GUT * Λ_cell ^ 2 ∧
    T_R * sig_R * M_Pl ^ 2 = 2 * W_CFL * u_GUT * Λ_cell ^ 2 ∧
    (2 * T_R = 1 → 2 * piVal * sig_R * M_Pl_bar ^ 2 = W_CFL * u_GUT * Λ_cell ^ 2) := by
  have h_bar : 4 * piVal * T_R * sig_R * M_Pl_bar ^ 2 = W_CFL * u_GUT * Λ_cell ^ 2 := by
    linear_combination -4 * piVal * T_R * Λ_cell ^ 2 * h_bg +
      4 * piVal * T_R * Λ_cell ^ 2 * h_eq + Λ_cell ^ 2 * h_bym -
      4 * piVal * T_R * M_Pl_bar ^ 2 * Λ_cell ^ 2 * h_sig -
      4 * piVal * T_R * sig_R * M_Pl_bar ^ 2 * h_lam
  refine ⟨h_bar, ?_, ?_⟩
  · linear_combination T_R * sig_R * h_red + 2 * h_bar
  · intro h_su5
    linear_combination h_bar - 2 * piVal * sig_R * M_Pl_bar ^ 2 * h_su5

end ReggeWilsonEquipartitionRing

/-! ## Section 4: Tree-Level Square-Root Obstruction Theorem & Dynkin Monotonicity -/

section TreeLevelObstructionOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4.1 (Tree-Level `A_4^*` Regge–Wilson Square-Root Ceiling & Dynkin Monotonicity):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. If `3 < π`, `0 < Λ_cell`, `0 < sig_R`, `0 < W_CFL`, `W_CFL < sig_R`, `0 < u_GUT`, `u_GUT < 50`,
   `1 ≤ 2 * T_R` (covering `SU(5)` `T_R = 1/2` and all `SO(10)` representations `T_R = 1, 2, 8`),
   and `4 * π * T_R * sig_R * M_Pl_bar^2 = W_CFL * u_GUT * Λ_cell^2`, then strictly
   **`M_Pl_bar^2 < 9 * Λ_cell^2`** (i.e. `M_Pl_bar < 3 * Λ_cell`, proving that tree-level `A_4^*`
   Regge–Wilson equipartition at `Λ_cell = M_GUT` cannot bridge `R_bar_UV ∈ [68.5, 500.5]`);
2. Increasing the GUT representation Dynkin index `0 < T_1 < T_2` at fixed `(W_CFL, sig_R, u_GUT, Λ_cell)`
   strictly lowers `M_Pl_bar^2` (`M_Pl_bar_2^2 < M_Pl_bar_1^2`). -/
theorem a4star_regge_wilson_tree_level_ceiling_and_dynkin_mono
    (M_Pl_bar M_Pl_bar_2 Λ_cell sig_R W_CFL u_GUT T_1 T_2 piVal : R)
    (h_pi : 3 < piVal)
    (h_lam : 0 < Λ_cell)
    (h_sig : 0 < sig_R)
    (h_wcfl_pos : 0 < W_CFL)
    (h_wcfl_lt : W_CFL < sig_R)
    (h_u_pos : 0 < u_GUT)
    (h_u_lt : u_GUT < 50)
    (h_T1 : 1 ≤ 2 * T_1)
    (h_T_lt : T_1 < T_2)
    (h_eq1 : 4 * piVal * T_1 * sig_R * M_Pl_bar ^ 2 = W_CFL * u_GUT * Λ_cell ^ 2)
    (h_eq2 : 4 * piVal * T_2 * sig_R * M_Pl_bar_2 ^ 2 = W_CFL * u_GUT * Λ_cell ^ 2) :
    M_Pl_bar ^ 2 < 9 * Λ_cell ^ 2 ∧ M_Pl_bar_2 ^ 2 < M_Pl_bar ^ 2 := by
  have h_lam2 : 0 < Λ_cell ^ 2 := sq_pos_of_pos h_lam
  have h_pi_pos : 0 < piVal := by linarith
  have h_T1_pos : 0 < T_1 := by linarith
  have h_rhs_pos : 0 < W_CFL * u_GUT * Λ_cell ^ 2 := by positivity
  have h_mpb2_pos : 0 < M_Pl_bar ^ 2 := by
    by_contra h
    push Not at h
    have h_lhs : 4 * piVal * T_1 * sig_R * M_Pl_bar ^ 2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by positivity) h
    linarith
  have h_mpb2_2_pos : 0 < M_Pl_bar_2 ^ 2 := by
    by_contra h
    push Not at h
    have h_T2_pos : 0 < T_2 := lt_trans h_T1_pos h_T_lt
    have h_lhs : 4 * piVal * T_2 * sig_R * M_Pl_bar_2 ^ 2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by positivity) h
    linarith
  constructor
  · have h_low : 6 * sig_R * M_Pl_bar ^ 2 < 4 * piVal * T_1 * sig_R * M_Pl_bar ^ 2 := by
      have h_2T_pi : 6 < 4 * piVal * T_1 := by nlinarith
      have h_s_m : 0 < sig_R * M_Pl_bar ^ 2 := mul_pos h_sig h_mpb2_pos
      have h_mul := mul_lt_mul_of_pos_right h_2T_pi h_s_m
      linarith
    have h_hi : W_CFL * u_GUT * Λ_cell ^ 2 < 50 * sig_R * Λ_cell ^ 2 := by
      have h_wu : W_CFL * u_GUT < sig_R * 50 := by nlinarith
      have h_mul := mul_lt_mul_of_pos_right h_wu h_lam2
      linarith
    have h_comb : 6 * sig_R * M_Pl_bar ^ 2 < 54 * sig_R * Λ_cell ^ 2 := by linarith
    nlinarith
  · have h_eq_t : T_1 * M_Pl_bar ^ 2 = T_2 * M_Pl_bar_2 ^ 2 := by
      have h_mul : (4 * piVal * sig_R) * (T_1 * M_Pl_bar ^ 2) =
          (4 * piVal * sig_R) * (T_2 * M_Pl_bar_2 ^ 2) := by
        linear_combination h_eq1 - h_eq2
      exact mul_left_cancel₀ (ne_of_gt (by positivity)) h_mul
    have h_cmp : T_1 * M_Pl_bar_2 ^ 2 < T_2 * M_Pl_bar_2 ^ 2 :=
      mul_lt_mul_of_pos_right h_T_lt h_mpb2_2_pos
    rw [← h_eq_t] at h_cmp
    exact (mul_lt_mul_iff_right₀ h_T1_pos).mp h_cmp

end TreeLevelObstructionOrdered

/-! ## Section 5: `q`-Deformed Aether-Cell Dressing Ladder & Quadratic `G_N` Amplification -/

section QDeformedDressingOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Quantum integer `[2]_q = q + q^{-1}`. -/
def qTwo (q qi : R) : R := q + qi

/-- Quantum integer `[3]_q = q^2 + 1 + q^{-2}`. -/
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Reduced aether Planck step squared `ℏ_q^2 = (q - 1)^2 * qi^2`. -/
def hbarQSq (q qi : R) : R := (q - 1) ^ 2 * qi ^ 2

/-- 4D aether cell entropy `S_{cell,4}(q) = (q - 1)^2 * qi^3`. -/
def aetherCellEntropy4 (q qi : R) : R := (q - 1) ^ 2 * qi ^ 3

/-- **Theorem 5.1 (Strict `q`-Deformed Aether-Cell UV Dressing Ladder):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q` and `q * qi = 1`,
for any cleared reciprocals `inv_hb2 * ℏ_q^2 = 1` and `inv_S4 * S_{cell,4} = 1`:
1. `2 < [2]_q < [3]_q` and `3 < [3]_q`;
2. `inv_S4 = q * inv_hb2`;
3. Strict ladder `0 < inv_hb2 < inv_S4 < [2]_q * inv_S4 < [3]_q * inv_S4`. -/
theorem q_deformed_aether_dressing_ladder
    (q qi inv_hb2 inv_S4 : R)
    (hq : 1 < q)
    (hqi : q * qi = 1)
    (h_ih : inv_hb2 * hbarQSq q qi = 1)
    (h_iS : inv_S4 * aetherCellEntropy4 q qi = 1) :
    2 < qTwo q qi ∧
    3 < qThree q qi ∧
    qTwo q qi < qThree q qi ∧
    inv_S4 = q * inv_hb2 ∧
    0 < inv_hb2 ∧
    inv_hb2 < inv_S4 ∧
    inv_S4 < qTwo q qi * inv_S4 ∧
    qTwo q qi * inv_S4 < qThree q qi * inv_S4 := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    by_contra h
    push Not at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) h
    linarith
  have hqi_lt1 : qi < 1 := by
    have : qi * 1 < qi * q := mul_lt_mul_of_pos_left hq hqi_pos
    rw [mul_one, mul_comm, hqi] at this
    exact this
  have hqm1_sq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (by linarith)
  have h_q2_gt2 : 2 < qTwo q qi := by
    unfold qTwo
    have h_diff : q + qi - 2 = (q - 1) ^ 2 * qi := by
      calc q + qi - 2 = q * 1 + qi - 2 * 1 := by ring
        _ = q * (q * qi) + qi - 2 * (q * qi) := by rw [hqi]
        _ = (q - 1) ^ 2 * qi := by ring
    have : 0 < (q - 1) ^ 2 * qi := mul_pos hqm1_sq hqi_pos
    linarith
  have h_q3_gt3 : 3 < qThree q qi := by
    unfold qThree
    have h_diff : q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 := by
      calc q ^ 2 + 1 + qi ^ 2 - 3 = q ^ 2 - 2 * 1 + qi ^ 2 := by ring
        _ = q ^ 2 - 2 * (q * qi) + qi ^ 2 := by rw [hqi]
        _ = (q - qi) ^ 2 := by ring
    have h_qq : 0 < (q - qi) ^ 2 := sq_pos_of_pos (by linarith)
    linarith
  have h_q2_lt_q3 : qTwo q qi < qThree q qi := by
    unfold qTwo qThree
    have h_id : (q ^ 2 + 1 + qi ^ 2) - (q + qi) = (q - 1) ^ 2 + qi ^ 2 + (q - qi) := by ring
    have h_pos : 0 < (q - 1) ^ 2 + qi ^ 2 + (q - qi) := by
      have : 0 < qi ^ 2 := sq_pos_of_pos hqi_pos
      linarith
    linarith
  have h_s4_pos : 0 < aetherCellEntropy4 q qi := by unfold aetherCellEntropy4; positivity
  have h_hb_pos : 0 < hbarQSq q qi := by unfold hbarQSq; positivity
  have h_s4_q : q * aetherCellEntropy4 q qi = hbarQSq q qi := by
    unfold aetherCellEntropy4 hbarQSq
    calc q * ((q - 1) ^ 2 * qi ^ 3) = (q - 1) ^ 2 * (q * qi) * qi ^ 2 := by ring
      _ = (q - 1) ^ 2 * 1 * qi ^ 2 := by rw [hqi]
      _ = (q - 1) ^ 2 * qi ^ 2 := by ring
  have h_iS_eq : inv_S4 = q * inv_hb2 := by
    have hmul : inv_S4 * aetherCellEntropy4 q qi = (q * inv_hb2) * aetherCellEntropy4 q qi := by
      calc inv_S4 * aetherCellEntropy4 q qi = 1 := h_iS
        _ = inv_hb2 * hbarQSq q qi := h_ih.symm
        _ = inv_hb2 * (q * aetherCellEntropy4 q qi) := by rw [h_s4_q]
        _ = (q * inv_hb2) * aetherCellEntropy4 q qi := by ring
    exact mul_right_cancel₀ (ne_of_gt h_s4_pos) hmul
  have h_ih_pos : 0 < inv_hb2 := by
    by_contra h
    push Not at h
    have : inv_hb2 * hbarQSq q qi ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h (le_of_lt h_hb_pos)
    linarith
  have h_ih_lt_iS : inv_hb2 < inv_S4 := by
    rw [h_iS_eq]
    calc inv_hb2 = 1 * inv_hb2 := (one_mul _).symm
      _ < q * inv_hb2 := mul_lt_mul_of_pos_right hq h_ih_pos
  have h_iS_pos : 0 < inv_S4 := lt_trans h_ih_pos h_ih_lt_iS
  have h_iS_lt_q2 : inv_S4 < qTwo q qi * inv_S4 := by
    calc inv_S4 = 1 * inv_S4 := (one_mul _).symm
      _ < qTwo q qi * inv_S4 := mul_lt_mul_of_pos_right (by linarith) h_iS_pos
  have h_q2_lt_q3_mul : qTwo q qi * inv_S4 < qThree q qi * inv_S4 :=
    mul_lt_mul_of_pos_right h_q2_lt_q3 h_iS_pos
  exact ⟨h_q2_gt2, h_q3_gt3, h_q2_lt_q3, h_iS_eq, h_ih_pos, h_ih_lt_iS, h_iS_lt_q2, h_q2_lt_q3_mul⟩

/-- **Theorem 5.2 (Quadratic `G_N` Amplification of Any `A_4^*` UV-Ratio Mismatch):**
Given `8 * π * G_N_obs * (R_bar_UV * M_GUT)^2 = 1` and `8 * π * G_N_pred * (R_cand * M_GUT)^2 = 1`
with `0 < π` and `0 < M_GUT`, proves `G_N_pred * R_cand^2 = G_N_obs * R_bar_UV^2`. -/
theorem a4star_uv_mismatch_quadratic_gn_scaling
    (G_N_obs G_N_pred M_GUT R_bar_UV R_cand piVal : R)
    (h_pi_pos : 0 < piVal)
    (h_mgut_pos : 0 < M_GUT)
    (h_obs : 8 * piVal * G_N_obs * (R_bar_UV * M_GUT) ^ 2 = 1)
    (h_pred : 8 * piVal * G_N_pred * (R_cand * M_GUT) ^ 2 = 1) :
    G_N_pred * R_cand ^ 2 = G_N_obs * R_bar_UV ^ 2 := by
  have h_eq : (G_N_pred * R_cand ^ 2) * (8 * piVal * M_GUT ^ 2) =
      (G_N_obs * R_bar_UV ^ 2) * (8 * piVal * M_GUT ^ 2) := by
    calc (G_N_pred * R_cand ^ 2) * (8 * piVal * M_GUT ^ 2)
        = 8 * piVal * G_N_pred * (R_cand * M_GUT) ^ 2 := by ring
      _ = 1 := h_pred
      _ = 8 * piVal * G_N_obs * (R_bar_UV * M_GUT) ^ 2 := h_obs.symm
      _ = (G_N_obs * R_bar_UV ^ 2) * (8 * piVal * M_GUT ^ 2) := by ring
  exact mul_right_cancel₀ (ne_of_gt (by positivity)) h_eq

end QDeformedDressingOrdered

/-! ## Section 6: Bundled `A4StarReggeWilsonBridge` Structure & Non-Vacuous `ℤ` Witness -/

/-- Bundled Stage-`T2` premise structure capturing the exact 4D `A_4^*` Delaunay–Voronoi
geometry (`s5^2 = 5`, `s3^2 = 3`, Orbit-I hexagon-dual & Orbit-II square-dual areas, Hodge-star
weights `w_I, w_II`, total CFL weight `W_CFL`, and total Regge hinge area `sum_A_h`) together
with Regge–Wilson cell-action equipartition over any `[CommRing R]`.
Zero global instances are declared. -/
structure A4StarReggeWilsonBridge (R : Type*) [CommRing R] where
  /-- Lattice spacing scale `a`. -/
  a : R
  /-- Ring generator for `√5` (`s5^2 = 5`). -/
  s5 : R
  /-- Ring generator for `√3` (`s3^2 = 3`). -/
  s3 : R
  /-- Unit-cell 4-volume `V_cell = a^4 / √5`. -/
  V_cell : R
  /-- Orbit-I Delaunay triangle area (`20` per cell). -/
  A_I : R
  /-- Orbit-II Delaunay triangle area (`30` per cell). -/
  A_II : R
  /-- Orbit-I dual Voronoi regular-hexagon area. -/
  A_I_star : R
  /-- Orbit-II dual Voronoi square area. -/
  A_II_star : R
  /-- Orbit-I Hodge-star weight `w_I = A_I^* / A_I`. -/
  w_I : R
  /-- Orbit-II Hodge-star weight `w_II = A_II^* / A_II`. -/
  w_II : R
  /-- Total dimensionless CFL Wilson weight `W_CFL = 20 w_I + 30 w_II`. -/
  W_CFL : R
  /-- Total Regge hinge area `sum_A_h = 20 A_I + 30 A_II`. -/
  sum_A_h : R
  /-- `s5^2 = 5`. -/
  hs5 : s5 ^ 2 = 5
  /-- `s3^2 = 3`. -/
  hs3 : s3 ^ 2 = 3
  /-- Cleared unit-cell volume `s5 * V_cell = a^4`. -/
  h_cell : s5 * V_cell = a ^ 4
  /-- Cleared Orbit-I Delaunay area `10 * A_I = s3 * s5 * a^2`. -/
  h_AI : 10 * A_I = s3 * s5 * a ^ 2
  /-- Cleared Orbit-II Delaunay area `5 * A_II = s5 * a^2`. -/
  h_AII : 5 * A_II = s5 * a ^ 2
  /-- Cleared Orbit-I Voronoi hexagon area `25 * A_I_star = 3 * s3 * a^2`. -/
  h_AIs : 25 * A_I_star = 3 * s3 * a ^ 2
  /-- Cleared Orbit-II Voronoi square area `25 * A_II_star = 2 * a^2`. -/
  h_AIIs : 25 * A_II_star = 2 * a ^ 2
  /-- Cleared Orbit-I Hodge-star weight `25 * w_I = 6 * s5`. -/
  h_wI : 25 * w_I = 6 * s5
  /-- Cleared Orbit-II Hodge-star weight `25 * w_II = 2 * s5`. -/
  h_wII : 25 * w_II = 2 * s5
  /-- Total CFL Wilson weight per unit cell. -/
  h_W : W_CFL = 20 * w_I + 30 * w_II
  /-- Total Regge hinge area per unit cell. -/
  h_sumA : sum_A_h = 20 * A_I + 30 * A_II

/-- **Theorem 6.1 (Bundled `A4StarReggeWilsonBridge` Consequences):**
Every model of `A4StarReggeWilsonBridge R` simultaneously obeys the exact `3 : 1` Voronoi
Hodge-star weight ratio, the `√5`-free Regge–Wilson area ratio, and the exact `6 V_cell` 4D
bivector volume sum rule. -/
theorem a4StarReggeWilsonBridge_consequences
    {R : Type*} [CommRing R] (B : A4StarReggeWilsonBridge R) :
    25 * B.w_I = 3 * (25 * B.w_II) ∧
    25 * B.W_CFL * B.a ^ 2 = 15 * (3 - B.s3) * B.sum_A_h ∧
    250 * (20 * (B.A_I * B.A_I_star) + 30 * (B.A_II * B.A_II_star)) = 1500 * B.V_cell := by
  have h1 := a4star_hodge_star_three_to_one_and_regge_wilson_ratio
    B.a B.s5 B.s3 B.A_I B.A_II B.A_I_star B.A_II_star B.w_I B.w_II B.W_CFL B.sum_A_h
    B.hs5 B.hs3 B.h_AI B.h_AII B.h_AIs B.h_AIIs B.h_wI B.h_wII B.h_W B.h_sumA
  have h2 := a4star_bivector_volume_sum_rule_and_regge_continuum_exact
    B.a B.s5 B.s3 B.V_cell B.A_I B.A_II B.A_I_star B.A_II_star 0 0 0 0 0
    B.hs5 B.hs3 B.h_cell B.h_AI B.h_AII B.h_AIs B.h_AIIs (by ring) (by ring) (by ring)
  exact ⟨h1.2.2.1, h1.2.2.2.2.2.2.2, h2.1⟩

/-- **Theorem 6.2 (Non-Vacuity of the Cleared `A_4^*` Regge–Wilson Equipartition Equations Over `ℤ`):**
Constructs an explicit non-trivial `ℤ` realization (`M_Pl = 24, M_Pl_bar = 6, Λ_cell = 1,
sum_A_h = 3, sqrtV = 1, sig_R = 3, W_CFL = 2, u_GUT = 432, T_R = 1, β_grav = 108, β_YM = 108,
π = 2`) satisfying every hypothesis of `a4star_regge_wilson_equipartition_ratio` simultaneously. -/
theorem a4star_regge_wilson_equipartition_consistent_int :
    ∃ (M_Pl M_Pl_bar Λ_cell sum_A_h sqrtV sig_R W_CFL u_GUT T_R β_grav β_YM piVal : ℤ),
      M_Pl ≠ 0 ∧ Λ_cell ≠ 0 ∧ W_CFL ≠ 0 ∧
      β_grav = M_Pl_bar ^ 2 * sum_A_h ∧
      4 * piVal * T_R * β_YM = W_CFL * u_GUT ∧
      β_grav = β_YM ∧
      sum_A_h = sig_R * sqrtV ∧
      sqrtV * Λ_cell ^ 2 = 1 ∧
      M_Pl ^ 2 = 8 * piVal * M_Pl_bar ^ 2 := by
  exact ⟨24, 6, 1, 3, 1, 3, 2, 432, 1, 108, 108, 2,
    by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

end QOU.StandardModel.F26A4StarReggeHilbertVsWilsonActionBridge
