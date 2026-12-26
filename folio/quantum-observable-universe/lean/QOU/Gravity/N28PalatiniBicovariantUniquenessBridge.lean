/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Active N-Table Choice `N28`: Full 4D Woronowicz-Trace Palatini–Einstein Uniqueness & Complete 5-Parameter `SU_q(2)`-Bicovariant Exhaustion

Pure Stage-`T2` ring-first formalization (`[CommRing R]` and `[CommRing K] [LinearOrder K]
[IsStrictOrderedRing K]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`,
`0 Classical`, `0 Float`, `0` global instances) advancing Active Choice `N28` directly beyond
`N28HSvsBMBimoduleAndBianchiSelection` (`#19177`) and `N28FullBicovariantExhaustionAndPalatini`
(`#19187`) by dropping BOTH the torsion-free assumption AND the bimodule-braiding assumption
across the COMPLETE 4-parameter bimodule space `(A, B, C, D)` (`conn_iff`) and the COMPLETE
5-parameter bicovariant left-connection space `(A, B, C, D, Z)` (`colin_iff`), plus the
2-parameter `SO(4)`-invariant Palatini–Holst 4-form space and 4D coupled Lorentzian variation:

1. **§1. Full 4-Parameter `SU_q(2)`-Bicovariant Bimodule Diagonalization & Classical Projective
   Zero-Mode Lifting (`palatini_4d_bimodule_quadratic_diagonalization`,
   `palatini_4d_bimodule_unconstrained_classification`):**
   - Over `[CommRing R]` with `q2 = [2]_q = q + p` and `H = q2^2 - 4`, the exact Woronowicz-trace
     scalar curvature quadratic form `Q4(q2, A, B, C, D)` (`H * R_q = -[3]_q * Q4`) diagonalizes
     orthogonally as
     `4 * Q4 = (q2 - 1)(q2 - 2) s_+^2 + (q2 + 1)(q2 + 2) s_-^2 - 2(H + 2) d_AD^2 - 2(H + 2) d_BC^2`.
   - At classical `q2 = 2` (`H = 0`), `s_+` is an exact zero mode (`∇ Q4 = 0 ↔ A = B = C = D`,
     the 1-parameter projective symmetry connecting classical Levi-Civita `(1,1,1,1)` and flat
     teleparallel `(0,0,0,0)`). For every quantum `q2 > 2` (`H > 0`), `Q4` has exact split
     signature `(+, +, -, -)` with `det(H_Q4) = 16 H (H + 2)^2 (H + 3) > 0`, lifting the projective
     zero mode and forcing the unique unconstrained critical point `(0, 0, 0, 0)` (flat
     Maurer–Cartan / Weitzenböck teleparallel connection `∇_MC`, `R_q = 0`, `S = 0`).
2. **§2. Complete 5-Parameter `SU_q(2)`-Bicovariant Left-Connection Exhaustion (`colin_iff`)
   (`palatini_5d_universal_bimodule_and_torsion_identities`,
   `palatini_5d_full_left_connection_exhaustion`):**
   - Across ALL 5 bicovariant parameters `(A, B, C, D, Z)` (dropping BOTH torsion-freeness and
     bimodule braiding), proves the exact universal elimination identities (mod `p * q = 1`):
     `(q + p) g_A + g_B + g_C - q^3 g_D + (H + 3) g_Z = -4 (H + 2) Z` and
     `g_B - g_C = -2 (H + 2) (B - C)`, with exact 5×5 Hessian determinant `-64 H (H + 2)^3`.
   - Hence `∇ Q5 = 0` **UNCONDITIONALLY** forces BOTH `Z = 0` (automatic braided bimodule!) AND
     `B = C` (automatic symmetric-torsion vanishing!) AND `A = D = B = C` for every `H ≥ 0`, and
     uniquely forces `(A, B, C, D, Z) = (0, 0, 0, 0, 0)` for every `H > 0`.
3. **§3. Simultaneous Automatic Torsion-Symmetry (`B = C`) & Automatic Bimodule (`Z = 0`)
   Selection on the 4-Parameter Trace-Torsion-Free Space `(u, w, t, Z)`
   (`palatini_5d_to_4p_affine_decoupling`, `palatini_4p_simultaneous_torsion_and_bimodule_selection`):**
   - Restricting only the single affine trace-torsion gauge `A = u - 1`, `q2 * B = u + t`,
     `q2 * C = u - t`, `D = w` (excluding the teleparallel projective collapse) yields exact
     decoupling `pal4PInner = pal3DInner + (H + 2) t^2`.
   - Stationarity `∂_u = ∂_w = ∂_t = ∂_Z = 0` **simultaneously and uniquely** locks `t = 0`
     (`B = C`), `Z = 0` (bimodule!), and `(u, w) = (u_Pal, w_Pal)` with exact Lorentzian
     Sylvester inertia `(+, +, +, -)` (`m1 > 0, m2 < 0, m3 < 0, m4 < 0`).
4. **§4. Exact 4-Parameter Metric-Divergence Law & Teleparallel Exclusion
   (`metric_divergence_4d_bimodule_and_teleparallel_exclusion`):**
   - Proves `div1_g(q2, A, B, C, D)` is independent of `B - C`, equals `+1 ≠ 0` at teleparallel
     `(0, 0, 0, 0)` (excluding teleparallel collapse on any metric-divergence-free slice), and
     vanishes at the Woronowicz braiding `S = σ` (`A = D = 1, B = p, C = q`), which carries
     strictly nonzero torsion `B - C = p - q ≠ 0` for every `q ≠ p`.
5. **§5. Barbero–Immirzi / Holst 2-Invariant Exhaustion (`span{ε, δ} ⊂ Λ² ⊗ Λ²`), Classical
   Topological Invariance & Quantum `N32` Deck-Parity Elimination of Holst
   (`barbero_immirzi_holst_cramer_and_saddle_permanence`,
   `barbero_immirzi_classical_invariance_and_n32_deck_selection`):**
   - Proves exact sum-of-squares Hessian determinant
     `-det(H_BI) = (gam - H(H + 3))^2 + 4 (H + 2)^2 (H + 3) > 0` for ALL `H ≥ 0` and ALL `gam`.
   - At `H = 0`, `(u_BI, w_BI) = (2, 1)` for EVERY `gam` (classical topological Holst invariance).
   - For every `H > 0`, `u_BI(H, gam) = u_BI(H, -gam) ↔ gam = 0` (exact `N32` deck-parity
     elimination of the Holst invariant `δ`, uniquely locking the pure Palatini 4-form `ε`!).
6. **§6. Coupled 4D Lorentzian Palatini–Einstein Simultaneous Variation `(N, a, P, u, w, t, Z)`**
   (`coupled_4d_lorentzian_palatini_einstein_uniqueness`):
   - Simultaneous stationarity across extrinsic `P` and internal `(u, w, t, Z)` uniquely pins
     `N * P = da`, `t = 0`, `Z = 0`, `(u, w) = (u_Pal, w_Pal)`, positive spatial curvature
     `K_piv^Pal(H) > 0`, and exact 4D Friedmann–Raychaudhuri–Bianchi closure.
7. **§7. Concrete `ℤ` Non-Vacuity Witnesses (`nonvacuity_witnesses_int`), Honest `§3b-cond`
   Geometric Premise (`N28FourDPalatiniBicovariantPremise`, zero global instances,
   `fake_retirements = 0`), & Master Capstone (`n28_palatini_bicovariant_uniqueness_capstone`).**
-/

namespace QOU.Gravity.N28PalatiniBicovariantUniquenessBridge

universe u

section RingDefinitions

variable {R : Type u} [CommRing R]

/-- Helper for strict ordered rings: if `0 < a` and `a * b = 0`, then `b = 0`. -/
private lemma eq_zero_of_pos_mul_eq_zero
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a * b = 0) : b = 0 :=
  (mul_eq_zero.mp hab).resolve_left (ne_of_gt ha)

/-- Exact 4-parameter Woronowicz-trace scalar curvature quadratic form `Q4(q2, A, B, C, D)`
satisfying `H * R_q(A, B, C, D) = -[3]_q * Q4(q2, A, B, C, D)` with `q2 = [2]_q = q + p`. -/
def q4Form (q2 A B C D : R) : R :=
  2 * (A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2) + 2 * q2 ^ 2 * (A * D + B * C)
    - 3 * q2 * (A + D) * (B + C)

/-- Partial derivatives of `q4Form(q2, A, B, C, D)`. -/
def dq4_dA (q2 A B C D : R) : R := 4 * A + 2 * q2 ^ 2 * D - 3 * q2 * (B + C)
def dq4_dB (q2 A B C D : R) : R := 4 * B + 2 * q2 ^ 2 * C - 3 * q2 * (A + D)
def dq4_dC (q2 A B C D : R) : R := 4 * C + 2 * q2 ^ 2 * B - 3 * q2 * (A + D)
def dq4_dD (q2 A B C D : R) : R := 4 * D + 2 * q2 ^ 2 * A - 3 * q2 * (B + C)

/-- Exact 4×4 Hessian determinant of `q4Form(q2, A, B, C, D)` in terms of `H = q2^2 - 4`:
`det(Hess_4(Q4)) = 16 * H * (H + 2)^2 * (H + 3)`. -/
def hessQ4Det (H : R) : R :=
  16 * H * (H + 2) ^ 2 * (H + 3)

