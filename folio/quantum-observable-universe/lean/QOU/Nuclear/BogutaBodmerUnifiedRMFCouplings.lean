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
# Zero-Fit `N43` Wave-5: Boguta–Bodmer Scalar Self-Coupling & Horowitz–Piekarewicz `ω–ρ` Unified RMF

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom
axioms, `0` empirical literals) of the exact Boguta–Bodmer cubic–quartic scalar potential
`U(σ) = (1/2) A x² + (1/3) B x³ + (1/4) C x⁴` and Horowitz–Piekarewicz `ω–ρ` cross-coupling
`Λ_v` backing `boguta_bodmer_unified_rmf_probe.py`:

1. **§1 — Exact Boguta–Bodmer Scalar Potential Algebra & `K_∞` Decoupling (`[CommRing R]`):**
   - Exact cleared polynomial identity linking scalar curvature `U''(x)` directly to saturation
     potential `U(x)`, field equation `U'(x)`, and quartic self-coupling `C`:
     `2 x² U''(x) = 8 x U'(x) - 12 U(x) + C x⁴`.
   - Exact closed-form algebraic inversion of the quadratic (`A`) and cubic (`B`) scalar
     couplings from saturation `(12 U, U', C)`.
   - Exact linear Walecka QHD-I specialization (`B = C = 0`: `12 U = 6 x U'`, `x U'' = U'`).
   - Exact global vacuum positivity criterion `2 B² ≤ 9 A C → 0 ≤ 12 U(x)` for all `x`.

2. **§2 — Exact Horowitz–Piekarewicz `ω–ρ` Cross-Coupling (`Λ_v`) Algebra & Euler Identity:**
   - Exact Euler thermodynamic identity `2 (ε_vec + P_vec) = 2 ρ_B V + ρ_3 b` for coupled
     `(ω, ρ)` vector fields with quartic cross-term `(1/2) α V² b²`.
   - Exact causality-reinforcing vector margin `ε_vec - P_vec = α V² b² ≥ 0` (unlike linear
     `ω` and `ρ` terms which cancel in `ε - P`, positive `Λ_v` strictly enlarges the causal
     margin `ε - P`!).
   - Exact cleared symmetry-slope identity `D L_ρ = 3 J_ρ (a_ρ - α V_0²)` where
     `D = a_ρ + α V_0²`, yielding exact flat-bond cancellation `L_ρ = 0` at `ξ = 1/2`
     (`α V_0² = a_ρ`) and exact one-third screening `L_ρ = J_ρ` at `ξ = 1/3` (`2 α V_0² = a_ρ`).

3. **§3 — Ordered-Ring Monotonicity: `K_∞` Reduction, `∂L/∂Λ_v < 0`, & Unified Compatibility:**
   - Proves that lowering `U''(x_0)` at fixed saturation `(M*, ρ_0, B_sat)` strictly lowers
     nuclear incompressibility `K_∞` (`bogutaBodmer_lower_curvature_lowers_Kinf`), while
     increasing quartic `C` strictly raises `U''(x_0)`.
   - Proves strictly `∂L/∂Λ_v < 0` at fixed `J_ρ > 0` (`horowitzPiekarewicz_L_rho_strict_antitone_in_alpha`).
   - Proves that `W_SO = 2 M_N - B_sat - M* - E_F*` is identically invariant under `(B, C, Λ_v)`
     at fixed `(M*, ρ_0, B_sat)`, yielding the unified double-reduction theorem: Boguta–Bodmer
     softening + Horowitz–Piekarewicz screening simultaneously reduce both `K_∞` and `L`
     while leaving `(M*, W_SO, J_sym)` intact.

