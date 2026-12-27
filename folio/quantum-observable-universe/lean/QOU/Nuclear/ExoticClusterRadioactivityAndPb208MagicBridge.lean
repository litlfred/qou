/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Nuclear Wave-17: Exotic Heavy-Cluster Radioactivity and Doubly-Magic `208Pb`
Daughter Selection Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`,
zero `[Field]`, zero `Matrix`, zero classical choice, zero transcendental boundary calls)
algebraic kernel certifying:

1. **Exact Cluster-vs-Alpha Reduced-Mass & Charge-Product Sommerfeld Scaling
   (`cluster_vs_alpha_sommerfeld_cleared_ratio`, `cluster_gamow_exceeds_alpha_at_equal_q`):**
   From cleared Gamow-Sommerfeld identities
   `G_cl^2 * Q_cl = 32 * pi_val^2 * mu_cl * (Z_c * Z_d)^2 * alpha_em^2` and
   `G_al^2 * Q_al = 32 * pi_val^2 * mu_al * (2 * Z_ad)^2 * alpha_em^2`,
   exact elimination proves
   `4 * mu_al * Z_ad^2 * (G_cl^2 * Q_cl) = mu_cl * (Z_c * Z_d)^2 * (G_al^2 * Q_al)`.
   At equal decay energy (`Q_cl = Q_al > 0`) with `mu_al < mu_cl` and `2 * Z_ad < Z_c * Z_d`,
   we prove `G_al < G_cl` strictly, showing why heavy clusters require `Q_cl >> Q_al`
   (`30-80 MeV` vs `5-8 MeV`) to penetrate the `Z_c * Z_d` Coulomb barrier.
2. **Exact Doubly-Magic `208Pb` Daughter `Q`-Value Amplification Theorem
   (`cluster_q_value_nucleon_conservation`, `pb208_shell_closure_amplifies_q_value`,
   `pb208_shell_closure_shrinks_gamow_exponent`):**
   Nucleon conservation cancels `m_p` and `m_n` identically for any emitted cluster
   `(Z_c, N_c)`: `M_p - (M_d + M_c) = (B_d + B_c) - B_p`. When daughter binding acquires
   a positive doubly-magic `208Pb` shell stabilization `B_sh > 0`, we prove strictly
   `Q_LDM < Q_magic` and strictly smaller Gamow barrier factor `G_magic < G_LDM`,
   explaining why every measured cluster decay locks onto or within 1-2 nucleons of `208Pb`.
3. **Exact Blendowski-Walliser (1988) Preformation Geometric Scaling Law
   (`blendowski_walliser_alpha_continuity`, `blendowski_walliser_strict_geometric_cascade`,
   `cluster_preformation_increases_half_life`):**
   Using the exact cleared power relation `S_cl^3 = S_alpha^(A_c - 1)` over `Nat`:
   - For `A_c = 4` (alpha emission), `S_cl = S_alpha` identically;
   - For any `A_c1 < A_c2` (`4 < 14 < 20 < 24 < 28 < 34`) and `0 < S_alpha < 1`,
     `S_cl2 < S_cl1` strictly (monotone geometric cascade).
4. **Exact Cluster-to-Alpha Branching Ratio & Decade-Difference Identities
   (`cluster_branching_ratio_cleared`, `cluster_branching_ratio_bounds`,
   `decade_branching_difference_iff`):**
   From `lam_a * T_a = c2`, `lam_cl * T_cl = c2`, and `b_cl * lam_a = lam_cl`,
   clearing gives `b_cl * T_cl = T_a` (exact, independent of `c2`), with `0 < b_cl < 1`
   whenever `0 < T_a < T_cl`, and exact decade relation `d_b = d_Ta - d_Tcl < 0`.

Zero `sorry`, zero `Classical`, zero custom axioms.
-/

namespace QOU.Nuclear.ExoticClusterRadioactivityAndPb208MagicBridge

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Exact cleared cluster-vs-alpha Gamow-Sommerfeld cross-ratio:
eliminating `32 * pi_val^2 * alpha_em^2` between heavy-cluster emission `(mu_cl, Z_c, Z_d)`
and alpha emission `(mu_al, 2, Z_ad)` yields
`4 * mu_al * Z_ad^2 * (G_cl^2 * Q_cl) = mu_cl * (Z_c * Z_d)^2 * (G_al^2 * Q_al)`. -/
theorem cluster_vs_alpha_sommerfeld_cleared_ratio
    (G_cl G_al Q_cl Q_al mu_cl mu_al Z_c Z_d Z_ad pi_val alpha_em : R)
    (hcl : G_cl ^ 2 * Q_cl = 32 * pi_val ^ 2 * mu_cl * (Z_c * Z_d) ^ 2 * alpha_em ^ 2)
    (hal : G_al ^ 2 * Q_al = 32 * pi_val ^ 2 * mu_al * (2 * Z_ad) ^ 2 * alpha_em ^ 2) :
    4 * mu_al * Z_ad ^ 2 * (G_cl ^ 2 * Q_cl)
    = mu_cl * (Z_c * Z_d) ^ 2 * (G_al ^ 2 * Q_al) := by
  rw [hcl, hal]
  ring

/-- Exact nucleon-conservation mass-to-binding equivalence for arbitrary heavy-cluster
emission `(Z_p, N_p) -> (Z_p - Z_c, N_p - N_c) + (Z_c, N_c)`:
constituent nucleon masses `m_p` and `m_n` cancel identically. -/
theorem cluster_q_value_nucleon_conservation
    (Z_p N_p Z_c N_c m_p m_n B_p B_d B_c : R) :
    (Z_p * m_p + N_p * m_n - B_p)
      - (((Z_p - Z_c) * m_p + (N_p - N_c) * m_n - B_d)
          + (Z_c * m_p + N_c * m_n - B_c))
    = (B_d + B_c) - B_p := by
  ring

/-- Exact `208Pb` shell-closure `Q`-value shift identity:
writing `B_d_magic = B_d_LDM + B_sh` yields
`Q_magic - Q_LDM = B_sh` identically. -/
theorem pb208_shell_closure_q_shift_identity
    (B_p B_c B_d_LDM B_sh : R) :
    ((B_d_LDM + B_sh) + B_c - B_p) - (B_d_LDM + B_c - B_p) = B_sh := by
  ring

/-- Exact cleared Gamow-exponent difference for two `Q`-values on the same cluster channel:
from `G_1 * s_Q1 = C` and `G_2 * s_Q2 = C`, clearing gives
`s_Q1 * s_Q2 * (G_2 - G_1) = C * (s_Q1 - s_Q2)`. -/
theorem cluster_gamow_q_shift_cleared
    (G_1 G_2 s_Q1 s_Q2 C : R)
    (h1 : G_1 * s_Q1 = C)
    (h2 : G_2 * s_Q2 = C) :
    s_Q1 * s_Q2 * (G_2 - G_1) = C * (s_Q1 - s_Q2) := by
  calc
    s_Q1 * s_Q2 * (G_2 - G_1) = s_Q1 * (G_2 * s_Q2) - s_Q2 * (G_1 * s_Q1) := by ring
    _ = s_Q1 * C - s_Q2 * C := by rw [h1, h2]
    _ = C * (s_Q1 - s_Q2) := by ring

/-- Exact cleared cluster-to-alpha branching ratio identity:
from `lam_a * T_a = c2`, `lam_cl * T_cl = c2`, and `b_cl * lam_a = lam_cl`,
multiplying by `lam_a` yields `lam_a * (b_cl * T_cl - T_a) = 0`. -/
theorem cluster_branching_ratio_cleared
    (T_a T_cl lam_a lam_cl b_cl c2 : R)
    (ha : lam_a * T_a = c2)
    (hcl : lam_cl * T_cl = c2)
    (hb : b_cl * lam_a = lam_cl) :
    lam_a * (b_cl * T_cl - T_a) = 0 := by
  calc
    lam_a * (b_cl * T_cl - T_a) = (b_cl * lam_a) * T_cl - lam_a * T_a := by ring
    _ = lam_cl * T_cl - lam_a * T_a := by rw [hb]
    _ = c2 - c2 := by rw [hcl, ha]
    _ = 0 := by ring

/-- Exact additive decade conservation for cluster branching ratios:
`d_Tcl + (d_Ta - d_Tcl) = d_Ta`. -/
theorem decade_branching_conservation (d_Ta d_Tcl : R) :
    d_Tcl + (d_Ta - d_Tcl) = d_Ta := by
  ring

end RingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict cube-cancellation helper in `[LinearOrder R] [IsStrictOrderedRing R]`:
for `0 < a` and `0 < b`, `a^3 < b^3 -> a < b`. -/
private theorem lt_of_cube_lt_cube {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 3 < b ^ 3) :
    a < b := by
  have hfac : b ^ 3 - a ^ 3 = (b - a) * (b ^ 2 + b * a + a ^ 2) := by ring
  have hquad : 0 < b ^ 2 + b * a + a ^ 2 := by positivity
  have hpos : 0 * (b ^ 2 + b * a + a ^ 2) < (b - a) * (b ^ 2 + b * a + a ^ 2) := by
    rw [zero_mul, ← hfac]; linarith
  have hsub : 0 < b - a := lt_of_mul_lt_mul_right hpos (le_of_lt hquad)
  linarith

/-- Strict cube-injectivity for positive elements: `0 < a -> 0 < b -> a^3 = b^3 -> a = b`. -/
private theorem eq_of_cube_eq_cube {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 3 = b ^ 3) :
    a = b := by
  have hfac : (b - a) * (b ^ 2 + b * a + a ^ 2) = 0 := by
    have : (b - a) * (b ^ 2 + b * a + a ^ 2) = b ^ 3 - a ^ 3 := by ring
    rw [this, h]; ring
  have hquad : 0 < b ^ 2 + b * a + a ^ 2 := by positivity
  rcases mul_eq_zero.mp hfac with hba | hq0
  · linarith
  · linarith

/-- Heavy-cluster Coulomb barrier dominance at equal decay energy:
at equal `Q_cl = Q_al = Q > 0`, if `0 < mu_al < mu_cl`, `0 < 2 * Z_ad < Z_c * Z_d`,
and `0 < G_al`, `0 < G_cl`, then `G_al < G_cl` strictly — establishing why heavy
cluster emission requires `Q_cl >> Q_al` (`30-80 MeV` vs `5-8 MeV`). -/
theorem cluster_gamow_exceeds_alpha_at_equal_q
    (G_cl G_al Q mu_cl mu_al Z_c Z_d Z_ad pi_val alpha_em : R)
    (hQ : 0 < Q) (hGcl : 0 < G_cl) (hGal : 0 < G_al)
    (hmual : 0 < mu_al) (hmu : mu_al < mu_cl)
    (hZad : 0 < Z_ad) (hZ : 2 * Z_ad < Z_c * Z_d)
    (hcl : G_cl ^ 2 * Q = 32 * pi_val ^ 2 * mu_cl * (Z_c * Z_d) ^ 2 * alpha_em ^ 2)
    (hal : G_al ^ 2 * Q = 32 * pi_val ^ 2 * mu_al * (2 * Z_ad) ^ 2 * alpha_em ^ 2) :
    G_al < G_cl := by
  have hratio := cluster_vs_alpha_sommerfeld_cleared_ratio
    G_cl G_al Q Q mu_cl mu_al Z_c Z_d Z_ad pi_val alpha_em hcl hal
  have h2Zpos : 0 < 2 * Z_ad := by positivity
  have hZcZd_pos : 0 < Z_c * Z_d := lt_trans h2Zpos hZ
  have hsqZ : (2 * Z_ad) ^ 2 < (Z_c * Z_d) ^ 2 := by
    have h1 : (2 * Z_ad) * (2 * Z_ad) < (2 * Z_ad) * (Z_c * Z_d) :=
      mul_lt_mul_of_pos_left hZ h2Zpos
    have h2 : (2 * Z_ad) * (Z_c * Z_d) < (Z_c * Z_d) * (Z_c * Z_d) :=
      mul_lt_mul_of_pos_right hZ hZcZd_pos
    have hlt := lt_trans h1 h2
    linarith [sq (2 * Z_ad), sq (Z_c * Z_d)]
  have h4Z : 4 * Z_ad ^ 2 = (2 * Z_ad) ^ 2 := by ring
  have hcoeff_lt : 4 * mu_al * Z_ad ^ 2 < mu_cl * (Z_c * Z_d) ^ 2 := by
    have h1 : mu_al * (2 * Z_ad) ^ 2 < mu_cl * (2 * Z_ad) ^ 2 :=
      mul_lt_mul_of_pos_right hmu (sq_pos_of_pos h2Zpos)
    have hmucl : 0 < mu_cl := lt_trans hmual hmu
    have h2 : mu_cl * (2 * Z_ad) ^ 2 < mu_cl * (Z_c * Z_d) ^ 2 :=
      mul_lt_mul_of_pos_left hsqZ hmucl
    have hlt := lt_trans h1 h2
    linarith [h4Z]
  have hden : 0 < 4 * mu_al * Z_ad ^ 2 := by positivity
  have hGal2Q : 0 < G_al ^ 2 * Q := mul_pos (sq_pos_of_pos hGal) hQ
  have hmul : (4 * mu_al * Z_ad ^ 2) * (G_al ^ 2 * Q)
      < (4 * mu_al * Z_ad ^ 2) * (G_cl ^ 2 * Q) := by
    rw [hratio]
    exact mul_lt_mul_of_pos_right hcoeff_lt hGal2Q
  have hGQ : G_al ^ 2 * Q < G_cl ^ 2 * Q := lt_of_mul_lt_mul_left hmul (le_of_lt hden)
  have hGsq : G_al ^ 2 < G_cl ^ 2 := lt_of_mul_lt_mul_right hGQ (le_of_lt hQ)
  have hsum : 0 < G_cl + G_al := add_pos hGcl hGal
  have hdiff_fac : (G_cl - G_al) * (G_cl + G_al) = G_cl ^ 2 - G_al ^ 2 := by ring
  have hpos : 0 * (G_cl + G_al) < (G_cl - G_al) * (G_cl + G_al) := by
    rw [zero_mul, hdiff_fac]; linarith
  have hsub : 0 < G_cl - G_al := lt_of_mul_lt_mul_right hpos (le_of_lt hsum)
  linarith

/-- Doubly-magic `208Pb` daughter `Q`-value amplification theorem:
positive daughter shell stabilization `0 < B_sh` strictly amplifies cluster decay
energy (`Q_LDM < Q_magic`). -/
theorem pb208_shell_closure_amplifies_q_value
    (B_p B_c B_d_LDM B_sh : R)
    (hsh : 0 < B_sh) :
    (B_d_LDM + B_c - B_p) < ((B_d_LDM + B_sh) + B_c - B_p) := by
  linarith

/-- Doubly-magic `208Pb` daughter Gamow-exponent reduction theorem:
when `208Pb` shell stabilization boosts decay energy (`0 < s_Q_LDM < s_Q_magic`),
for fixed positive Sommerfeld prefactor `C > 0` with `G_LDM * s_Q_LDM = C` and
`G_magic * s_Q_magic = C`, the magic-daughter Gamow barrier factor is strictly smaller
(`G_magic < G_LDM`). -/
theorem pb208_shell_closure_shrinks_gamow_exponent
    (G_LDM G_magic s_Q_LDM s_Q_magic C : R)
    (hC : 0 < C) (hsL : 0 < s_Q_LDM) (hboost : s_Q_LDM < s_Q_magic)
    (hL : G_LDM * s_Q_LDM = C)
    (hM : G_magic * s_Q_magic = C) :
    G_magic < G_LDM := by
  have hsM : 0 < s_Q_magic := lt_trans hsL hboost
  have hprod : 0 < s_Q_LDM * s_Q_magic := mul_pos hsL hsM
  have hdiff := cluster_gamow_q_shift_cleared G_LDM G_magic s_Q_LDM s_Q_magic C hL hM
  have hneg : s_Q_LDM * s_Q_magic * (G_magic - G_LDM) < s_Q_LDM * s_Q_magic * 0 := by
    rw [hdiff, mul_zero]
    exact mul_neg_of_pos_of_neg hC (by linarith)
  have hsub : G_magic - G_LDM < 0 := lt_of_mul_lt_mul_left hneg (le_of_lt hprod)
  linarith

/-- Blendowski-Walliser (1988) exact alpha-decay continuity (`A_c = 4`):
from cleared `S_cl^3 = S_alpha^(4 - 1)` with `0 < S_cl` and `0 < S_alpha`,
we obtain `S_cl = S_alpha` identically. -/
theorem blendowski_walliser_alpha_continuity
    (S_cl S_alpha : R)
    (hScl : 0 < S_cl) (hSa : 0 < S_alpha)
    (hBW : S_cl ^ 3 = S_alpha ^ (4 - 1)) :
    S_cl = S_alpha := by
  exact eq_of_cube_eq_cube hScl hSa hBW

/-- Blendowski-Walliser (1988) strict geometric preformation cascade:
for `0 < S_alpha < 1`, `0 < S_cl1`, `0 < S_cl2`, and heavier cluster `A_c1 < A_c2`
(`1 <= A_c1`, e.g. `4 < 14 < 20 < 24 < 28 < 34`) obeying cleared
`S_cl1^3 = S_alpha^(A_c1 - 1)` and `S_cl2^3 = S_alpha^(A_c2 - 1)`,
preformation strictly decreases with cluster mass (`S_cl2 < S_cl1`). -/
theorem blendowski_walliser_strict_geometric_cascade
    (S_cl1 S_cl2 S_alpha : R) (A_c1 A_c2 : ℕ)
    (hSa_pos : 0 < S_alpha) (hSa_lt : S_alpha < 1)
    (hS1 : 0 < S_cl1) (hS2 : 0 < S_cl2)
    (hA1 : 1 ≤ A_c1) (hA12 : A_c1 < A_c2)
    (hBW1 : S_cl1 ^ 3 = S_alpha ^ (A_c1 - 1))
    (hBW2 : S_cl2 ^ 3 = S_alpha ^ (A_c2 - 1)) :
    S_cl2 < S_cl1 := by
  have hexp_lt : A_c1 - 1 < A_c2 - 1 := by omega
  have hpow_lt : S_alpha ^ (A_c2 - 1) < S_alpha ^ (A_c1 - 1) :=
    pow_lt_pow_right_of_lt_one₀ hSa_pos hSa_lt hexp_lt
  have hcube_lt : S_cl2 ^ 3 < S_cl1 ^ 3 := by rw [hBW2, hBW1]; exact hpow_lt
  exact lt_of_cube_lt_cube hS2 hS1 hcube_lt

/-- Exact cluster preformation half-life enhancement:
whenever `0 < S_cl < 1`, `0 < T_WKB`, and `T_cl * S_cl = T_WKB`,
cluster preformation strictly lengthens the half-life (`T_WKB < T_cl`). -/
theorem cluster_preformation_increases_half_life
    (S_cl T_WKB T_cl : R)
    (hSpos : 0 < S_cl) (hSlt : S_cl < 1) (hTpos : 0 < T_WKB)
    (hrel : T_cl * S_cl = T_WKB) :
    T_WKB < T_cl := by
  have hTcl_pos : 0 < T_cl := by
    have h1 : 0 * S_cl < T_cl * S_cl := by rw [zero_mul, hrel]; exact hTpos
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hSpos)
  have hlt : T_cl * S_cl < T_cl * 1 := mul_lt_mul_of_pos_left hSlt hTcl_pos
  linarith

/-- Exact cluster-to-alpha branching ratio bounds:
from `lam_a * T_a = c2`, `lam_cl * T_cl = c2`, `b_cl * lam_a = lam_cl` with
`0 < c2` and `0 < T_a < T_cl`, we obtain exact `b_cl * T_cl = T_a` and
strict branching suppression `0 < b_cl ∧ b_cl < 1`. -/
theorem cluster_branching_ratio_bounds
    (T_a T_cl lam_a lam_cl b_cl c2 : R)
    (hc2 : 0 < c2) (hTa : 0 < T_a) (hfast : T_a < T_cl)
    (ha : lam_a * T_a = c2)
    (hcl : lam_cl * T_cl = c2)
    (hb : b_cl * lam_a = lam_cl) :
    b_cl * T_cl = T_a ∧ 0 < b_cl ∧ b_cl < 1 := by
  have hTcl : 0 < T_cl := lt_trans hTa hfast
  have hlama : 0 < lam_a := by
    have h1 : 0 * T_a < lam_a * T_a := by rw [zero_mul, ha]; exact hc2
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hTa)
  have hcl_eq := cluster_branching_ratio_cleared T_a T_cl lam_a lam_cl b_cl c2 ha hcl hb
  have hprod : b_cl * T_cl = T_a := by
    rcases mul_eq_zero.mp hcl_eq with hl0 | hdiff0
    · linarith
    · linarith
  refine ⟨hprod, ?_, ?_⟩
  · have h1 : 0 * T_cl < b_cl * T_cl := by rw [zero_mul, hprod]; exact hTa
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hTcl)
  · have h1 : b_cl * T_cl < 1 * T_cl := by rw [hprod, one_mul]; exact hfast
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hTcl)

/-- Exact decade-difference sign equivalence for cluster branching ratio:
`d_Ta - d_Tcl < 0 <-> d_Ta < d_Tcl`. -/
theorem decade_branching_difference_iff (d_Ta d_Tcl : R) :
    d_Ta - d_Tcl < 0 ↔ d_Ta < d_Tcl := by
  constructor <;> intro h <;> linarith

/-- Conditional Stage-T2 bundle packaging the exact cluster-vs-alpha Sommerfeld scaling,
`208Pb` shell amplification, Blendowski-Walliser preformation cascade, and branching
ratio theorems. -/
structure ExoticClusterRadioactivityConditionalPackage (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  sommerfeld_cross_ratio :
    ∀ G_cl G_al Q_cl Q_al mu_cl mu_al Z_c Z_d Z_ad pi_val alpha_em : R,
      G_cl ^ 2 * Q_cl = 32 * pi_val ^ 2 * mu_cl * (Z_c * Z_d) ^ 2 * alpha_em ^ 2 →
      G_al ^ 2 * Q_al = 32 * pi_val ^ 2 * mu_al * (2 * Z_ad) ^ 2 * alpha_em ^ 2 →
      4 * mu_al * Z_ad ^ 2 * (G_cl ^ 2 * Q_cl)
      = mu_cl * (Z_c * Z_d) ^ 2 * (G_al ^ 2 * Q_al)
  cluster_barrier_dominates_equal_q :
    ∀ G_cl G_al Q mu_cl mu_al Z_c Z_d Z_ad pi_val alpha_em : R,
      0 < Q → 0 < G_cl → 0 < G_al → 0 < mu_al → mu_al < mu_cl →
      0 < Z_ad → 2 * Z_ad < Z_c * Z_d →
      G_cl ^ 2 * Q = 32 * pi_val ^ 2 * mu_cl * (Z_c * Z_d) ^ 2 * alpha_em ^ 2 →
      G_al ^ 2 * Q = 32 * pi_val ^ 2 * mu_al * (2 * Z_ad) ^ 2 * alpha_em ^ 2 →
      G_al < G_cl
  pb208_q_amplification :
    ∀ B_p B_c B_d_LDM B_sh : R,
      0 < B_sh → (B_d_LDM + B_c - B_p) < ((B_d_LDM + B_sh) + B_c - B_p)
  pb208_gamow_reduction :
    ∀ G_LDM G_magic s_Q_LDM s_Q_magic C : R,
      0 < C → 0 < s_Q_LDM → s_Q_LDM < s_Q_magic →
      G_LDM * s_Q_LDM = C → G_magic * s_Q_magic = C → G_magic < G_LDM
  bw_alpha_continuity :
    ∀ S_cl S_alpha : R,
      0 < S_cl → 0 < S_alpha → S_cl ^ 3 = S_alpha ^ (4 - 1) → S_cl = S_alpha
  bw_geometric_cascade :
    ∀ (S_cl1 S_cl2 S_alpha : R) (A_c1 A_c2 : ℕ),
      0 < S_alpha → S_alpha < 1 → 0 < S_cl1 → 0 < S_cl2 →
      1 ≤ A_c1 → A_c1 < A_c2 →
      S_cl1 ^ 3 = S_alpha ^ (A_c1 - 1) → S_cl2 ^ 3 = S_alpha ^ (A_c2 - 1) →
      S_cl2 < S_cl1
  branching_bounds :
    ∀ T_a T_cl lam_a lam_cl b_cl c2 : R,
      0 < c2 → 0 < T_a → T_a < T_cl →
      lam_a * T_a = c2 → lam_cl * T_cl = c2 → b_cl * lam_a = lam_cl →
      b_cl * T_cl = T_a ∧ 0 < b_cl ∧ b_cl < 1

/-- Canonical inhabitant of the Nuclear Wave-17 exotic cluster radioactivity package. -/
def exotic_cluster_radioactivity_conditional_package :
    ExoticClusterRadioactivityConditionalPackage R where
  sommerfeld_cross_ratio := cluster_vs_alpha_sommerfeld_cleared_ratio
  cluster_barrier_dominates_equal_q := cluster_gamow_exceeds_alpha_at_equal_q
  pb208_q_amplification := pb208_shell_closure_amplifies_q_value
  pb208_gamow_reduction := pb208_shell_closure_shrinks_gamow_exponent
  bw_alpha_continuity := blendowski_walliser_alpha_continuity
  bw_geometric_cascade := blendowski_walliser_strict_geometric_cascade
  branching_bounds := cluster_branching_ratio_bounds

end OrderedRingTheorems

end QOU.Nuclear.ExoticClusterRadioactivityAndPb208MagicBridge