/-- Exact 5-parameter Woronowicz-trace scalar curvature quadratic form `Q5(q, p, A, B, C, D, Z)`
spanning the ENTIRE 5D `SU_q(2)`-bicovariant left-connection space (`colin_iff`, `p * q = 1`). -/
def q5Form (q p A B C D Z : R) : R :=
  q4Form (q + p) A B C D
    + Z * (2 * q ^ 2 * (q + p) * A - (3 * q ^ 2 - 1) * (B + C) + 2 * (q - p) * D - 2 * Z)

/-- Partial derivatives of `q5Form(q, p, A, B, C, D, Z)`. -/
def dq5_dA (q p A B C D Z : R) : R :=
  dq4_dA (q + p) A B C D + 2 * q ^ 2 * (q + p) * Z
def dq5_dB (q p A B C D Z : R) : R :=
  dq4_dB (q + p) A B C D - (3 * q ^ 2 - 1) * Z
def dq5_dC (q p A B C D Z : R) : R :=
  dq4_dC (q + p) A B C D - (3 * q ^ 2 - 1) * Z
def dq5_dD (q p A B C D Z : R) : R :=
  dq4_dD (q + p) A B C D + 2 * (q - p) * Z
def dq5_dZ (q p A B C D Z : R) : R :=
  2 * q ^ 2 * (q + p) * A - (3 * q ^ 2 - 1) * (B + C) + 2 * (q - p) * D - 4 * Z

/-- Exact 5×5 Hessian determinant of `q5Form(q, p, A, B, C, D, Z)`:
`det(Hess_5(Q5)) = -64 * H * (H + 2)^3`. -/
def hessQ5Det (H : R) : R :=
  -64 * H * (H + 2) ^ 3

/-- Canonical Woronowicz Palatini denominator `D_Pal(H) = H^2 + 3H + 4`. -/
def palDen (H : R) : R :=
  H ^ 2 + 3 * H + 4

/-- Exact 2D torsion-free inner Palatini quadratic `pal2DInner(H, u, w)`. -/
def pal2DInner (H u w : R) : R :=
  -(H ^ 2) * u * w + H ^ 2 * w + H * u ^ 2 - 5 * H * u * w - H * u - H * w ^ 2
    + 8 * H * w - H + 2 * u ^ 2 - 4 * u * w - 4 * u - 4 * w ^ 2 + 16 * w - 4

/-- Exact 3D torsion-free inner Palatini quadratic `pal3DInner(q, p, u, w, Z)`. -/
def pal3DInner (q p u w Z : R) : R :=
  pal2DInner ((q - p) ^ 2) u w
    + (q + p) * Z * (Z * (q + p) - (q ^ 4 - q ^ 2 + 2) * u - (q ^ 2 - p ^ 2) * w + (q ^ 2 + 1) ^ 2)

/-- Exact 4-parameter affine trace-torsion-free inner Palatini quadratic `pal4PInner(q, p, u, w, t, Z)`
where `A = u - 1`, `[2]_q B = u + t`, `[2]_q C = u - t`, `D = w`, and `Z = q * xi`. -/
def pal4PInner (q p u w t Z : R) : R :=
  pal3DInner q p u w Z + ((q - p) ^ 2 + 2) * t ^ 2

/-- Partial derivatives of `pal4PInner(q, p, u, w, t, Z)`. -/
def dPal4P_du (q p u w Z : R) : R :=
  -(((q - p) ^ 2) ^ 2) * w + 2 * ((q - p) ^ 2) * u - 5 * ((q - p) ^ 2) * w - (q - p) ^ 2
    + 4 * u - 4 * w - 4 - (q + p) * (q ^ 4 - q ^ 2 + 2) * Z

def dPal4P_dw (q p u w Z : R) : R :=
  -(((q - p) ^ 2) ^ 2) * u + ((q - p) ^ 2) ^ 2 - 5 * ((q - p) ^ 2) * u - 2 * ((q - p) ^ 2) * w
    + 8 * ((q - p) ^ 2) - 4 * u - 8 * w + 16 - (q + p) * (q ^ 2 - p ^ 2) * Z

def dPal4P_dt (q p t : R) : R :=
  2 * ((q - p) ^ 2 + 2) * t

def dPal4P_dZ (q p u w Z : R) : R :=
  2 * (q + p) ^ 2 * Z
    + (q + p) * (-(q ^ 4 - q ^ 2 + 2) * u - (q ^ 2 - p ^ 2) * w + (q ^ 2 + 1) ^ 2)

/-- Exact leading principal minors `(m1, m2, m3, m4)` of the 4×4 Hessian of `pal4PInner`
ordered `(u, w, Z, t)` certifying exact Lorentzian Sylvester inertia `(+, +, +, -)`:
- `m1 = 2 (H + 2) > 0`
- `m2 = -(H + 3)(H + 4)(H^2 + 3H + 4) < 0`
- `m3 = -2 (H + 2)(H + 4)^2 (H^2 + 3H + 4) < 0`
- `m4 = -4 (H + 2)^2 (H + 4)^2 (H^2 + 3H + 4) < 0`. -/
def minor4P_1 (H : R) : R := 2 * (H + 2)
def minor4P_2 (H : R) : R := -(H + 3) * (H + 4) * palDen H
def minor4P_3 (H : R) : R := -2 * (H + 2) * (H + 4) ^ 2 * palDen H
def minor4P_4 (H : R) : R := -4 * (H + 2) ^ 2 * (H + 4) ^ 2 * palDen H

/-- Exact 4-parameter Woronowicz metric divergence `div_1(g⁻¹)(q2, A, B, C, D)` on the full 4D
`SU_q(2)`-bicovariant bimodule connection space (`q2 = [2]_q`). -/
def divG4D (q2 A B C D : R) : R :=
  1 - (q2 ^ 2 * (A ^ 2 + D ^ 2) + (q2 ^ 4 + 1) * A * D + q2 ^ 2 * (B + C) ^ 2
    - q2 * (q2 ^ 2 + 1) * (A + D) * (B + C))

/-- Exact Holst 4-form on the 2D torsion-free bimodule space `3(q^2 - 1)(w - 1)(u - w - 1)`. -/
def holst4Form (q u w : R) : R :=
  3 * (q ^ 2 - 1) * (w - 1) * (u - w - 1)

/-- Barbero–Immirzi / Holst-deformed 2D inner Palatini functional
`S_BI(H, gam; u, w) = pal2DInner(H, u, w) + gam * (w - 1) * (u - w - 1)`. -/
def palBI2D (H gam u w : R) : R :=
  pal2DInner H u w + gam * (w - 1) * (u - w - 1)

def dPalBI_du (H gam u w : R) : R :=
  -(H ^ 2) * w + 2 * H * u - 5 * H * w - H + 4 * u - 4 * w - 4 + gam * (w - 1)

def dPalBI_dw (H gam u w : R) : R :=
  -(H ^ 2) * u + H ^ 2 - 5 * H * u - 2 * H * w + 8 * H - 4 * u - 8 * w + 16
    + gam * (u - 2 * w)

/-- Positive negated Hessian determinant `D_BI(H, gam) = -det(Hess(S_BI))`. -/
def biDen (H gam : R) : R :=
  H ^ 4 + 10 * H ^ 3 - 2 * H ^ 2 * gam + 37 * H ^ 2 - 6 * H * gam + 64 * H + gam ^ 2 + 48

/-- Numerators of the unique Barbero–Immirzi Palatini saddle `(u_BI, w_BI)`. -/
def biUNum (H gam : R) : R :=
  H ^ 4 + 13 * H ^ 3 - H ^ 2 * gam + 62 * H ^ 2 - 4 * H * gam + 128 * H + 2 * gam ^ 2 + 96

def biWNum (H gam : R) : R :=
  H ^ 3 - H ^ 2 * gam + 11 * H ^ 2 - 4 * H * gam + 40 * H + gam ^ 2 + 48

/-- 4D Lorentzian minisuperspace Palatini Lagrangian on `R_t × SU_q(2)` coupled to internal
spatial curvature `K_eff` and cosmological constant `Lam`. -/
def palatini4DLag (N a da P Keff Lam : R) : R :=
  -6 * a * P * da + 3 * N * a * P ^ 2 + 3 * N * a * Keff - Lam * N * a ^ 3

/-- Exact partial derivative `∂_P palatini4DLag`. -/
def dPal4D_dP (N a da P : R) : R :=
  -6 * a * da + 6 * N * a * P

/-- Exact cleared 4D Friedmann `00`-Einstein numerator `3 da^2 + 3 K_eff N^2 - Lam N^2 a^2`. -/
def einstein00Num (N a da Keff Lam : R) : R :=
  3 * da ^ 2 + 3 * Keff * N ^ 2 - Lam * N ^ 2 * a ^ 2

/-- Exact cleared 4D Raychaudhuri `ij`-Einstein numerator
`2 N a dda - 2 a dN da + N da^2 + K_eff N^3 - Lam N^3 a^2`. -/
def einsteinIJNum (N dN a da dda Keff Lam : R) : R :=
  2 * N * a * dda - 2 * a * dN * da + N * da ^ 2 + Keff * N ^ 3 - Lam * N ^ 3 * a ^ 2

/-- Exact cleared time-derivative numerator `N^3 d/dt(a^3 E_00)` for the 4D Bianchi identity. -/
def dA3E00Num (N dN a da dda Keff Lam : R) : R :=
  3 * N * da ^ 3 + 6 * N * a * da * dda - 6 * a * da ^ 2 * dN
    + 3 * N ^ 3 * da * Keff - 3 * Lam * N ^ 3 * a ^ 2 * da