-- Ref: [walecka1974] J. D. Walecka, Ann. Phys. (N.Y.) 83 (1974) 491–529
-- Ref: [boguta-bodmer1977] J. Boguta, A. R. Bodmer, Nucl. Phys. A 292 (1977) 413–428
-- Ref: [serot-walecka1986] B. D. Serot, J. D. Walecka, Adv. Nucl. Phys. 16 (1986) 1–327
-- Ref: [glendenning1997] N. K. Glendenning, Compact Stars (Springer, 1997)
-- Ref: [horowitz-piekarewicz2001] C. J. Horowitz, J. Piekarewicz, Phys. Rev. Lett. 86 (2001) 5647
-- Ref: [todd-rutel-piekarewicz2005] B. G. Todd-Rutel, J. Piekarewicz, Phys. Rev. Lett. 95 (2005) 122501
-- Ref: [fattoyev2018] F. J. Fattoyev, J. Piekarewicz, C. J. Horowitz, Phys. Rev. Lett. 120 (2018) 172702
-- Ref: [abbott2018-gw170817] B. P. Abbott et al., Phys. Rev. Lett. 121 (2018) 161101
-- Ref: [fonseca2021-j0740] E. Fonseca et al., Astrophys. J. Lett. 915 (2021) L12
-/

set_option autoImplicit false

namespace QOU.Nuclear.BogutaBodmerUnifiedRMFCouplings

/-! ## §1. Exact Boguta–Bodmer Scalar Potential Algebra (`[CommRing R]`) -/

section BogutaBodmerAlgebra

variable {R : Type*} [CommRing R]

/-- Cleared Boguta–Bodmer scalar potential `12 U(x) = 6 A x² + 4 B x³ + 3 C x⁴`. -/
def twelveU (A B C x : R) : R :=
  6 * A * x ^ 2 + 4 * B * x ^ 3 + 3 * C * x ^ 4

/-- First derivative `U'(x) = A x + B x² + C x³` (scalar field equation RHS = `M_N ρ_s`). -/
def dU (A B C x : R) : R :=
  A * x + B * x ^ 2 + C * x ^ 3

/-- Second derivative `U''(x) = A + 2 B x + 3 C x²` (scalar stiffness controlling `K_∞`). -/
def d2U (A B C x : R) : R :=
  A + 2 * B * x + 3 * C * x ^ 2

/-- Master Boguta–Bodmer curvature decoupling identity:
`2 x² U''(x) = 8 x U'(x) - 12 U(x) + C x⁴`, expressing `U''(x)` purely in terms of saturation
invariants `(12 U, U')` and the quartic self-coupling `C` (independent of `A` and `B`). -/
theorem bogutaBodmer_curvature_decoupling_identity (A B C x : R) :
    2 * x ^ 2 * d2U A B C x = 8 * x * dU A B C x - twelveU A B C x + C * x ^ 4 := by
  unfold twelveU dU d2U
  ring

/-- Exact closed-form algebraic inversion of quadratic scalar stiffness `A` from `(12 U, U', C)`:
`2 A x² = 12 U(x) - 4 x U'(x) + C x⁴`. -/
theorem bogutaBodmer_inversion_A (A B C x : R) :
    2 * A * x ^ 2 = twelveU A B C x - 4 * x * dU A B C x + C * x ^ 4 := by
  unfold twelveU dU
  ring

/-- Exact closed-form algebraic inversion of cubic self-coupling `B` from `(12 U, U', C)`:
`2 B x³ = 6 x U'(x) - 12 U(x) - 3 C x⁴`. -/
theorem bogutaBodmer_inversion_B (A B C x : R) :
    2 * B * x ^ 3 = 6 * x * dU A B C x - twelveU A B C x - 3 * C * x ^ 4 := by
  unfold twelveU dU
  ring

/-- Exact linear Walecka QHD-I specialization (`B = 0, C = 0`):
`12 U = 6 x U'` and `x U'' = U'`. -/
theorem bogutaBodmer_linear_walecka_limit (A x : R) :
    twelveU A 0 0 x = 6 * x * dU A 0 0 x ∧ x * d2U A 0 0 x = dU A 0 0 x := by
  unfold twelveU dU d2U
  constructor <;> ring

/-- Exact curvature deficit relative to linear Walecka (`x U''_lin = U'`):
`2 x² (U''_lin - U'') = (12 U - 6 x U') - C x⁴`. -/
theorem bogutaBodmer_curvature_deficit_vs_linear (A B C x : R) :
    2 * x * dU A B C x - 2 * x ^ 2 * d2U A B C x =
      (twelveU A B C x - 6 * x * dU A B C x) - C * x ^ 4 := by
  unfold twelveU dU d2U
  ring