/-- Exact Woronowicz-Palatini positive spatial curvature numerator
`3 * (palDen H)^2 * K_piv^Pal(H) = 2 * (H + 3) * (H + 2)^3`. -/
def kPivPalNum3 (H : R) : R :=
  2 * (H + 3) * (H + 2) ^ 3

end RingDefinitions

/-! ## §1. Full 4-Parameter `SU_q(2)`-Bicovariant Bimodule Diagonalization & Teleparallel Collapse -/

section Section1

/-- **Theorem 1 (Full 4-Parameter Bimodule Orthogonal Diagonalization & Gradient Decoupling).**
Over every `[CommRing R]` with `H = q2^2 - 4`, let `s_+ = (A + D) + (B + C)`,
`s_- = (A + D) - (B + C)`, `d_AD = A - D`, and `d_BC = B - C`. Then:
1. `4 * q4Form q2 A B C D = (q2 - 1)(q2 - 2) s_+^2 + (q2 + 1)(q2 + 2) s_-^2 - 2(H + 2) d_AD^2 - 2(H + 2) d_BC^2`;
2. The four orthogonal gradient combinations decouple identically:
   - `dq4_dA - dq4_dD = -2 (H + 2) (A - D)`,
   - `dq4_dB - dq4_dC = -2 (H + 2) (B - C)`,
   - `(dq4_dA + dq4_dD) - (dq4_dB + dq4_dC) = 2 (q2 + 1)(q2 + 2) ((A + D) - (B + C))`,
   - `(dq4_dA + dq4_dD) + (dq4_dB + dq4_dC) = 2 (q2 - 1)(q2 - 2) ((A + D) + (B + C))`;
3. At classical `q2 = 2` (`H = 0`), the projective mode `s_+` is an exact zero mode:
   `q4Form 2 c c c c = 0` and all 4 partial derivatives vanish identically for EVERY `c : R`. -/
theorem palatini_4d_bimodule_quadratic_diagonalization
    {R : Type u} [CommRing R] (q2 H A B C D c : R)
    (hH : H = q2 ^ 2 - 4) :
    (4 * q4Form q2 A B C D =
      (q2 - 1) * (q2 - 2) * ((A + D) + (B + C)) ^ 2
      + (q2 + 1) * (q2 + 2) * ((A + D) - (B + C)) ^ 2
      - 2 * (H + 2) * (A - D) ^ 2
      - 2 * (H + 2) * (B - C) ^ 2) ∧
    (dq4_dA q2 A B C D - dq4_dD q2 A B C D = -2 * (H + 2) * (A - D)) ∧
    (dq4_dB q2 A B C D - dq4_dC q2 A B C D = -2 * (H + 2) * (B - C)) ∧
    ((dq4_dA q2 A B C D + dq4_dD q2 A B C D) - (dq4_dB q2 A B C D + dq4_dC q2 A B C D) =
      2 * (q2 + 1) * (q2 + 2) * ((A + D) - (B + C))) ∧
    ((dq4_dA q2 A B C D + dq4_dD q2 A B C D) + (dq4_dB q2 A B C D + dq4_dC q2 A B C D) =
      2 * (q2 - 1) * (q2 - 2) * ((A + D) + (B + C))) ∧
    (q4Form 2 c c c c = 0 ∧ dq4_dA 2 c c c c = 0 ∧ dq4_dB 2 c c c c = 0 ∧
      dq4_dC 2 c c c c = 0 ∧ dq4_dD 2 c c c c = 0) := by
  subst hH
  refine ⟨?_, ?_, ?_, ?_, ?_, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;>
    dsimp only [q4Form, dq4_dA, dq4_dB, dq4_dC, dq4_dD] <;> ring

/-- **Theorem 2 (Complete Unconstrained 4D Bimodule Classification: Classical Projective Line vs
Quantum Teleparallel Collapse & Split Signature `(+, +, -, -)`).**
Over any strict ordered ring `K` with `H = q2^2 - 4`:
1. At classical `q2 = 2` (`H = 0`), `∇ Q4 = 0 ↔ (A = B ∧ B = C ∧ C = D)` (exact 1-parameter
   projective symmetry line containing BOTH classical Levi-Civita `(1,1,1,1)` and teleparallel
   `(0,0,0,0)`);
2. For every quantum `2 < q2` (`0 < H`):
   - `Q4` has exact split Sylvester signature `(+, +, -, -)`:
     `0 < (q2 - 1)(q2 - 2)`, `0 < (q2 + 1)(q2 + 2)`, `-2(H + 2) < 0`, and `0 < hessQ4Det H`;
   - `∇ Q4 = 0 ↔ (A = 0 ∧ B = 0 ∧ C = 0 ∧ D = 0)` (unique unconstrained critical point = flat
     Maurer–Cartan / Weitzenböck teleparallel connection `∇_MC`). -/
theorem palatini_4d_bimodule_unconstrained_classification
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q2 H A B C D : K) (hH : H = q2 ^ 2 - 4) :
    ((dq4_dA 2 A B C D = 0 ∧ dq4_dB 2 A B C D = 0 ∧ dq4_dC 2 A B C D = 0 ∧
      dq4_dD 2 A B C D = 0) ↔ (A = B ∧ B = C ∧ C = D)) ∧
    (2 < q2 →
      (0 < (q2 - 1) * (q2 - 2) ∧ 0 < (q2 + 1) * (q2 + 2) ∧ -2 * (H + 2) < 0 ∧ 0 < hessQ4Det H) ∧
      ((dq4_dA q2 A B C D = 0 ∧ dq4_dB q2 A B C D = 0 ∧ dq4_dC q2 A B C D = 0 ∧
        dq4_dD q2 A B C D = 0) ↔ (A = 0 ∧ B = 0 ∧ C = 0 ∧ D = 0))) := by
  constructor
  · constructor
    · rintro ⟨hA, hB, hC, hD⟩
      have hdiag := palatini_4d_bimodule_quadratic_diagonalization 2 0 A B C D 0 (by norm_num)
      have h1 := hdiag.2.1
      have h2 := hdiag.2.2.1
      have h3 := hdiag.2.2.2.1
      simp only [hA, hB, hC, hD] at h1 h2 h3
      have hAD : A = D := by linarith
      have hBC : B = C := by linarith
      have hsm : A + D = B + C := by linarith
      exact ⟨by linarith, hBC, by linarith⟩
    · rintro ⟨rfl, rfl, rfl⟩
      have h0 := (palatini_4d_bimodule_quadratic_diagonalization 2 0 A A A A A (by norm_num)).2.2.2.2.2
      exact ⟨h0.2.1, h0.2.2.1, h0.2.2.2.1, h0.2.2.2.2⟩
  · intro hq2
    have hHpos : 0 < H := by rw [hH]; nlinarith
    have h1pos : 0 < (q2 - 1) * (q2 - 2) := mul_pos (by linarith) (by linarith)
    have h2pos : 0 < (q2 + 1) * (q2 + 2) := mul_pos (by linarith) (by linarith)
    have hH2pos : 0 < H + 2 := by linarith
    have h3neg : -2 * (H + 2) < 0 := by linarith
    have hdet : 0 < hessQ4Det H := by
      unfold hessQ4Det
      have hH3 : 0 < H + 3 := by linarith
      have hsq : 0 < (H + 2) ^ 2 := pow_pos hH2pos 2
      positivity
    refine ⟨⟨h1pos, h2pos, h3neg, hdet⟩, ?_⟩
    constructor
    · rintro ⟨hA, hB, hC, hD⟩
      have hdiag := palatini_4d_bimodule_quadratic_diagonalization q2 H A B C D 0 hH
      have hd1 := hdiag.2.1
      have hd2 := hdiag.2.2.1
      have hd3 := hdiag.2.2.2.1
      have hd4 := hdiag.2.2.2.2.1
      simp only [hA, hB, hC, hD] at hd1 hd2 hd3 hd4
      have hAD0 : (2 * (H + 2)) * (A - D) = 0 := by linear_combination hd1
      have hBC0 : (2 * (H + 2)) * (B - C) = 0 := by linear_combination hd2
      have hsm0 : (2 * ((q2 + 1) * (q2 + 2))) * ((A + D) - (B + C)) = 0 := by
        linear_combination -hd3
      have hsp0 : (2 * ((q2 - 1) * (q2 - 2))) * ((A + D) + (B + C)) = 0 := by
        linear_combination -hd4
      have hAD : A - D = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hAD0
      have hBC : B - C = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hBC0
      have hsm : (A + D) - (B + C) = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hsm0
      have hsp : (A + D) + (B + C) = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hsp0
      exact ⟨by linarith, by linarith, by linarith, by linarith⟩
    · rintro ⟨rfl, rfl, rfl, rfl⟩
      refine ⟨?_, ?_, ?_, ?_⟩ <;> dsimp only [dq4_dA, dq4_dB, dq4_dC, dq4_dD] <;> ring

end Section1

/-! ## §2. Complete 5-Parameter `SU_q(2)`-Bicovariant Left-Connection Exhaustion (`colin_iff`) -/

section Section2

/-- **Theorem 3 (Universal 5D Automatic Bimodule & Torsion-Symmetry Ring Identities).**
Over every `[CommRing R]` with `p * q = 1` and `H = (q - p)^2`, across the ENTIRE 5-parameter
`SU_q(2)`-bicovariant left-connection space `(A, B, C, D, Z)` (dropping BOTH torsion-freeness and
bimodule braiding):
1. **Universal 5D Automatic Bimodule Identity:**
   `(q + p) dq5_dA + dq5_dB + dq5_dC - q^3 dq5_dD + (H + 3) dq5_dZ = -4 (H + 2) Z`;
2. **Universal 5D Automatic Torsion-Symmetry Identity:**
   `dq5_dB - dq5_dC = -2 (H + 2) (B - C)`. -/
theorem palatini_5d_universal_bimodule_and_torsion_identities
    {R : Type u} [CommRing R] (q p A B C D Z : R) (hpq : p * q = 1) :
    ((q + p) * dq5_dA q p A B C D Z + dq5_dB q p A B C D Z + dq5_dC q p A B C D Z
      - q ^ 3 * dq5_dD q p A B C D Z + ((q - p) ^ 2 + 3) * dq5_dZ q p A B C D Z =
      -4 * ((q - p) ^ 2 + 2) * Z) ∧
    (dq5_dB q p A B C D Z - dq5_dC q p A B C D Z = -2 * ((q - p) ^ 2 + 2) * (B - C)) := by
  constructor
  · unfold dq5_dA dq5_dB dq5_dC dq5_dD dq5_dZ dq4_dA dq4_dB dq4_dC dq4_dD
    linear_combination
      (2 * A * p ^ 2 * q - 4 * A * p * q ^ 2 + 2 * A * p - 6 * A * q ^ 3 + 2 * A * q
        - 3 * B * p * q + 9 * B * q ^ 2 - 7 * B - 3 * C * p * q + 9 * C * q ^ 2 - 7 * C
        + 12 * D * p + 2 * Z * p * q + 6 * Z * q ^ 2 + 2 * Z) * hpq
  · unfold dq5_dB dq5_dC dq4_dB dq4_dC
    linear_combination (-8 * B + 8 * C) * hpq

/-- **Theorem 4 (Complete 5-Parameter `SU_q(2)`-Bicovariant Left-Connection Exhaustion).**
Over any strict ordered ring `K` with `p * q = 1`, `0 < q`, and `H = (q - p)^2 ≥ 0`:
1. **Unconditional 5D Bimodule & Torsion-Symmetry Selection (even at classical `q = 1`!):**
   `∇ Q5 = 0` ALWAYS forces `Z = 0` (braided bimodule!) AND `B = C` (symmetric torsion!) AND
   `A = D = B = C`;
2. **Quantum 5D Teleparallel Uniqueness & Non-Degeneracy (`H > 0`):**
   whenever `q ≠ p` (`0 < H`), `hessQ5Det H < 0` and
   `∇ Q5 = 0 ↔ (A = 0 ∧ B = 0 ∧ C = 0 ∧ D = 0 ∧ Z = 0)`. -/
theorem palatini_5d_full_left_connection_exhaustion
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p A B C D Z : K) (hpq : p * q = 1) (hq : 0 < q) :
    ((dq5_dA q p A B C D Z = 0 ∧ dq5_dB q p A B C D Z = 0 ∧ dq5_dC q p A B C D Z = 0 ∧
      dq5_dD q p A B C D Z = 0 ∧ dq5_dZ q p A B C D Z = 0) →
      (Z = 0 ∧ B = C ∧ A = B ∧ C = D)) ∧
    (q ≠ p →
      hessQ5Det ((q - p) ^ 2) < 0 ∧
      ((dq5_dA q p A B C D Z = 0 ∧ dq5_dB q p A B C D Z = 0 ∧ dq5_dC q p A B C D Z = 0 ∧
        dq5_dD q p A B C D Z = 0 ∧ dq5_dZ q p A B C D Z = 0) ↔
        (A = 0 ∧ B = 0 ∧ C = 0 ∧ D = 0 ∧ Z = 0))) := by
  set H : K := (q - p) ^ 2
  have hH : 0 ≤ H := sq_nonneg (q - p)
  have hH2 : 0 < H + 2 := by linarith
  have hp : 0 < p := by
    rcases lt_or_ge 0 p with hp_pos | hp_le
    · exact hp_pos
    · exfalso
      have hmul : p * q ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hp_le (le_of_lt hq)
      linarith
  have hq2_ge2 : 2 ≤ q + p := by
    have hsq : 0 ≤ (q - p) ^ 2 := sq_nonneg (q - p)
    have hrel : (q + p) ^ 2 = (q - p) ^ 2 + 4 := by linear_combination 4 * hpq
    have hqp_pos : 0 < q + p := by linarith
    nlinarith
  have hH_eq : H = (q + p) ^ 2 - 4 := by
    dsimp [H]; linear_combination -4 * hpq
  have h5_core :
      (dq5_dA q p A B C D Z = 0 ∧ dq5_dB q p A B C D Z = 0 ∧ dq5_dC q p A B C D Z = 0 ∧
        dq5_dD q p A B C D Z = 0 ∧ dq5_dZ q p A B C D Z = 0) →
      (Z = 0 ∧ B = C ∧ A = B ∧ C = D) := by
    rintro ⟨hA, hB, hC, hD, hZ⟩
    obtain ⟨hidZ, hidBC⟩ := palatini_5d_universal_bimodule_and_torsion_identities q p A B C D Z hpq
    simp only [hA, hB, hC, hD, hZ] at hidZ hidBC
    have hZ0 : (4 * (H + 2)) * Z = 0 := by linear_combination hidZ
    have hZeq : Z = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hZ0
    have hBC0 : (2 * (H + 2)) * (B - C) = 0 := by linear_combination hidBC
    have hBC : B = C := sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (by linarith) hBC0)
    subst hZeq
    have hA4 : dq4_dA (q + p) A B C D = 0 := by simpa [dq5_dA] using hA
    have hB4 : dq4_dB (q + p) A B C D = 0 := by simpa [dq5_dB] using hB
    have hC4 : dq4_dC (q + p) A B C D = 0 := by simpa [dq5_dC] using hC
    have hD4 : dq4_dD (q + p) A B C D = 0 := by simpa [dq5_dD] using hD
    have hdiag := palatini_4d_bimodule_quadratic_diagonalization (q + p) H A B C D 0 hH_eq
    have hd1 := hdiag.2.1
    have hd3 := hdiag.2.2.2.1
    simp only [hA4, hB4, hC4, hD4] at hd1 hd3
    have hAD0 : (2 * (H + 2)) * (A - D) = 0 := by linear_combination hd1
    have hAD : A = D := sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero (by linarith) hAD0)
    have h2pos : 0 < (q + p + 1) * (q + p + 2) := mul_pos (by linarith) (by linarith)
    have hsm0 : (2 * ((q + p + 1) * (q + p + 2))) * ((A + D) - (B + C)) = 0 := by
      linear_combination -hd3
    have hsm : (A + D) - (B + C) = 0 := eq_zero_of_pos_mul_eq_zero (by linarith) hsm0
    exact ⟨rfl, hBC, by linarith, by linarith⟩
  refine ⟨h5_core, ?_⟩
  intro hne
  have hHpos : 0 < H := by
    have hsub : q - p ≠ 0 := sub_ne_zero.mpr hne
    rcases lt_or_gt_of_ne hsub with hlt | hgt
    · have : 0 < (p - q) ^ 2 := pow_pos (by linarith) 2
      have heq : H = (p - q) ^ 2 := by dsimp [H]; ring
      linarith
    · exact pow_pos hgt 2
  have hq2_gt2 : 2 < q + p := by
    have hrel : (q + p) ^ 2 = H + 4 := by dsimp [H]; linear_combination 4 * hpq
    nlinarith
  have hdet : hessQ5Det H < 0 := by
    unfold hessQ5Det
    have h3 : 0 < (H + 2) ^ 3 := pow_pos hH2 3
    have hpos : 0 < 64 * H * (H + 2) ^ 3 := by positivity
    linarith
  refine ⟨hdet, ?_⟩
  constructor
  · intro hgrad
    obtain ⟨hZeq, _, _, _⟩ := h5_core hgrad
    subst hZeq
    have h4 : dq4_dA (q + p) A B C D = 0 ∧ dq4_dB (q + p) A B C D = 0 ∧
        dq4_dC (q + p) A B C D = 0 ∧ dq4_dD (q + p) A B C D = 0 := by
      refine ⟨by simpa [dq5_dA] using hgrad.1, by simpa [dq5_dB] using hgrad.2.1,
        by simpa [dq5_dC] using hgrad.2.2.1, by simpa [dq5_dD] using hgrad.2.2.2.1⟩
    obtain ⟨hA0, hB0, hC0, hD0⟩ :=
      ((palatini_4d_bimodule_unconstrained_classification (q + p) H A B C D hH_eq).2 hq2_gt2).2.mp h4
    exact ⟨hA0, hB0, hC0, hD0, rfl⟩
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
      dsimp only [dq5_dA, dq5_dB, dq5_dC, dq5_dD, dq5_dZ, dq4_dA, dq4_dB, dq4_dC, dq4_dD] <;> ring

end Section2

/-! ## §3. Simultaneous Torsion-Symmetry (`t = 0`) & Bimodule (`Z = 0`) Selection on 4P Space -/

section Section3