/-- Exact cleared sum-of-squares decomposition for global Boguta–Bodmer vacuum stability:
`3 C * (12 U(x)) = x² * ((3 C x + 2 B)² + 2 (9 A C - 2 B²))`. -/
theorem bogutaBodmer_vacuum_stability_sos (A B C x : R) :
    3 * C * twelveU A B C x =
      x ^ 2 * ((3 * C * x + 2 * B) ^ 2 + 2 * (9 * A * C - 2 * B ^ 2)) := by
  unfold twelveU
  ring

/-! ## §2. Exact Horowitz–Piekarewicz `ω–ρ` Cross-Coupling Algebra (`[CommRing R]`) -/

/-- Exact Euler thermodynamic identity for coupled `(ω, ρ)` vector fields with Horowitz–Piekarewicz
quartic cross-coupling `(1/2) α V² b²`:
from `2 ε_vec = a_v V² + a_ρ b² + 3 α V² b²`, `2 P_vec = a_v V² + a_ρ b² + α V² b²`, and field
equations `a_v V + α V b² = ρ_B`, `2 (a_ρ b + α V² b) = ρ_3`, we obtain
`2 (ε_vec + P_vec) = 2 ρ_B V + ρ_3 b`. -/
theorem horowitzPiekarewicz_euler_vector_identity
    {av arho alpha V b rho_B rho_3 : R}
    (hV : av * V + alpha * V * b ^ 2 = rho_B)
    (hb : 2 * (arho * b + alpha * V ^ 2 * b) = rho_3) :
    (av * V ^ 2 + arho * b ^ 2 + 3 * alpha * V ^ 2 * b ^ 2) +
        (av * V ^ 2 + arho * b ^ 2 + alpha * V ^ 2 * b ^ 2) =
      2 * rho_B * V + rho_3 * b := by
  linear_combination 2 * V * hV + b * hb

/-- Exact Horowitz–Piekarewicz vector causality margin:
`(2 ε_vec) - (2 P_vec) = 2 α V² b²`, showing that positive `ω–ρ` cross-coupling adds a strictly
non-negative causal excess to `ε - P` (unlike bare `V²` and `b²` which cancel identically). -/
theorem horowitzPiekarewicz_vector_causality_margin (av arho alpha V b : R) :
    (av * V ^ 2 + arho * b ^ 2 + 3 * alpha * V ^ 2 * b ^ 2) -
        (av * V ^ 2 + arho * b ^ 2 + alpha * V ^ 2 * b ^ 2) =
      2 * alpha * V ^ 2 * b ^ 2 := by
  ring

/-- Exact Horowitz–Piekarewicz slope-reduction algebraic identity:
with `D = a_ρ + α V_0²` and `D L_ρ = 3 J_ρ (a_ρ - α V_0²)`, proves
`D (3 J_ρ - L_ρ) = 6 J_ρ α V_0²`. -/
theorem horowitzPiekarewicz_slope_reduction_identity
    {arho alpha V0 J_rho L_rho : R}
    (hL : (arho + alpha * V0 ^ 2) * L_rho = 3 * J_rho * (arho - alpha * V0 ^ 2)) :
    (arho + alpha * V0 ^ 2) * (3 * J_rho - L_rho) = 6 * J_rho * alpha * V0 ^ 2 := by
  linear_combination -hL

/-- Exact difference of two Horowitz–Piekarewicz slopes at the same fixed `J_ρ` and saturation
propagator `D = a_{ρ,1} + α_1 V_0² = a_{ρ,2} + α_2 V_0²`:
`D (L_{ρ,1} - L_{ρ,2}) = 6 J_ρ (α_2 - α_1) V_0²`. -/
theorem horowitzPiekarewicz_slope_diff_at_fixed_J
    {D arho1 arho2 alpha1 alpha2 V0 J_rho L1 L2 : R}
    (hD1 : arho1 + alpha1 * V0 ^ 2 = D)
    (hD2 : arho2 + alpha2 * V0 ^ 2 = D)
    (hL1 : D * L1 = 3 * J_rho * (arho1 - alpha1 * V0 ^ 2))
    (hL2 : D * L2 = 3 * J_rho * (arho2 - alpha2 * V0 ^ 2)) :
    D * (L1 - L2) = 6 * J_rho * (alpha2 - alpha1) * V0 ^ 2 := by
  have harho : arho1 - arho2 = (alpha2 - alpha1) * V0 ^ 2 := by linear_combination hD1 - hD2
  linear_combination hL1 - hL2 - 3 * J_rho * harho + 6 * J_rho * harho