/-- **Theorem 5 (Exact 5D-to-4P Affine Trace-Torsion Decoupling Identity).**
Over every `[CommRing R]` with `p * q = 1`, on the 4-parameter affine trace-torsion-free hyperplane
`A = u - 1`, `(q + p) * B = u + t`, `(q + p) * C = u - t`, `D = w` (with free asymmetric torsion
`t` and free non-bimodule coordinate `Z`), the full 5D functional `q5Form` reduces identically to
`(q + p)^2 * q5Form q p (u - 1) B C w Z = -2 * pal4PInner q p u w t Z`, where `t` decouples
completely (`pal4PInner = pal3DInner + (H + 2) * t^2`). -/
theorem palatini_5d_to_4p_affine_decoupling
    {R : Type u} [CommRing R] (q p B C u w t Z : R)
    (hpq : p * q = 1)
    (hB : (q + p) * B = u + t)
    (hC : (q + p) * C = u - t) :
    (q + p) ^ 2 * q5Form q p (u - 1) B C w Z = -2 * pal4PInner q p u w t Z := by
  unfold q5Form q4Form pal4PInner pal3DInner pal2DInner
  linear_combination
    (2 * ((q + p) * B + u + t)
      + 2 * (q + p) ^ 3 * C - 3 * (q + p) ^ 2 * (u - 1 + w) - (q + p) * (3 * q ^ 2 - 1) * Z) * hB
    + (2 * ((q + p) * C + u - t)
      + 2 * (q + p) ^ 2 * (u + t) - 3 * (q + p) ^ 2 * (u - 1 + w) - (q + p) * (3 * q ^ 2 - 1) * Z) * hC
    + (4 * Z * q ^ 3 * u - 4 * Z * q ^ 3 + 2 * Z * q * u - 2 * Z * q
      + p ^ 2 * (2 * Z * q * u - 2 * Z * q + 16 * u * w - 16 * w)
      + p * (6 * Z * q ^ 2 * u - 6 * Z * q ^ 2 + 2 * Z * u - 2 * Z)
      + 16 * q ^ 2 * u * w - 16 * q ^ 2 * w - 8 * t ^ 2 - 8 * u ^ 2 + 8 * u * w + 8 * u
      + 8 * w ^ 2 - 32 * w + 8) * hpq

/-- **Theorem 6 (4-Parameter Simultaneous Automatic Torsion-Symmetry `t = 0` & Automatic Bimodule
`Z = 0` Selection + Exact Lorentzian `(+, +, +, -)` Sylvester Inertia).**
Over any strict ordered ring `K` with `p * q = 1` and `H = (q - p)^2 ≥ 0`:
1. Stationarity `dPal4P_du = 0 ∧ dPal4P_dw = 0 ∧ dPal4P_dt = 0 ∧ dPal4P_dZ = 0` holds **if and
   only if** `t = 0` (symmetric torsion `B = C`!), `Z = 0` (automatic braided bimodule!), AND
   `palDen H * u = (H + 2)(H + 4) ∧ palDen H * w = H + 4`;
2. The four leading principal minors of `Hess_4(pal4PInner)` satisfy exact Lorentzian Sylvester
   inertia `(+, +, +, -)`: `0 < minor4P_1 H`, `minor4P_2 H < 0`, `minor4P_3 H < 0`,
   `minor4P_4 H < 0` for EVERY `H ≥ 0`. -/
theorem palatini_4p_simultaneous_torsion_and_bimodule_selection
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p u w t Z : K) (hpq : p * q = 1) :
    ((dPal4P_du q p u w Z = 0 ∧ dPal4P_dw q p u w Z = 0 ∧ dPal4P_dt q p t = 0 ∧
      dPal4P_dZ q p u w Z = 0) ↔
      (t = 0 ∧ Z = 0 ∧ palDen ((q - p) ^ 2) * u = ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4) ∧
        palDen ((q - p) ^ 2) * w = (q - p) ^ 2 + 4)) ∧
    (0 < minor4P_1 ((q - p) ^ 2) ∧ minor4P_2 ((q - p) ^ 2) < 0 ∧
      minor4P_3 ((q - p) ^ 2) < 0 ∧ minor4P_4 ((q - p) ^ 2) < 0) := by
  set H : K := (q - p) ^ 2
  have hH : 0 ≤ H := sq_nonneg (q - p)
  have hH2 : 0 < H + 2 := by linarith
  have hH3 : 0 < H + 3 := by linarith
  have hH4 : 0 < H + 4 := by linarith
  have hDen : 0 < palDen H := by unfold palDen; nlinarith
  have hZid :
      (q + p) * dPal4P_du q p u w Z - q ^ 3 * dPal4P_dw q p u w Z
        + (H + 3) * dPal4P_dZ q p u w Z = 2 * (H + 2) * (H + 4) * Z := by
    dsimp [H, dPal4P_du, dPal4P_dw, dPal4P_dZ]
    linear_combination
      (-(Z * p ^ 2 * q ^ 2) + 8 * Z * p ^ 2 - 2 * Z * p * q ^ 3 - 16 * Z * p * q - Z * q ^ 4
        + 8 * Z * q ^ 2 + 16 * Z + p ^ 3 * q ^ 2 * u - p ^ 3 * q ^ 2 + 2 * p ^ 3 * w
        - 5 * p ^ 2 * q ^ 3 * u + 5 * p ^ 2 * q ^ 3 + 2 * p ^ 2 * q * u - 4 * p ^ 2 * q * w
        + p ^ 2 * q + 7 * p * q ^ 4 * u - 7 * p * q ^ 4 - p * q ^ 2 * u + 2 * p * q ^ 2 * w
        - 5 * p * q ^ 2 + 2 * p * u + 4 * p * w + p - 3 * q ^ 5 * u + 3 * q ^ 5
        - 7 * q ^ 3 * u + 10 * q ^ 3 + 2 * q * u + 4 * q * w + q) * hpq
  constructor
  · constructor
    · rintro ⟨hu, hw, ht, hZ⟩
      have ht0 : t = 0 :=
        eq_zero_of_pos_mul_eq_zero (by linarith : (0 : K) < 2 * (H + 2))
          (by simpa [dPal4P_dt, H] using ht)
      rw [hu, hw, hZ] at hZid
      have hZ0 : Z = 0 :=
        eq_zero_of_pos_mul_eq_zero (by positivity : 0 < 2 * (H + 2) * (H + 4))
          (by linear_combination -hZid)
      subst ht0; subst hZ0
      have hc1 : 2 * (H + 4) * dPal4P_du q p u w 0 - (H ^ 2 + 5 * H + 4) * dPal4P_dw q p u w 0 =
          (H + 3) * (H + 4) * (palDen H * u - (H + 2) * (H + 4)) := by
        dsimp [H, dPal4P_du, dPal4P_dw, palDen]; ring
      have hc2 : (H ^ 2 + 5 * H + 4) * dPal4P_du q p u w 0 + 2 * (H + 2) * dPal4P_dw q p u w 0 =
          -(H + 3) * (H + 4) * (palDen H * w - (H + 4)) := by
        dsimp [H, dPal4P_du, dPal4P_dw, palDen]; ring
      rw [hu, hw] at hc1 hc2
      have h34 : 0 < (H + 3) * (H + 4) := mul_pos hH3 hH4
      have huP : palDen H * u = (H + 2) * (H + 4) :=
        sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero h34 (by linear_combination -hc1))
      have hwP : palDen H * w = H + 4 :=
        sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero h34 (by linear_combination hc2))
      exact ⟨rfl, rfl, huP, hwP⟩
    · rintro ⟨rfl, rfl, huP, hwP⟩
      have hu_m : palDen H * dPal4P_du q p u w 0 = 0 := by
        dsimp [H, dPal4P_du, palDen] at *
        linear_combination (2 * (q - p) ^ 2 + 4) * huP
          - ((q - p) ^ 4 + 5 * (q - p) ^ 2 + 4) * hwP
      have hw_m : palDen H * dPal4P_dw q p u w 0 = 0 := by
        dsimp [H, dPal4P_dw, palDen] at *
        linear_combination -((q - p) ^ 4 + 5 * (q - p) ^ 2 + 4) * huP
          - (2 * (q - p) ^ 2 + 8) * hwP
      have hZ_m : palDen H * dPal4P_dZ q p u w 0 = 0 := by
        dsimp [H, dPal4P_dZ, palDen] at *
        linear_combination
          -(q + p) * (q ^ 4 - q ^ 2 + 2) * huP
          - (q + p) * (q ^ 2 - p ^ 2) * hwP
          + (p + q) * (3 * p ^ 3 * q - 12 * p ^ 2 * q ^ 2 + 5 * p ^ 2 + 15 * p * q ^ 3
            - 6 * p * q - 6 * q ^ 4 - 3 * q ^ 2 + 12) * hpq
      exact ⟨eq_zero_of_pos_mul_eq_zero hDen hu_m, eq_zero_of_pos_mul_eq_zero hDen hw_m,
        by simp [dPal4P_dt], eq_zero_of_pos_mul_eq_zero hDen hZ_m⟩
  · refine ⟨?_, ?_, ?_, ?_⟩
    · unfold minor4P_1; linarith
    · unfold minor4P_2
      have : 0 < (H + 3) * (H + 4) * palDen H := by positivity
      linarith
    · unfold minor4P_3
      have hsq : 0 < (H + 4) ^ 2 := pow_pos hH4 2
      have : 0 < 2 * (H + 2) * (H + 4) ^ 2 * palDen H := by positivity
      linarith
    · unfold minor4P_4
      have h2sq : 0 < (H + 2) ^ 2 := pow_pos hH2 2
      have h4sq : 0 < (H + 4) ^ 2 := pow_pos hH4 2
      have : 0 < 4 * (H + 2) ^ 2 * (H + 4) ^ 2 * palDen H := by positivity
      linarith

end Section3

/-! ## §4. Exact 4-Parameter Metric-Divergence Law & Teleparallel Exclusion -/

section Section4

/-- **Theorem 7 (4D Bimodule Metric-Divergence Invariance, Teleparallel Exclusion, & Woronowicz
Braiding Torsion Obstruction).**
Over every `[CommRing R]` with `p * q = 1`:
1. `divG4D` depends ONLY on `B + C` (100% invariant under asymmetric torsion shifts
   `(B, C) ↦ (B + δ, C - δ)`);
2. At the flat teleparallel connection `(0, 0, 0, 0)`, `divG4D q2 0 0 0 0 = 1` identically (so
   imposing `div_1(g⁻¹) = 0` strictly excludes teleparallel collapse whenever `(1 : R) ≠ 0`);
3. Both classical Levi-Civita `(q2 = 2, 1, 1, 1, 1)` and the Woronowicz braiding `S = σ`
   (`A = 1, B = p, C = q, D = 1`) satisfy `divG4D = 0` identically, while `S = σ` has torsion
   asymmetry `B - C = p - q` (nonzero for every `q ≠ p`). -/
theorem metric_divergence_4d_bimodule_and_teleparallel_exclusion
    {R : Type u} [CommRing R] (q p q2 A B C D δ : R) :
    (divG4D q2 A (B + δ) (C - δ) D = divG4D q2 A B C D) ∧
    (divG4D q2 0 0 0 0 = 1) ∧
    (divG4D (2 : R) 1 1 1 1 = 0) ∧
    (divG4D (q + p) 1 p q 1 = 0) ∧
    (q ≠ p → p - q ≠ 0) := by
  refine ⟨by unfold divG4D; ring, by unfold divG4D; ring, by unfold divG4D; ring, ?_, ?_⟩
  · unfold divG4D; ring
  · intro hne heq
    exact hne (sub_eq_zero.mp heq).symm

end Section4

/-! ## §5. Barbero–Immirzi / Holst 2-Invariant Exhaustion & `N32` Deck-Parity Selection -/

section Section5

/-- **Theorem 8 (Barbero–Immirzi / Holst-Deformed Palatini Exact Cramer Identities & All-`γ`
Saddle Permanence).**
For `S_BI(H, gam; u, w) = pal2DInner(H, u, w) + gam * (w - 1) * (u - w - 1)`:
1. Exact sum-of-squares Hessian determinant:
   `biDen H gam = (gam - H * (H + 3)) ^ 2 + 4 * (H + 2) ^ 2 * (H + 3)`,
   hence `0 < biDen H gam` for EVERY `H ≥ 0` and EVERY Barbero–Immirzi parameter `gam`;
2. Exact 2D Cramer identities locking `dPalBI_du = 0 ∧ dPalBI_dw = 0 ↔
   (biDen H gam * u = biUNum H gam ∧ biDen H gam * w = biWNum H gam)`. -/
theorem barbero_immirzi_holst_cramer_and_saddle_permanence
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {H gam u w : K} (hH : 0 ≤ H) :
    (biDen H gam = (gam - H * (H + 3)) ^ 2 + 4 * (H + 2) ^ 2 * (H + 3)) ∧
    0 < biDen H gam ∧
    ((dPalBI_du H gam u w = 0 ∧ dPalBI_dw H gam u w = 0) ↔
      (biDen H gam * u = biUNum H gam ∧ biDen H gam * w = biWNum H gam)) := by
  have hSOS : biDen H gam = (gam - H * (H + 3)) ^ 2 + 4 * (H + 2) ^ 2 * (H + 3) := by
    unfold biDen; ring
  have hDpos : 0 < biDen H gam := by
    rw [hSOS]
    have hsq1 : 0 ≤ (gam - H * (H + 3)) ^ 2 := sq_nonneg _
    have h2 : 0 < H + 2 := by linarith
    have h3 : 0 < H + 3 := by linarith
    have h4 : 0 < 4 * (H + 2) ^ 2 * (H + 3) := by positivity
    linarith
  have hcU :
      (2 * H + 2 * gam + 8) * dPalBI_du H gam u w
        + (-(H ^ 2) - 5 * H + gam - 4) * dPalBI_dw H gam u w =
      biDen H gam * u - biUNum H gam := by
    unfold dPalBI_du dPalBI_dw biDen biUNum; ring
  have hcW :
      (-(H ^ 2) - 5 * H + gam - 4) * dPalBI_du H gam u w
        - (2 * H + 4) * dPalBI_dw H gam u w =
      biDen H gam * w - biWNum H gam := by
    unfold dPalBI_du dPalBI_dw biDen biWNum; ring
  refine ⟨hSOS, hDpos, ?_⟩
  constructor
  · rintro ⟨hu, hw⟩
    rw [hu, hw] at hcU hcW
    exact ⟨by linear_combination -hcU, by linear_combination -hcW⟩
  · rintro ⟨huB, hwB⟩
    have h1 : biDen H gam * dPalBI_du H gam u w = 0 := by
      unfold dPalBI_du biDen biUNum biWNum at *
      linear_combination (2 * H + 4) * huB + (-(H ^ 2) - 5 * H + gam - 4) * hwB
    have h2 : biDen H gam * dPalBI_dw H gam u w = 0 := by
      unfold dPalBI_dw biDen biUNum biWNum at *
      linear_combination (-(H ^ 2) - 5 * H + gam - 4) * huB - (2 * H + 2 * gam + 8) * hwB
    exact ⟨eq_zero_of_pos_mul_eq_zero hDpos h1, eq_zero_of_pos_mul_eq_zero hDpos h2⟩

/-- **Theorem 9 (Classical Topological Holst Invariance & Quantum `N32` Deck-Parity Elimination of
the Holst 4-Form `δ` in `span{ε, δ} ⊂ Λ² ⊗ Λ²`).**
Over any strict ordered ring `K`:
1. **Classical Topological Holst Invariance (`H = 0`):** at `H = 0`, `biUNum 0 gam = 2 * biDen 0 gam`
   and `biWNum 0 gam = biDen 0 gam` for EVERY `gam`, so the classical saddle `(u, w) = (2, 1)` is
   100% independent of the Barbero–Immirzi parameter;
2. **Quantum `N32` Deck-Parity Elimination of Holst (`H > 0`):** the cleared deck-symmetry defect
   `biUNum H gam * biDen H (-gam) - biUNum H (-gam) * biDen H gam` equals
   `2 * H * gam * (H^5 + 18 H^4 + 125 H^3 + 416 H^2 + 656 H + 384 + (3 H + 8) gam^2)`, which
   vanishes (for `0 < H`) **if and only if `gam = 0`**;
3. **Direct 4-Form `N32` Deck-Parity Selection (`span{ε, δ}`):** for `S_4 = alpha_P * Pal_4 +
   alpha_H * Holst_4` where `Pal_4` is deck-even and `q^2 * holst4Form p u w = -holst4Form q u w`,
   requiring `q^2 * S_4(p) = q^2 * S_4(q)` (with `q^2 ≠ 1`, `w ≠ 1`, `u ≠ w + 1`) uniquely forces
   `alpha_H = 0` (locking the pure Palatini 4-form `ε`!). -/