/-- Exact flat-bond threshold (`ξ = 1/2`, i.e. `α V_0² = a_ρ`): `D * L_ρ = 0`. -/
theorem horowitzPiekarewicz_flat_bond_threshold
    {arho alpha V0 J_rho L_rho : R}
    (hxi : alpha * V0 ^ 2 = arho)
    (hL : (arho + alpha * V0 ^ 2) * L_rho = 3 * J_rho * (arho - alpha * V0 ^ 2)) :
    (arho + alpha * V0 ^ 2) * L_rho = 0 := by
  rw [hL, hxi]
  ring

/-- Exact one-third screening (`ξ = 1/3`, i.e. `2 α V_0² = a_ρ`): `D * L_ρ = D * J_ρ`
(cutting the linear `ρ`-meson slope contribution `3 J_ρ` by a factor of `3`). -/
theorem horowitzPiekarewicz_one_third_screening
    {arho alpha V0 J_rho L_rho : R}
    (hxi : 2 * alpha * V0 ^ 2 = arho)
    (hL : (arho + alpha * V0 ^ 2) * L_rho = 3 * J_rho * (arho - alpha * V0 ^ 2)) :
    (arho + alpha * V0 ^ 2) * L_rho = (arho + alpha * V0 ^ 2) * J_rho := by
  rw [hL, ← hxi]
  ring

/-- Exact quartic vector (`(1/24) ζ V⁴`, `TM1`/`FSUGold`/`IU-FSU`) Euler identity & causality margin:
from cleared `24 ε_v = 12 a_v V² + 3 ζ V⁴`, `24 P_v = 12 a_v V² + ζ V⁴`, and field equation
`6 a_v V + ζ V³ = 6 ρ_B`, proves `24 (ε_v + P_v) = 24 ρ_B V` AND `24 (ε_v - P_v) = 2 ζ V⁴`. -/
theorem quartic_vector_euler_and_causality_margin
    {av zeta V rho_B : R}
    (hV : 6 * av * V + zeta * V ^ 3 = 6 * rho_B) :
    (12 * av * V ^ 2 + 3 * zeta * V ^ 4) + (12 * av * V ^ 2 + zeta * V ^ 4) = 24 * rho_B * V ∧
      (12 * av * V ^ 2 + 3 * zeta * V ^ 4) - (12 * av * V ^ 2 + zeta * V ^ 4) = 2 * zeta * V ^ 4 := by
  constructor
  · linear_combination 4 * V * hV
  · ring

/-- Exact spin–orbit invariance under `(B, C, ζ, Λ_v)` at fixed saturation `(M_N, M*, B_sat, E_F*)`:
the Dirac spin–orbit depth `W_SO = V_0 - S_0` equals `2 M_N - B_sat - M* - E_F*` identically,
independent of cubic/quartic scalar self-couplings, quartic vector `ζ`, and `ω–ρ` coupling `Λ_v`. -/
theorem unified_rmf_spin_orbit_invariance
    {MN Mstar Bsat Efstar V0 S0 : R}
    (hV0 : V0 = (MN - Bsat) - Efstar)
    (hS0 : S0 = Mstar - MN) :
    V0 - S0 = 2 * MN - Bsat - Mstar - Efstar := by
  rw [hV0, hS0]
  ring

end BogutaBodmerAlgebra

/-! ## §3. Ordered-Ring Monotonicity: `K_∞` Softening, `∂L/∂Λ_v < 0`, & Unified Compatibility -/

section OrderedUnifiedLaws

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Global Boguta–Bodmer vacuum positivity: if `0 < C` and `2 B² ≤ 9 A C`, then
`0 ≤ 12 U(x)` for every scalar field amplitude `x : R`. -/
theorem bogutaBodmer_vacuum_nonneg
    {A B C x : R} (hC : 0 < C) (hdisc : 2 * B ^ 2 ≤ 9 * A * C) :
    0 ≤ twelveU A B C x := by
  have hsos := bogutaBodmer_vacuum_stability_sos A B C x
  have hsq1 : 0 ≤ (3 * C * x + 2 * B) ^ 2 := sq_nonneg _
  have hsq2 : 0 ≤ x ^ 2 := sq_nonneg _
  have hrhs : 0 ≤ 3 * C * twelveU A B C x := by
    rw [hsos]
    have hinner : 0 ≤ (3 * C * x + 2 * B) ^ 2 + 2 * (9 * A * C - 2 * B ^ 2) := by linarith
    exact mul_nonneg hsq2 hinner
  by_contra hnot
  have hlt : twelveU A B C x < 0 := not_le.mp hnot
  have hprod : 3 * C * twelveU A B C x < 0 := by nlinarith
  linarith