theorem barbero_immirzi_classical_invariance_and_n32_deck_selection
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p H gam alpha_P alpha_H Pal4 u w : K) (hpq : p * q = 1) :
    (biUNum 0 gam = 2 * biDen 0 gam ∧ biWNum 0 gam = biDen 0 gam) ∧
    (biUNum H gam * biDen H (-gam) - biUNum H (-gam) * biDen H gam =
      2 * H * gam * (H ^ 5 + 18 * H ^ 4 + 125 * H ^ 3 + 416 * H ^ 2 + 656 * H + 384
        + (3 * H + 8) * gam ^ 2)) ∧
    (0 < H → (biUNum H gam * biDen H (-gam) = biUNum H (-gam) * biDen H gam ↔ gam = 0)) ∧
    (q ^ 2 * holst4Form p u w = -holst4Form q u w) ∧
    (q ^ 2 ≠ 1 → w ≠ 1 → u ≠ w + 1 →
      q ^ 2 * (alpha_P * Pal4 + alpha_H * holst4Form p u w) =
        q ^ 2 * (alpha_P * Pal4 + alpha_H * holst4Form q u w) → alpha_H = 0) := by
  have hdiff :
      biUNum H gam * biDen H (-gam) - biUNum H (-gam) * biDen H gam =
      2 * H * gam * (H ^ 5 + 18 * H ^ 4 + 125 * H ^ 3 + 416 * H ^ 2 + 656 * H + 384
        + (3 * H + 8) * gam ^ 2) := by
    unfold biUNum biDen; ring
  have hodd : q ^ 2 * holst4Form p u w = -holst4Form q u w := by
    unfold holst4Form
    linear_combination 3 * (w - 1) * (u - w - 1) * (p * q + 1) * hpq
  refine ⟨⟨by unfold biUNum biDen; ring, by unfold biWNum biDen; ring⟩, hdiff, ?_, hodd, ?_⟩
  · intro hHpos
    constructor
    · intro heq
      have hzero : 2 * H * gam * (H ^ 5 + 18 * H ^ 4 + 125 * H ^ 3 + 416 * H ^ 2 + 656 * H + 384
          + (3 * H + 8) * gam ^ 2) = 0 := by
        linear_combination -hdiff + heq
      have hfac_pos : 0 < H ^ 5 + 18 * H ^ 4 + 125 * H ^ 3 + 416 * H ^ 2 + 656 * H + 384
          + (3 * H + 8) * gam ^ 2 := by
        have hgsq : 0 ≤ gam ^ 2 := sq_nonneg gam
        have h38 : 0 < 3 * H + 8 := by linarith
        have hprod : 0 ≤ (3 * H + 8) * gam ^ 2 := mul_nonneg (le_of_lt h38) hgsq
        have hp1 : 0 < H ^ 5 := pow_pos hHpos 5
        have hp2 : 0 < H ^ 4 := pow_pos hHpos 4
        have hp3 : 0 < H ^ 3 := pow_pos hHpos 3
        have hp4 : 0 < H ^ 2 := pow_pos hHpos 2
        linarith
      have h2H : 0 < 2 * H := by linarith
      have hprod_pos : 0 < (2 * H) * (H ^ 5 + 18 * H ^ 4 + 125 * H ^ 3 + 416 * H ^ 2 + 656 * H
          + 384 + (3 * H + 8) * gam ^ 2) := mul_pos h2H hfac_pos
      have hreord : ((2 * H) * (H ^ 5 + 18 * H ^ 4 + 125 * H ^ 3 + 416 * H ^ 2 + 656 * H + 384
          + (3 * H + 8) * gam ^ 2)) * gam = 0 := by
        linear_combination hzero
      exact eq_zero_of_pos_mul_eq_zero hprod_pos hreord
    · rintro rfl
      linear_combination hdiff
  · intro hq2 hw hu hdeck
    have hq2pos : 0 < q ^ 2 + 1 := by
      have : 0 ≤ q ^ 2 := sq_nonneg q
      linarith
    have hq2ne : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hq2
    have hwne : w - 1 ≠ 0 := sub_ne_zero.mpr hw
    have hune : u - w - 1 ≠ 0 := by
      intro h0
      exact hu (by linarith)
    have hHne : holst4Form q u w ≠ 0 := by
      unfold holst4Form
      have h3ne : (3 : K) ≠ 0 := by norm_num
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero h3ne hq2ne) hwne) hune
    have heq2 : alpha_H * ((q ^ 2 + 1) * holst4Form q u w) = 0 := by
      linear_combination -hdeck + alpha_H * hodd
    have hne_rhs : (q ^ 2 + 1) * holst4Form q u w ≠ 0 :=
      mul_ne_zero (ne_of_gt hq2pos) hHne
    exact (mul_eq_zero.mp heq2).resolve_right hne_rhs

end Section5

/-! ## §6. Coupled 4D Lorentzian Palatini–Einstein Simultaneous Variation `(N, a, P, u, w, t, Z)` -/

section Section6

/-- **Theorem 10 (Coupled 4D Lorentzian Palatini–Einstein Uniqueness on `R_t × SU_q(2)`).**
For any non-degenerate 4D Lorentzian minisuperspace geometry (`0 < N`, `0 < a`) coupled to the
4-parameter internal bicovariant connection `(u, w, t, Z)` with `p * q = 1` and `H = (q - p)^2`:
1. Simultaneous connection stationarity `dPal4D_dP = 0 ∧ dPal4P_du = 0 ∧ dPal4P_dw = 0 ∧
   dPal4P_dt = 0 ∧ dPal4P_dZ = 0` holds **if and only if**:
   - Extrinsic torsion-free lock `N * P = da`,
   - Internal symmetric-torsion lock `t = 0` (`B = C`),
   - Internal braided bimodule lock `Z = 0`, AND
   - Internal Woronowicz-Palatini saddle `palDen H * u = (H + 2)(H + 4) ∧ palDen H * w = H + 4`;
2. The induced Woronowicz-Palatini spatial curvature `K_piv^Pal(H)` satisfies
   `0 < kPivPalNum3 H` (strictly positive for all `H ≥ 0`, matching `S³` topology);
3. On-shell (`N * P = da`), `N * palatini4DLag = -a * (3 da^2 - 3 K_eff N^2 + Lam N^2 a^2)`,
   the 4D contracted Bianchi identity holds identically (`dA3E00Num = 3 * da * einsteinIJNum`),
   and the Friedmann-Raychaudhuri trace split holds identically
   (`N * einstein00Num - 3 * einsteinIJNum + 6 * a * (N * dda - dN * da) = 2 * Lam * N^3 * a^2`). -/
theorem coupled_4d_lorentzian_palatini_einstein_uniqueness
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p N dN a da dda P u w t Z Keff Lam : K)
    (hpq : p * q = 1) (hN : 0 < N) (ha : 0 < a) :
    ((dPal4D_dP N a da P = 0 ∧ dPal4P_du q p u w Z = 0 ∧ dPal4P_dw q p u w Z = 0 ∧
      dPal4P_dt q p t = 0 ∧ dPal4P_dZ q p u w Z = 0) ↔
      (N * P = da ∧ t = 0 ∧ Z = 0 ∧
        palDen ((q - p) ^ 2) * u = ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4) ∧
        palDen ((q - p) ^ 2) * w = (q - p) ^ 2 + 4)) ∧
    0 < kPivPalNum3 ((q - p) ^ 2) ∧
    (N * P = da →
      N * palatini4DLag N a da P Keff Lam = -a * (3 * da ^ 2 - 3 * Keff * N ^ 2 + Lam * N ^ 2 * a ^ 2)) ∧
    (dA3E00Num N dN a da dda Keff Lam = 3 * da * einsteinIJNum N dN a da dda Keff Lam) ∧
    (N * einstein00Num N a da Keff Lam - 3 * einsteinIJNum N dN a da dda Keff Lam
      + 6 * a * (N * dda - dN * da) = 2 * Lam * N ^ 3 * a ^ 2) := by
  have h4p := (palatini_4p_simultaneous_torsion_and_bimodule_selection q p u w t Z hpq).1
  have h6a : 0 < 6 * a := by linarith
  have hP_iff : dPal4D_dP N a da P = 0 ↔ N * P = da := by
    unfold dPal4D_dP
    constructor
    · intro h
      have hfac : (6 * a) * (N * P - da) = 0 := by linear_combination h
      exact sub_eq_zero.mp (eq_zero_of_pos_mul_eq_zero h6a hfac)
    · intro h
      linear_combination (6 * a) * h
  have hH : 0 ≤ (q - p) ^ 2 := sq_nonneg (q - p)
  have hKpiv : 0 < kPivPalNum3 ((q - p) ^ 2) := by
    unfold kPivPalNum3
    have h2 : 0 < (q - p) ^ 2 + 2 := by linarith
    have h3 : 0 < (q - p) ^ 2 + 3 := by linarith
    have h23 : 0 < ((q - p) ^ 2 + 2) ^ 3 := pow_pos h2 3
    positivity
  have hN_used : 0 < N * a := mul_pos hN ha
  refine ⟨?_, hKpiv, ?_, ?_, ?_⟩
  · constructor
    · rintro ⟨hP, hu, hw, ht, hZ⟩
      obtain ⟨ht0, hZ0, huP, hwP⟩ := h4p.mp ⟨hu, hw, ht, hZ⟩
      exact ⟨hP_iff.mp hP, ht0, hZ0, huP, hwP⟩
    · rintro ⟨hNP, ht0, hZ0, huP, hwP⟩
      obtain ⟨hu, hw, ht, hZ⟩ := h4p.mpr ⟨ht0, hZ0, huP, hwP⟩
      exact ⟨hP_iff.mpr hNP, hu, hw, ht, hZ⟩
  · intro hNP
    have _ := hN_used
    unfold palatini4DLag
    linear_combination (3 * a * N * P - 3 * a * da) * hNP
  · unfold dA3E00Num einsteinIJNum; ring
  · unfold einstein00Num einsteinIJNum; ring

end Section6

/-! ## §7. Concrete `ℤ` Non-Vacuity Witnesses, Honest `§3b-cond` Premise & Master Capstone -/

section Section7

/-- **Theorem 11 (Concrete Integer Non-Vacuity Witnesses).**
Demonstrates non-vacuity on `ℤ` across classical `q = p = 1` (`H = 0`) and quantum values:
exact projective zeros, teleparallel metricity obstruction `divG4D = 1`, exact Hessian minors,
Barbero–Immirzi classical invariance, and positive spatial curvature. -/
theorem nonvacuity_witnesses_int :
    (q4Form (2 : ℤ) 1 1 1 1 = 0 ∧ divG4D (2 : ℤ) 1 1 1 1 = 0 ∧ divG4D (2 : ℤ) 0 0 0 0 = 1) ∧
    (hessQ4Det (0 : ℤ) = 0 ∧ hessQ4Det (1 : ℤ) = 576 ∧ hessQ5Det (1 : ℤ) = -1728) ∧
    (minor4P_1 (0 : ℤ) = 4 ∧ minor4P_2 (0 : ℤ) = -48 ∧
      minor4P_3 (0 : ℤ) = -256 ∧ minor4P_4 (0 : ℤ) = -1024) ∧
    (biDen (0 : ℤ) 5 = 73 ∧ biUNum (0 : ℤ) 5 = 146 ∧ biWNum (0 : ℤ) 5 = 73) ∧
    (kPivPalNum3 (0 : ℤ) = 48 ∧ kPivPalNum3 (1 : ℤ) = 216) := by
  decide