/-- At fixed saturation `(x > 0, twelveU0, U'0)`, increasing the quartic self-coupling `C_1 < C_2`
strictly raises the scalar curvature `U''_1 < U''_2`. -/
theorem bogutaBodmer_quartic_strictly_raises_curvature
    {x U12 Up C1 C2 U2_1 U2_2 : R}
    (hx : 0 < x) (hC : C1 < C2)
    (h1 : 2 * x ^ 2 * U2_1 = 8 * x * Up - U12 + C1 * x ^ 4)
    (h2 : 2 * x ^ 2 * U2_2 = 8 * x * Up - U12 + C2 * x ^ 4) :
    U2_1 < U2_2 := by
  have hx2 : 0 < 2 * x ^ 2 := by positivity
  have hx4 : 0 < x ^ 4 := by positivity
  have hdiff : 2 * x ^ 2 * (U2_2 - U2_1) = (C2 - C1) * x ^ 4 := by linear_combination h2 - h1
  have hrhs : 0 < (C2 - C1) * x ^ 4 := mul_pos (by linarith) hx4
  by_contra hnot
  have hle : U2_2 - U2_1 ≤ 0 := by linarith [not_lt.mp hnot]
  have hprod : 2 * x ^ 2 * (U2_2 - U2_1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hx2) hle
  linarith

/-- Exact Boguta–Bodmer `K_∞` decoupling theorem at fixed `(M*, ρ_0, B_sat)`:
from cleared incompressibility `K_i * (U''_i + S_m) = K_0 * (U''_i + S_m) - N_s` with
`0 < N_s` (`9 ρ_0 M_N² (M*/E_F*)² > 0`) and `0 < U''_1 + S_m`, strictly lower scalar curvature
`U''_1 < U''_2` strictly reduces nuclear incompressibility `K_1 < K_2`. -/
theorem bogutaBodmer_lower_curvature_lowers_Kinf
    {K0 Ns Sm U2_1 U2_2 K1 K2 : R}
    (hNs : 0 < Ns) (hD1 : 0 < U2_1 + Sm) (hU : U2_1 < U2_2)
    (hK1 : K1 * (U2_1 + Sm) = K0 * (U2_1 + Sm) - Ns)
    (hK2 : K2 * (U2_2 + Sm) = K0 * (U2_2 + Sm) - Ns) :
    K1 < K2 := by
  have hD2 : 0 < U2_2 + Sm := by linarith
  have h1 : (K0 - K1) * (U2_1 + Sm) = Ns := by linear_combination -hK1
  have h2 : (K0 - K2) * (U2_2 + Sm) = Ns := by linear_combination -hK2
  have hpos1 : 0 < K0 - K1 := by
    by_contra hnot
    have hle : K0 - K1 ≤ 0 := not_lt.mp hnot
    have hprod : (K0 - K1) * (U2_1 + Sm) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hD1)
    linarith
  have hpos2 : 0 < K0 - K2 := by
    by_contra hnot
    have hle : K0 - K2 ≤ 0 := not_lt.mp hnot
    have hprod : (K0 - K2) * (U2_2 + Sm) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hD2)
    linarith
  by_contra hnot
  have hle : K2 ≤ K1 := not_lt.mp hnot
  have hge : K0 - K1 ≤ K0 - K2 := by linarith
  have hlt : (K0 - K1) * (U2_1 + Sm) < (K0 - K2) * (U2_2 + Sm) := by nlinarith
  linarith