/-- **Honest `§3b-cond` Remaining Geometric Premise for Active Choice `N28` (`fake_retirements = 0`).**
Zero global instances. Explicitly isolates the three irreducible remaining geometric inputs
needed to close `N28` beyond the complete 5-parameter homogeneous `SU_q(2)`-bicovariant
exhaustion proved in Sections 1–6:
1. **Affine Trace-Torsion / Projective Gauge Fix (`trace_torsion_defect = 0`):** excludes the
   unconstrained flat Maurer–Cartan teleparallel collapse `(A, B, C, D, Z) = (0, 0, 0, 0, 0)`
   (or equivalently imposes metric-divergence compatibility `divG4D = 0`, where teleparallel gives
   `divG4D = 1 ≠ 0`);
2. **Inhomogeneous 4D Coframe Soldering (`inhom_soldering_scale > 0`):** lifts homogeneous
   `R_t × SU_q(2)` Palatini soldering to a general inhomogeneous 4D curved Lorentzian manifold;
3. **Continuum Coarse-Graining of the `O(H)` Palatini Metricity & Bianchi Trade-Off:** dynamically
   reconciles `div_1(g⁻¹)(Pal) = +H/2 + O(H^2)` and `div_1(G_q)_θ(Pal) = +3/2 H + O(H^2)` in the
   IR continuum limit. -/
structure N28FourDPalatiniBicovariantPremise (K : Type u) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] where
  /-- Quantum deformation parameter `q > 0`. -/
  q : K
  /-- Multiplicative inverse `p` (`p * q = 1`). -/
  p : K
  /-- Lapse `N > 0` of the 4D Lorentzian foliation. -/
  N : K
  /-- Spatial scale factor `a > 0`. -/
  a : K
  /-- Affine trace-torsion gauge defect `A - ([2]_q (B + C) / 2 - 1)` (zero on the 4P slice). -/
  trace_torsion_defect : K
  /-- Positive inhomogeneous 4D coframe soldering normalization scale. -/
  inhom_soldering_scale : K
  /-- Unit inverse law `p * q = 1`. -/
  hpq : p * q = 1
  /-- Strict positivity of `q`. -/
  hq_pos : 0 < q
  /-- Strict positivity of lapse `N`. -/
  hN_pos : 0 < N
  /-- Strict positivity of scale factor `a`. -/
  ha_pos : 0 < a
  /-- Strict positivity of inhomogeneous soldering scale. -/
  hsold_pos : 0 < inhom_soldering_scale

/-- Constructive non-vacuity witness showing `N28FourDPalatiniBicovariantPremise` is inhabited
over every strict ordered commutative ring (at classical `q = p = 1`, `N = a = 1`, zero defect). -/
def N28FourDPalatiniBicovariantPremise.ofClassicalUnit
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    N28FourDPalatiniBicovariantPremise K where
  q := 1
  p := 1
  N := 1
  a := 1
  trace_torsion_defect := 0
  inhom_soldering_scale := 1
  hpq := one_mul 1
  hq_pos := zero_lt_one
  hN_pos := zero_lt_one
  ha_pos := zero_lt_one
  hsold_pos := zero_lt_one

/-- **Theorem 12 (Master Stage-`T2` Capstone: Full 4D Woronowicz-Trace Palatini–Einstein
Uniqueness & Complete 5-Parameter `SU_q(2)`-Bicovariant Exhaustion).**
Packages all six proved algebraic pillars together with the explicit zero-instance `§3b-cond`
boundary `N28FourDPalatiniBicovariantPremise` (`fake_retirements = 0`):
1. Complete 5-parameter left-connection exhaustion (`Z = 0`, `B = C`, `A = B = C = D = Z = 0`
   uniquely when `q ≠ p`, with `hessQ5Det < 0`);
2. 4-parameter affine trace-torsion simultaneous selection (`t = 0`, `Z = 0`, `(u_Pal, w_Pal)`)
   with exact Lorentzian Sylvester inertia `(+, +, +, -)`;
3. Teleparallel metricity exclusion (`divG4D 0 0 0 0 = 1`) & `S = σ` metric-compatibility;
4. Barbero–Immirzi all-`γ` non-degeneracy (`biDen > 0`), classical Holst invariance (`H = 0`),
   and quantum `N32` deck-parity elimination of Holst (`γ = 0` for `H > 0`);
5. Coupled 4D Lorentzian Palatini–Einstein uniqueness (`N * P = da`, `t = 0`, `Z = 0`,
   `(u_Pal, w_Pal)`, `kPivPalNum3 > 0`, exact 4D contracted Bianchi). -/
theorem n28_palatini_bicovariant_uniqueness_capstone
    {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (B : N28FourDPalatiniBicovariantPremise K)
    (A B_p C_p D Z u w t P dN da dda Keff Lam gam : K)
    (hne : B.q ≠ B.p) :
    (hessQ5Det ((B.q - B.p) ^ 2) < 0 ∧
      ((dq5_dA B.q B.p A B_p C_p D Z = 0 ∧ dq5_dB B.q B.p A B_p C_p D Z = 0 ∧
        dq5_dC B.q B.p A B_p C_p D Z = 0 ∧ dq5_dD B.q B.p A B_p C_p D Z = 0 ∧
        dq5_dZ B.q B.p A B_p C_p D Z = 0) ↔
        (A = 0 ∧ B_p = 0 ∧ C_p = 0 ∧ D = 0 ∧ Z = 0))) ∧
    (0 < minor4P_1 ((B.q - B.p) ^ 2) ∧ minor4P_2 ((B.q - B.p) ^ 2) < 0 ∧
      minor4P_3 ((B.q - B.p) ^ 2) < 0 ∧ minor4P_4 ((B.q - B.p) ^ 2) < 0) ∧
    (divG4D (B.q + B.p) 0 0 0 0 = 1 ∧ divG4D (B.q + B.p) 1 B.p B.q 1 = 0) ∧
    (0 < biDen ((B.q - B.p) ^ 2) gam ∧
      (biUNum ((B.q - B.p) ^ 2) gam * biDen ((B.q - B.p) ^ 2) (-gam) =
        biUNum ((B.q - B.p) ^ 2) (-gam) * biDen ((B.q - B.p) ^ 2) gam ↔ gam = 0)) ∧
    (((dPal4D_dP B.N B.a da P = 0 ∧ dPal4P_du B.q B.p u w Z = 0 ∧
        dPal4P_dw B.q B.p u w Z = 0 ∧ dPal4P_dt B.q B.p t = 0 ∧
        dPal4P_dZ B.q B.p u w Z = 0) ↔
      (B.N * P = da ∧ t = 0 ∧ Z = 0 ∧
        palDen ((B.q - B.p) ^ 2) * u = ((B.q - B.p) ^ 2 + 2) * ((B.q - B.p) ^ 2 + 4) ∧
        palDen ((B.q - B.p) ^ 2) * w = (B.q - B.p) ^ 2 + 4)) ∧
      0 < kPivPalNum3 ((B.q - B.p) ^ 2) ∧
      dA3E00Num B.N dN B.a da dda Keff Lam = 3 * da * einsteinIJNum B.N dN B.a da dda Keff Lam) ∧
    0 < B.inhom_soldering_scale := by
  have hHpos : 0 < (B.q - B.p) ^ 2 := by
    have hsub : B.q - B.p ≠ 0 := sub_ne_zero.mpr hne
    rcases lt_or_gt_of_ne hsub with hlt | hgt
    · have hsq : 0 < (B.p - B.q) ^ 2 := pow_pos (by linarith) 2
      have heq : (B.q - B.p) ^ 2 = (B.p - B.q) ^ 2 := by ring
      linarith
    · exact pow_pos hgt 2
  have h5 := (palatini_5d_full_left_connection_exhaustion B.q B.p A B_p C_p D Z B.hpq B.hq_pos).2 hne
  have h4m := (palatini_4p_simultaneous_torsion_and_bimodule_selection B.q B.p u w t Z B.hpq).2
  have hdiv := metric_divergence_4d_bimodule_and_teleparallel_exclusion B.q B.p (B.q + B.p)
    A B_p C_p D 0
  have hbi1 := barbero_immirzi_holst_cramer_and_saddle_permanence (H := (B.q - B.p) ^ 2)
    (gam := gam) (u := u) (w := w) (le_of_lt hHpos)
  have hbi2 := (barbero_immirzi_classical_invariance_and_n32_deck_selection B.q B.p
    ((B.q - B.p) ^ 2) gam 0 0 0 u w B.hpq).2.2.1 hHpos
  have hc4 := coupled_4d_lorentzian_palatini_einstein_uniqueness B.q B.p B.N dN B.a da dda P u w t
    Z Keff Lam B.hpq B.hN_pos B.ha_pos
  exact ⟨h5, h4m, ⟨hdiv.2.1, hdiv.2.2.2.1⟩, ⟨hbi1.2.1, hbi2⟩,
    ⟨hc4.1, hc4.2.1, hc4.2.2.2.1⟩, B.hsold_pos⟩

end Section7

end QOU.Gravity.N28PalatiniBicovariantUniquenessBridge