/-- Positive Horowitz–Piekarewicz `ω–ρ` cross-coupling (`0 ≤ α`) strictly reinforces causality
in dense neutron-star matter (`P_vec ≤ ε_vec`, strict when `0 < α, V ≠ 0, b ≠ 0`). -/
theorem horowitzPiekarewicz_causality_reinforcement
    {av arho alpha V b : R} (halpha : 0 ≤ alpha) :
    av * V ^ 2 + arho * b ^ 2 + alpha * V ^ 2 * b ^ 2 ≤
      av * V ^ 2 + arho * b ^ 2 + 3 * alpha * V ^ 2 * b ^ 2 := by
  have hsq : 0 ≤ V ^ 2 * b ^ 2 := mul_nonneg (sq_nonneg V) (sq_nonneg b)
  have hpos : 0 ≤ 2 * alpha * V ^ 2 * b ^ 2 := by nlinarith
  linarith

/-- Exact cleared proof of `∂L / ∂Λ_v < 0` at fixed saturation symmetry energy `J_ρ > 0`:
for two `ω–ρ` cross-couplings `α_1 < α_2` sharing the same effective propagator
`D = a_{ρ,1} + α_1 V_0² = a_{ρ,2} + α_2 V_0² > 0` (`0 < V_0`), the larger `Λ_v` strictly
reduces the symmetry-energy slope `L_{ρ,2} < L_{ρ,1}`. -/
theorem horowitzPiekarewicz_L_rho_strict_antitone_in_alpha
    {D arho1 arho2 alpha1 alpha2 V0 J_rho L1 L2 : R}
    (hD : 0 < D) (hV0 : 0 < V0) (hJ : 0 < J_rho) (ha : alpha1 < alpha2)
    (hD1 : arho1 + alpha1 * V0 ^ 2 = D)
    (hD2 : arho2 + alpha2 * V0 ^ 2 = D)
    (hL1 : D * L1 = 3 * J_rho * (arho1 - alpha1 * V0 ^ 2))
    (hL2 : D * L2 = 3 * J_rho * (arho2 - alpha2 * V0 ^ 2)) :
    L2 < L1 := by
  have hdiff := horowitzPiekarewicz_slope_diff_at_fixed_J hD1 hD2 hL1 hL2
  have hVsq : 0 < V0 ^ 2 := by positivity
  have hrhs : 0 < 6 * J_rho * (alpha2 - alpha1) * V0 ^ 2 := by
    have h1 : 0 < 6 * J_rho := by linarith
    have h2 : 0 < alpha2 - alpha1 := by linarith
    have h3 : 0 < 6 * J_rho * (alpha2 - alpha1) := mul_pos h1 h2
    exact mul_pos h3 hVsq
  by_contra hnot
  have hle : L1 - L2 ≤ 0 := by linarith [not_lt.mp hnot]
  have hprod : D * (L1 - L2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) hle
  linarith

/-- At fixed `J_ρ` and `V_0 > 0`, increasing `ω–ρ` screening `α_1 < α_2` strictly reduces the
bare inverse `ρ`-coupling `a_{ρ,2} < a_{ρ,1}` (i.e., requires a larger bare `g_ρ²`). -/
theorem horowitzPiekarewicz_bare_arho_strict_antitone
    {D arho1 arho2 alpha1 alpha2 V0 : R}
    (hV0 : 0 < V0) (ha : alpha1 < alpha2)
    (hD1 : arho1 + alpha1 * V0 ^ 2 = D)
    (hD2 : arho2 + alpha2 * V0 ^ 2 = D) :
    arho2 < arho1 := by
  have hVsq : 0 < V0 ^ 2 := by positivity
  have hlt : alpha1 * V0 ^ 2 < alpha2 * V0 ^ 2 := mul_lt_mul_of_pos_right ha hVsq
  linarith

/-- Exact flat-bond zero-slope theorem over any strict ordered ring (`0 < D`):
at `ξ = 1/2` (`α V_0² = a_ρ`), `L_ρ = 0` identically. -/
theorem horowitzPiekarewicz_flat_bond_L_rho_eq_zero
    {arho alpha V0 J_rho L_rho : R}
    (hD : 0 < arho + alpha * V0 ^ 2)
    (hxi : alpha * V0 ^ 2 = arho)
    (hL : (arho + alpha * V0 ^ 2) * L_rho = 3 * J_rho * (arho - alpha * V0 ^ 2)) :
    L_rho = 0 := by
  have hz := horowitzPiekarewicz_flat_bond_threshold hxi hL
  rcases mul_eq_zero.mp hz with h0 | hres
  · exfalso; linarith
  · exact hres

/-- Unified Double-Reduction Theorem:
turning on Boguta–Bodmer scalar softening (`U''_BB < U''_lin`) AND Horowitz–Piekarewicz `ω–ρ`
screening (`0 < α`) at fixed saturation `(M*, ρ_0, B_sat, J_sym)` simultaneously yields
`K_BB < K_lin` AND `L_HP < L_lin` while keeping `W_SO` identically invariant. -/
theorem unified_rmf_simultaneous_K_and_L_reduction
    {K0 Ns Sm U2_bb U2_lin K_bb K_lin D arho_bb arho_lin alpha V0 J_rho L_kin L_hp L_lin
      MN Mstar Bsat Efstar V_sat S_sat : R}
    (hNs : 0 < Ns) (hDbb : 0 < U2_bb + Sm) (hU : U2_bb < U2_lin)
    (hKbb : K_bb * (U2_bb + Sm) = K0 * (U2_bb + Sm) - Ns)
    (hKlin : K_lin * (U2_lin + Sm) = K0 * (U2_lin + Sm) - Ns)
    (hD : 0 < D) (hV0 : 0 < V0) (hJ : 0 < J_rho) (ha : 0 < alpha)
    (hDlin : arho_lin + 0 * V0 ^ 2 = D)
    (hDhp : arho_bb + alpha * V0 ^ 2 = D)
    (hLlin : D * L_lin = 3 * J_rho * (arho_lin - 0 * V0 ^ 2))
    (hLhp : D * L_hp = 3 * J_rho * (arho_bb - alpha * V0 ^ 2))
    (hVsat : V_sat = (MN - Bsat) - Efstar)
    (hSsat : S_sat = Mstar - MN) :
    K_bb < K_lin ∧ L_kin + L_hp < L_kin + L_lin ∧
      V_sat - S_sat = 2 * MN - Bsat - Mstar - Efstar := by
  refine ⟨bogutaBodmer_lower_curvature_lowers_Kinf hNs hDbb hU hKbb hKlin, ?_,
    unified_rmf_spin_orbit_invariance hVsat hSsat⟩
  have hLlt := horowitzPiekarewicz_L_rho_strict_antitone_in_alpha hD hV0 hJ ha hDlin hDhp hLlin hLhp
  linarith

/-- Positive quartic vector self-coupling (`0 < ζ_f`, where `(1 - ζ_f) ρ_0 + ζ_f ρ_0 = ρ_0` at
fixed saturation `V_0, ρ_0`) strictly softens the vector stiffness `dV/dρ_B` by the exact factor
`1 / (1 + 2 ζ_f) < 1`: from `(1 + 2 ζ_f) * (ρ_0 * dV_ζ) = V_0` and `ρ_0 * dV_0 = V_0`, proves
`dV_ζ < dV_0` (softening `K_∞`, `M_max`, `R_{1.4}`, and `Λ_{1.4}` while preserving `M*` and `W_SO`). -/
theorem quartic_vector_softens_dVdrho_at_fixed_V0
    {rho0 V0 zf dVz dV0 : R}
    (hrho : 0 < rho0) (hV0 : 0 < V0) (hzf : 0 < zf)
    (hz : (1 + 2 * zf) * (rho0 * dVz) = V0)
    (h0 : rho0 * dV0 = V0) :
    dVz < dV0 := by
  have hfac : 1 < 1 + 2 * zf := by linarith
  have hpos_dVz : 0 < rho0 * dVz := by
    by_contra hnot
    have hle : rho0 * dVz ≤ 0 := not_lt.mp hnot
    have hprod : (1 + 2 * zf) * (rho0 * dVz) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hlt : rho0 * dVz < rho0 * dV0 := by nlinarith
  by_contra hnot
  have hle : dV0 ≤ dVz := not_lt.mp hnot
  have hge : rho0 * dV0 ≤ rho0 * dVz := mul_le_mul_of_nonneg_left hle (le_of_lt hrho)
  linarith

end OrderedUnifiedLaws

end QOU.Nuclear.BogutaBodmerUnifiedRMFCouplings
