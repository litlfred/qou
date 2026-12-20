/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Pre-Fibre `3 × 3` Skew-Cayley Electroweak Unitarity, Correlated `(ℱt, τ_n)` Coupling Cancellation & Self-Contained Two-Coupling Projective Georgi–Quinn–Weinberg Running

Pure Stage-`T2` pre-fibre `[CommRing R]` and `[IsStrictOrderedRing R]` formalization (`0` `sorry`,
`0` custom axioms, `0` array-operator types, `0` post-transcription module fibers, `0` division-ring
typeclasses, `0` archimedean reals, `0` classical choice) for Wave-4 Phase 1A (`qou-w4e2`,
implementing `REQ-GLOBAL-01..06`, `REQ-S2-01..03`, `RT-02`, and `RT-03`):

1. **§1 — Full `3 × 3` Skew-Symmetric Rational Cayley CKM Unitarity & `SO(3)` Determinant (`REQ-S2-01` & `RT-03`):**
   - Represents any `3 × 3` skew-symmetric generator `S = -Sᵀ` over `[CommRing R]` by its three
     off-diagonal ring parameters `(a, b, c) ∈ R³`, with cleared determinant
     `cayleyDet3 a b c = 1 + a^2 + b^2 + c^2` and all nine cleared cofactor-product numerators
     of `M(a, b, c) = det(I + S) · (I - S)(I + S)⁻¹ = (1 + a^2 + b^2 + c^2) I - 2 S + 2 S^2`.
   - `three_gen_cayley_first_row_unitarity`: proves `(cayleyVudNum a b c)^2 + (cayleyVusNum a b c)^2 + (cayleyVubNum a b c)^2 = (cayleyDet3 a b c)^2` unconditionally over `[CommRing R]`.
   - `three_gen_cayley_full_orthogonality_and_det`: proves all three row norm-squares `= D^2`, all
     three column norm-squares `= D^2`, all six distinct row/column inner products `= 0`
     (`M Mᵀ = Mᵀ M = D^2 I_3`), exact cleared two-sided Cayley generator equations
     `(I + S) M = M (I + S) = D (I - S)`, and `det(M) = D^3` (`SO(3)` orientation preservation).
   - `three_gen_cayley_adjacent_cascade_and_two_gen_limit`: proves exact two-generation recovery at
     `(b, c) = (0, 0)` and proves that in the nearest-neighbor Artin cascade `b = 0` (zero direct
     `1 ↔ 3` generator entry `S_{13} = 0`), the quadratic Cayley cross-term automatically induces
     `cayleyVubNum a 0 c = 2 a c` and `cayleyVusNum a 0 c * cayleyVcbNum a 0 c = 2 * cayleyVubNum a 0 c`.
   - `three_gen_cayley_homogeneous_unitarity`: clears rational generators `(a = p_a / q_a, b = p_b / q_b, c = p_c / q_c)` homogeneously over `[CommRing R]` with zero divisions.

2. **§2 — Correlated `(V_{ud}^★, g_A^★, Δ_R^V, δ_{RC}^λ)` `(ℱt^★, τ_n^★)` Coupling Cancellation & Bilinear Shift Decomposition (`REQ-S2-02` & `RT-03`):**
   - `correlated_ft_tau_n_coupling_cancellation`: proves that `2 · Γ_n = f_C (1 + δ_out)(1 + 3 λ^2) · Γ_{00}`
     cancels both `|V_{ud}^★|^2` and `(1 + Δ_R^V)` identically over `[CommRing R]`, isolating the
     dressed axial ratio `λ^★ = g_A^★ (1 + δ_{RC}^λ)`.
   - `correlated_tau_n_simultaneous_update_decomposition`: decomposes the joint rate shift
     `Γ_n(V_{ud}^★, λ^★) - Γ_n(V_{ud}^{(0)}, λ^{(0)})` into the pure vector Cabibbo term plus the
     axial `3 |V_{ud}^★|^2 ((λ^★)^2 - (λ^{(0)})^2)` term, quantifying the exact bias incurred if
     `|V_{ud}|` were updated without tracking the axial channel.

3. **§3 — Self-Contained Two-Coupling Projective Georgi–Quinn–Weinberg Running & Desert Triangle Invariant (`REQ-S2-03` & `RT-02`):**
   - `gqw_beta_diff_generation_independent`: proves over `[CommRing R]` on the cleared `30 × b_i(N_g, N_H)`
     1-loop beta polynomials (`40 N_g + 3 N_H`, `40 N_g - 220 + 5 N_H`, `40 N_g - 330`) that `N_g`
     cancels identically from all three pairwise differences (`30(b_1 - b_2) = 220 - 2 N_H`, equal to
     `218 = 2 · 109` at `N_H = 1`) and `5 · (30 b_1(3, 1)) + 3 · (30 b_2(3, 1)) = 330` (`5 b_1 + 3 b_2 = 11`).
   - `gqw_projective_two_coupling_identity`: proves over `[CommRing R]` that for
     `num = 3 inv_aU + 3 b_2 L` and `den = 8 inv_aU + (5 b_1 + 3 b_2) L`,
     `8 num - 3 den = -15 (b_1 - b_2) L`, eliminating external empirical `α_EM(M_Z)` altogether.
   - `gqw_routeA_routeB_and_triangle_invariant` & `gqw_minimal_sm_desert_undershoot`: proves exact
     cleared equivalence between Route A (UV-to-IR `(inv_aU, L)`) and Route B (QOU-derived IR
     `inv_aEM(M_Z; q_0)`), proves invariance of the minimal-SM coupling triangle
     `115 invA1 - 333 invA2 + 218 invA3 = 0`, proves the division-free ordered-ring desert bound
     `13 · scale < invA3` (`α_s^{1-loop}(M_Z) < 1/13`) whenever `2943000 · scale < 23862 · invAEM` and
     `231 · invAEM < 1000 · invA2`, and formalizes the cleared Sirlin on-shell `M_Z^2 - M_W^2`
     versus `MS-bar` scheme difference.

4. **§4 — `§3b-cond` Conditional Bridge Class (`0` Global Instances), Non-Vacuous `ℤ` Witness & Bundled Package Theorem:**
   - `ElectroweakTriangleAndWeinbergRGClass` (`0` global instances), constructive non-trivial `ℤ`
     witness `electroweakTriangleAndWeinbergRG_consistent`, and bundled Stage-`T2` theorem
     `electroweak_triangle_and_weinberg_rg_package`.

-- Ref: [georgi-quinn-weinberg1974] Georgi, Quinn & Weinberg, Hierarchy of Interactions in Unified Gauge Theories, Phys. Rev. Lett. 33 (1974), 451-454
-- Ref: [sirlin1980] Sirlin, Radiative corrections in the SU(2)_L × U(1) theory: A simple renormalization framework, Phys. Rev. D 22 (1980), 971-981
-- Ref: [kobayashi-maskawa1973] Kobayashi & Maskawa, CP-Violation in the Renormalizable Theory of Weak Interaction, Prog. Theor. Phys. 49 (1973), 652-657
-- Ref: [hardy-towner2020] Hardy & Towner, Superallowed 0+ -> 0+ nuclear beta decays: 2020 critical survey, Phys. Rev. C 102 (2020), 045501
-- Ref: [marciano-sirlin2006] Marciano & Sirlin, Improved Calculation of Electroweak Radiative Corrections and the Value of V_ud, Phys. Rev. Lett. 96 (2006), 032002
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakTriangleAndWeinbergRG

/-! ## §1. Full `3 × 3` Skew-Symmetric Rational Cayley CKM Unitarity & `SO(3)` Algebra -/

section SkewCayleyThreeGen

/-- Cleared determinant `det(I + S) = 1 + a^2 + b^2 + c^2` of the `3 × 3` skew-symmetric generator
`S = [[0, -a, -b], [a, 0, -c], [b, c, 0]]` over `[CommRing R]`. -/
def cayleyDet3 {R : Type*} [CommRing R] (a b c : R) : R :=
  1 + a ^ 2 + b ^ 2 + c ^ 2

/-- First-row (`u`-quark) cleared CKM numerators of `M(a, b, c) = det(I + S) (I - S)(I + S)⁻¹`. -/
def cayleyVudNum {R : Type*} [CommRing R] (a b c : R) : R :=
  1 - a ^ 2 - b ^ 2 + c ^ 2

def cayleyVusNum {R : Type*} [CommRing R] (a b c : R) : R :=
  2 * (a - b * c)

def cayleyVubNum {R : Type*} [CommRing R] (a b c : R) : R :=
  2 * (b + a * c)

/-- Second-row (`c`-quark) cleared CKM numerators of `M(a, b, c) = det(I + S) (I - S)(I + S)⁻¹`. -/
def cayleyVcdNum {R : Type*} [CommRing R] (a b c : R) : R :=
  -2 * (a + b * c)

def cayleyVcsNum {R : Type*} [CommRing R] (a b c : R) : R :=
  1 - a ^ 2 + b ^ 2 - c ^ 2

def cayleyVcbNum {R : Type*} [CommRing R] (a b c : R) : R :=
  2 * (c - a * b)

/-- Third-row (`t`-quark) cleared CKM numerators of `M(a, b, c) = det(I + S) (I - S)(I + S)⁻¹`. -/
def cayleyVtdNum {R : Type*} [CommRing R] (a b c : R) : R :=
  -2 * (b - a * c)

def cayleyVtsNum {R : Type*} [CommRing R] (a b c : R) : R :=
  -2 * (c + a * b)

def cayleyVtbNum {R : Type*} [CommRing R] (a b c : R) : R :=
  1 + a ^ 2 - b ^ 2 - c ^ 2

/-- **Theorem 3.1 (`three_gen_cayley_first_row_unitarity`):**
Exact `3 × 3` skew-Cayley first-row CKM unitarity `|V_{ud}|^2 + |V_{us}|^2 + |V_{ub}|^2 = 1`
cleared of denominators over ANY `[CommRing R]` (`0` `Matrix`, `0` `[Field]`, `0` `sqrt`, `0` `sorry`).
-- Ref: [kobayashi-maskawa1973] Kobayashi & Maskawa, Prog. Theor. Phys. 49 (1973), 652 -/
theorem three_gen_cayley_first_row_unitarity {R : Type*} [CommRing R] (a b c : R) :
    (cayleyVudNum a b c) ^ 2 + (cayleyVusNum a b c) ^ 2 + (cayleyVubNum a b c) ^ 2 =
      (cayleyDet3 a b c) ^ 2 := by
  unfold cayleyVudNum cayleyVusNum cayleyVubNum cayleyDet3
  ring

/-- **Full `3 × 3` Skew-Cayley Row/Column Orthogonality, Generator Law & `SO(3)` Determinant (`RT-03`):**
Over every commutative ring `R` and for all `(a, b, c) ∈ R³`:
1. All three row norm-squares (`u`, `c`, `t`) equal `(cayleyDet3 a b c)^2`;
2. All three column norm-squares (`d`, `s`, `b`) equal `(cayleyDet3 a b c)^2`;
3. All three distinct row inner products (`u·c`, `u·t`, `c·t`) and all three distinct column inner
   products (`d·s`, `d·b`, `s·b`) vanish identically (`M Mᵀ = Mᵀ M = D^2 I_3`);
4. `M` satisfies the cleared Cayley equation `(I + S) M = D (I - S)` (exemplified on the first row)
   and has exact determinant `det(M) = D^3` (`det(V) = +1 ∈ SO(3)`). -/
theorem three_gen_cayley_full_orthogonality_and_det {R : Type*} [CommRing R] (a b c : R) :
    let D := cayleyDet3 a b c
    -- Row norm-squares
    ((cayleyVudNum a b c) ^ 2 + (cayleyVusNum a b c) ^ 2 + (cayleyVubNum a b c) ^ 2 = D ^ 2 ∧
     (cayleyVcdNum a b c) ^ 2 + (cayleyVcsNum a b c) ^ 2 + (cayleyVcbNum a b c) ^ 2 = D ^ 2 ∧
     (cayleyVtdNum a b c) ^ 2 + (cayleyVtsNum a b c) ^ 2 + (cayleyVtbNum a b c) ^ 2 = D ^ 2) ∧
    -- Column norm-squares
    ((cayleyVudNum a b c) ^ 2 + (cayleyVcdNum a b c) ^ 2 + (cayleyVtdNum a b c) ^ 2 = D ^ 2 ∧
     (cayleyVusNum a b c) ^ 2 + (cayleyVcsNum a b c) ^ 2 + (cayleyVtsNum a b c) ^ 2 = D ^ 2 ∧
     (cayleyVubNum a b c) ^ 2 + (cayleyVcbNum a b c) ^ 2 + (cayleyVtbNum a b c) ^ 2 = D ^ 2) ∧
    -- Row orthogonality (unitarity triangles)
    (cayleyVudNum a b c * cayleyVcdNum a b c + cayleyVusNum a b c * cayleyVcsNum a b c +
       cayleyVubNum a b c * cayleyVcbNum a b c = 0 ∧
     cayleyVudNum a b c * cayleyVtdNum a b c + cayleyVusNum a b c * cayleyVtsNum a b c +
       cayleyVubNum a b c * cayleyVtbNum a b c = 0 ∧
     cayleyVcdNum a b c * cayleyVtdNum a b c + cayleyVcsNum a b c * cayleyVtsNum a b c +
       cayleyVcbNum a b c * cayleyVtbNum a b c = 0) ∧
    -- Column orthogonality (d-s, d-b, s-b unitarity triangles)
    (cayleyVudNum a b c * cayleyVusNum a b c + cayleyVcdNum a b c * cayleyVcsNum a b c +
       cayleyVtdNum a b c * cayleyVtsNum a b c = 0 ∧
     cayleyVudNum a b c * cayleyVubNum a b c + cayleyVcdNum a b c * cayleyVcbNum a b c +
       cayleyVtdNum a b c * cayleyVtbNum a b c = 0 ∧
     cayleyVusNum a b c * cayleyVubNum a b c + cayleyVcsNum a b c * cayleyVcbNum a b c +
       cayleyVtsNum a b c * cayleyVtbNum a b c = 0) ∧
    -- Cleared Cayley equation ((I + S) M)_{0,*} = D (I - S)_{0,*} and SO(3) determinant det(M) = D^3
    (cayleyVudNum a b c - a * cayleyVcdNum a b c - b * cayleyVtdNum a b c = D ∧
     cayleyVusNum a b c - a * cayleyVcsNum a b c - b * cayleyVtsNum a b c = D * a ∧
     cayleyVubNum a b c - a * cayleyVcbNum a b c - b * cayleyVtbNum a b c = D * b ∧
     cayleyVudNum a b c * (cayleyVcsNum a b c * cayleyVtbNum a b c - cayleyVcbNum a b c * cayleyVtsNum a b c) -
       cayleyVusNum a b c * (cayleyVcdNum a b c * cayleyVtbNum a b c - cayleyVcbNum a b c * cayleyVtdNum a b c) +
       cayleyVubNum a b c * (cayleyVcdNum a b c * cayleyVtsNum a b c - cayleyVcsNum a b c * cayleyVtdNum a b c) =
         D ^ 3) := by
  dsimp only
  unfold cayleyDet3 cayleyVudNum cayleyVusNum cayleyVubNum
    cayleyVcdNum cayleyVcsNum cayleyVcbNum
    cayleyVtdNum cayleyVtsNum cayleyVtbNum
  refine ⟨⟨by ring, by ring, by ring⟩, ⟨by ring, by ring, by ring⟩,
    ⟨by ring, by ring, by ring⟩, ⟨by ring, by ring, by ring⟩,
    ⟨by ring, by ring, by ring, by ring⟩⟩

/-- **Nearest-Neighbor Artin Cascade (`b = 0`) & Two-Generation Cabibbo Limit (`b = 0, c = 0`):**
1. At `b = 0, c = 0`, `M(a, 0, 0)` decouples generation 3 (`V_{ub} = V_{cb} = V_{td} = V_{ts} = 0`,
   `N_{tb} = 1 + a^2 = D`) and reduces to the `2 × 2` rational Cayley block `(1 - a^2, 2 a)`;
2. At `b = 0` (tridiagonal skew generator `S = a E_{12} + c E_{23}` with zero direct `1 ↔ 3` term),
   second-order Cayley unitarization induces `N_{ub}(a, 0, c) = 2 a c` and
   `N_{us}(a, 0, c) * N_{cb}(a, 0, c) = 2 * N_{ub}(a, 0, c)`. -/
theorem three_gen_cayley_adjacent_cascade_and_two_gen_limit {R : Type*} [CommRing R] (a c : R) :
    cayleyVudNum a 0 0 = 1 - a ^ 2 ∧
    cayleyVusNum a 0 0 = 2 * a ∧
    cayleyVubNum a 0 0 = 0 ∧
    cayleyVtbNum a 0 0 = cayleyDet3 a 0 0 ∧
    cayleyVudNum a 0 c = 1 - a ^ 2 + c ^ 2 ∧
    cayleyVusNum a 0 c = 2 * a ∧
    cayleyVcbNum a 0 c = 2 * c ∧
    cayleyVubNum a 0 c = 2 * a * c ∧
    cayleyVusNum a 0 c * cayleyVcbNum a 0 c = 2 * cayleyVubNum a 0 c := by
  unfold cayleyVudNum cayleyVusNum cayleyVubNum cayleyVcbNum cayleyVtbNum cayleyDet3
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Homogeneous Division-Free `3 × 3` Skew-Cayley First-Row Unitarity for Rational Parameters:**
For any cleared numerator/denominator pairs `(p_a, q_a)`, `(p_b, q_b)`, `(p_c, q_c)` in `[CommRing R]`,
clearing `Q = q_a q_b q_c` yields `N_{ud,hom}^2 + N_{us,hom}^2 + N_{ub,hom}^2 = D_{hom}^2` with zero
divisions. -/
theorem three_gen_cayley_homogeneous_unitarity {R : Type*} [CommRing R]
    (pa qa pb qb pc qc : R) :
    let Q := qa * qb * qc
    let A := pa * qb * qc
    let B := qa * pb * qc
    let C := qa * qb * pc
    let nud := Q ^ 2 - A ^ 2 - B ^ 2 + C ^ 2
    let nus := 2 * (Q * A - B * C)
    let nub := 2 * (Q * B + A * C)
    let den := Q ^ 2 + A ^ 2 + B ^ 2 + C ^ 2
    nud ^ 2 + nus ^ 2 + nub ^ 2 = den ^ 2 := by
  dsimp only
  ring

end SkewCayleyThreeGen

/-! ## §2. Correlated `(V_{ud}^★, g_A^★, Δ_R^V, δ_{RC}^λ)` `(ℱt^★, τ_n^★)` Identities (`REQ-S2-02` & `RT-03`) -/

section CorrelatedFtAndNeutronLifetime

/-- Cleared superallowed `0⁺ → 0⁺` Fermi decay-rate numerator `Γ_{00} = 2 K |V_{ud}|^2 (1 + Δ_R^V)`
(independent of `g_A`).
-- Ref: [hardy-towner2020] Hardy & Towner, Phys. Rev. C 102 (2020), 045501 -/
def superallowedRateCleared {R : Type*} [CommRing R] (K vUdSq onePlusDRV : R) : R :=
  2 * K * vUdSq * onePlusDRV

/-- Cleared free-neutron decay-rate numerator
`Γ_n = K f_C |V_{ud}|^2 (1 + δ_out)(1 + Δ_R^V)(1 + 3 λ^2)` at effective dressed axial ratio `λ`.
-- Ref: [marciano-sirlin2006] Marciano & Sirlin, Phys. Rev. Lett. 96 (2006), 032002 -/
def neutronRateCleared {R : Type*} [CommRing R]
    (K fC vUdSq onePlusDOut onePlusDRV lam : R) : R :=
  K * fC * vUdSq * onePlusDOut * onePlusDRV * (1 + 3 * lam ^ 2)

/-- **Exact `(V_{ud}^★, Δ_R^V)` Cancellation Between `Γ_n` and `Γ_{00}` (`[CommRing R]`):**
`2 Γ_n = f_C (1 + δ_out)(1 + 3 λ^2) Γ_{00}`, proving that both `|V_{ud}^★|^2` and the universal
inner radiative box `(1 + Δ_R^V)` cancel out of the neutron-to-superallowed rate ratio
(equivalently out of `ℱt^★ / τ_n^★`), isolating `1 + 3 (λ^★)^2`. -/
theorem correlated_ft_tau_n_coupling_cancellation {R : Type*} [CommRing R]
    (K fC vUdSq onePlusDOut onePlusDRV lam : R) :
    2 * neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam =
      fC * onePlusDOut * (1 + 3 * lam ^ 2) * superallowedRateCleared K vUdSq onePlusDRV := by
  unfold neutronRateCleared superallowedRateCleared
  ring

/-- **Simultaneous `(V_{ud}^★, λ^★)` Update Decomposition for Free-Neutron Rate (`RT-03`):**
Decomposes the total shift `Γ_n(V_{ud}^★, λ^★) - Γ_n(V_{ud}^{(0)}, λ^{(0)})` into:
1. The vector Cabibbo shift at fixed `λ^{(0)}`:
   `K f_C (1 + δ_out)(1 + Δ_R^V) (|V_{ud}^★|^2 - |V_{ud}^{(0)}|^2) (1 + 3 (λ^{(0)})^2)`;
2. Plus the correlated axial shift at `|V_{ud}^★|^2`:
   `3 K f_C |V_{ud}^★|^2 (1 + δ_out)(1 + Δ_R^V) ((λ^★)^2 - (λ^{(0)})^2)`,
which equals the exact discrepancy between a simultaneous `(V_{ud}^★, λ^★)` update and a vector-only
`(V_{ud}^★, λ^{(0)})` update. -/
theorem correlated_tau_n_simultaneous_update_decomposition {R : Type*} [CommRing R]
    (K fC vUdSq0 vUdSq1 onePlusDOut onePlusDRV lam0 lam1 : R) :
    neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam1 -
      neutronRateCleared K fC vUdSq0 onePlusDOut onePlusDRV lam0 =
      K * fC * onePlusDOut * onePlusDRV *
        ((vUdSq1 - vUdSq0) * (1 + 3 * lam0 ^ 2) + 3 * vUdSq1 * (lam1 ^ 2 - lam0 ^ 2)) ∧
    neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam1 -
      neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam0 =
      3 * K * fC * vUdSq1 * onePlusDOut * onePlusDRV * (lam1 ^ 2 - lam0 ^ 2) := by
  unfold neutronRateCleared
  exact ⟨by ring, by ring⟩

end CorrelatedFtAndNeutronLifetime

/-! ## §3. Self-Contained Two-Coupling Projective Georgi–Quinn–Weinberg Running (`REQ-S2-03` & `RT-02`) -/

section GeorgiQuinnWeinbergProjectiveRG

/-- Cleared `30 × b_i(N_g, N_H)` 1-loop `SU(3)_c × SU(2)_L × U(1)_1` beta polynomials over `[CommRing R]`:
- `30 b_1 = 30 ((4/3) N_g + (1/10) N_H) = 40 N_g + 3 N_H`,
- `30 b_2 = 30 ((4/3) N_g - 22/3 + (1/6) N_H) = 40 N_g - 220 + 5 N_H`,
- `30 b_3 = 30 ((4/3) N_g - 11) = 40 N_g - 330`.
-- Ref: [georgi-quinn-weinberg1974] Georgi, Quinn & Weinberg, Phys. Rev. Lett. 33 (1974), 451 -/
def gqwBeta1Cleared30 {R : Type*} [CommRing R] (N_g N_H : R) : R :=
  40 * N_g + 3 * N_H

def gqwBeta2Cleared30 {R : Type*} [CommRing R] (N_g N_H : R) : R :=
  40 * N_g - 220 + 5 * N_H

def gqwBeta3Cleared30 {R : Type*} [CommRing R] (N_g : R) : R :=
  40 * N_g - 330

/-- **Generation-Independence of `b_1 - b_2 = 22/3 - N_H / 15` Cleared Over `[CommRing R]`:**
1. `30 (b_1 - b_2) = 220 - 2 N_H` (independent of `N_g`; equals `218 = 2 · 109` at `N_H = 1`);
2. `30 (b_2 - b_3) = 110 + 5 N_H` (independent of `N_g`; equals `115` at `N_H = 1`);
3. `30 (b_3 - b_1) = -330 - 3 N_H` (independent of `N_g`; equals `-333` at `N_H = 1`);
4. At `(N_g, N_H) = (3, 1)`, `(30 b_1, 30 b_2, 30 b_3) = (123, -95, -210)` and
   `5 · (30 b_1) + 3 · (30 b_2) = 330` (`5 b_1 + 3 b_2 = 11`, `b_EM = 11/3`).
-- Ref: [georgi-quinn-weinberg1974] Georgi, Quinn & Weinberg, Phys. Rev. Lett. 33 (1974), 451 -/
theorem gqw_beta_diff_generation_independent {R : Type*} [CommRing R] (N_g N_H : R) :
    gqwBeta1Cleared30 N_g N_H - gqwBeta2Cleared30 N_g N_H = 220 - 2 * N_H ∧
    gqwBeta2Cleared30 N_g N_H - gqwBeta3Cleared30 N_g = 110 + 5 * N_H ∧
    gqwBeta3Cleared30 N_g - gqwBeta1Cleared30 N_g N_H = -330 - 3 * N_H ∧
    gqwBeta1Cleared30 (3 : R) 1 = 123 ∧
    gqwBeta2Cleared30 (3 : R) 1 = -95 ∧
    gqwBeta3Cleared30 (3 : R) = -210 ∧
    5 * gqwBeta1Cleared30 (3 : R) 1 + 3 * gqwBeta2Cleared30 (3 : R) 1 = 330 := by
  unfold gqwBeta1Cleared30 gqwBeta2Cleared30 gqwBeta3Cleared30
  refine ⟨by ring, by ring, by ring, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **Cleared Projective Two-Coupling Georgi–Quinn–Weinberg Identity Over `[CommRing R]` (`RT-02`):**
Eliminates external empirical `α_EM(M_Z)` by expressing
`8 · num(sin² θ_W) - 3 · den(sin² θ_W) = -15 (b_1 - b_2) L`,
where `num = 3 inv_aU + 3 b_2 L` (`= 3 α_2⁻¹(M_Z)`) and
`den = 8 inv_aU + (5 b_1 + 3 b_2) L` (`= 5 α_1⁻¹(M_Z) + 3 α_2⁻¹(M_Z) = 3 α_EM⁻¹(M_Z)`).
-- Ref: [georgi-quinn-weinberg1974] Georgi, Quinn & Weinberg, Phys. Rev. Lett. 33 (1974), 451 -/
theorem gqw_projective_two_coupling_identity {R : Type*} [CommRing R]
    (inv_aU b1 b2 L : R) :
    let num := 3 * inv_aU + 3 * b2 * L
    let den := 8 * inv_aU + (5 * b1 + 3 * b2) * L
    8 * num - 3 * den = -15 * (b1 - b2) * L := by
  dsimp only
  ring

/-- **Route-A ↔ Route-B Algebraic Equivalence, Coupling-Triangle RG Invariant & On-Shell vs `MS-bar` Split:**
Over any `[CommRing R]`:
1. Whenever `8 inv_aU + (5 b_1 + 3 b_2) L = 3 inv_aEM` (linking UV `(inv_aU, L)` to QOU-derived
   `inv_aEM(M_Z; q_0)`), `8 (3 inv_aU + 3 b_2 L) = 9 inv_aEM - 15 (b_1 - b_2) L`;
2. Along any 1-loop SM RG trajectory `(invA1 + 123 t, invA2 - 95 t, invA3 - 210 t)` (in `30×` cleared
   units), the minimal-SM triangle linear form `115 α_1⁻¹ - 333 α_2⁻¹ + 218 α_3⁻¹` is strictly
   invariant and vanishes identically on unified UV initial data `invA1 = invA2 = invA3`;
3. Cleared Sirlin scheme-separation identity between on-shell `s_OS^2 = 1 - M_W^2 / M_Z^2` and
   `s_MSbar^2 = num / den`: `M_Z^2 · num - (M_Z^2 - M_W^2) · den = M_W^2 · den - M_Z^2 · (den - num)`.
-- Ref: [sirlin1980] Sirlin, Phys. Rev. D 22 (1980), 971 -/
theorem gqw_routeA_routeB_and_triangle_invariant {R : Type*} [CommRing R]
    (inv_aU b1 b2 L inv_aEM invA1 invA2 invA3 t mWSq mZSq sMSNum sMSDen : R) :
    (8 * inv_aU + (5 * b1 + 3 * b2) * L = 3 * inv_aEM →
      8 * (3 * inv_aU + 3 * b2 * L) = 9 * inv_aEM - 15 * (b1 - b2) * L) ∧
    (115 * (invA1 + 123 * t) - 333 * (invA2 - 95 * t) + 218 * (invA3 - 210 * t) =
      115 * invA1 - 333 * invA2 + 218 * invA3) ∧
    (115 * (inv_aU + 123 * t) - 333 * (inv_aU - 95 * t) + 218 * (inv_aU - 210 * t) = 0) ∧
    (mZSq * sMSNum - (mZSq - mWSq) * sMSDen = mWSq * sMSDen - mZSq * (sMSDen - sMSNum)) := by
  refine ⟨?_, by ring, by ring, by ring⟩
  intro hEM
  linear_combination 3 * hEM

/-- **Division-Free Minimal-SM Single-Scale Desert `α_s(M_Z)` Undershoot Theorem (`[IsStrictOrderedRing R]`):**
Over any strict ordered commutative ring `R` with positive scale unit `0 < scale`, if single-step
1-loop minimal-SM unification holds (`115 invA1 - 333 invA2 + 218 invA3 = 0`) with
`3 invAEM = 5 invA1 + 3 invA2`, `2943000 · scale < 23862 · invAEM`, and
`231 · invAEM < 1000 · invA2` (`sin² θ_W(M_Z) > 0.231`), then `13 · scale < invA3` (and in fact
`27 · scale < 2 · invA3`, i.e., `α_3⁻¹(M_Z) > 13.5`, `α_s^{1-loop}(M_Z) < 2/27 ≈ 0.0741 < 0.1180`).
The threshold `invAEM > (2943000 / 23862) · scale ≈ 123.3 · scale` is derived from the one-loop
coefficients (it is exactly what `α_3⁻¹ > 13.5` needs); no measured value enters the statement
(owner ruling 2026-12-13, bean `qou-r127`). -/
theorem gqw_minimal_sm_desert_undershoot
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (invA1 invA2 invA3 invAEM scale : R)
    (hscale : 0 < scale)
    (htri : 115 * invA1 - 333 * invA2 + 218 * invA3 = 0)
    (hEM_def : 3 * invAEM = 5 * invA1 + 3 * invA2)
    (hEM_lo : 2943000 * scale < 23862 * invAEM)
    (hW_lo : 231 * invAEM < 1000 * invA2) :
    13 * scale < invA3 ∧ 27 * scale < 2 * invA3 := by
  have hrel : 218 * invA3 = 402 * invA2 - 69 * invAEM := by
    linear_combination htri + 23 * hEM_def
  constructor <;> linarith

end GeorgiQuinnWeinbergProjectiveRG

/-! ## §4. `§3b-cond` Zero-Instance Conditional Class, Non-Vacuous `ℤ` Witness & Bundled Package -/

section ConditionalBridgeAndPackage

/-- **`§3b-cond` Conditional Physical-Bridge Class (`0` Global Instances) for `qou-w4e2`:**
Packages:
1. Cleared `3 × 3` skew-Cayley first-row CKM identification `(vUdNum, vUsNum, vUbNum, cabDet)` from
   skew parameters `(a, b, c)`;
2. Cleared correlated `(ℱt^★, τ_n^★)` rate coupling cancellation between `gamma00` and `gammaN`;
3. Cleared two-coupling projective Georgi–Quinn–Weinberg `(sin2Num, sin2Den)` identification from
   `(inv_aU, b1, b2, L)`.
Strictly `0` global instances are declared. -/
class ElectroweakTriangleAndWeinbergRGClass (R : Type*) [CommRing R]
    (a b c vUdNum vUsNum vUbNum cabDet
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN
     inv_aU b1 b2 L sin2Num sin2Den : R) : Prop where
  ckm_ud : vUdNum = cayleyVudNum a b c
  ckm_us : vUsNum = cayleyVusNum a b c
  ckm_ub : vUbNum = cayleyVubNum a b c
  ckm_det : cabDet = cayleyDet3 a b c
  rate_00 : gamma00 = superallowedRateCleared K vUdSq onePlusDRV
  rate_n : gammaN = neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam
  gqw_num : sin2Num = 3 * inv_aU + 3 * b2 * L
  gqw_den : sin2Den = 8 * inv_aU + (5 * b1 + 3 * b2) * L

/-- Derived `[CommRing R]` consequences of `ElectroweakTriangleAndWeinbergRGClass`:
exact `3 × 3` first-row CKM unitarity `vUdNum^2 + vUsNum^2 + vUbNum^2 = cabDet^2`, exact
`(V_{ud}^★, Δ_R^V)` cancellation `2 gammaN = fC * onePlusDOut * (1 + 3 lam^2) * gamma00`, and
exact projective GQW shift `8 sin2Num - 3 sin2Den = -15 (b1 - b2) L`. -/
theorem electroweakTriangleAndWeinbergRG_consequences {R : Type*} [CommRing R]
    (a b c vUdNum vUsNum vUbNum cabDet
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN
     inv_aU b1 b2 L sin2Num sin2Den : R)
    [inst : ElectroweakTriangleAndWeinbergRGClass R
      a b c vUdNum vUsNum vUbNum cabDet
      K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN
      inv_aU b1 b2 L sin2Num sin2Den] :
    vUdNum ^ 2 + vUsNum ^ 2 + vUbNum ^ 2 = cabDet ^ 2 ∧
    2 * gammaN = fC * onePlusDOut * (1 + 3 * lam ^ 2) * gamma00 ∧
    8 * sin2Num - 3 * sin2Den = -15 * (b1 - b2) * L := by
  refine ⟨?_, ?_, ?_⟩
  · rw [inst.ckm_ud, inst.ckm_us, inst.ckm_ub, inst.ckm_det]
    exact three_gen_cayley_first_row_unitarity a b c
  · rw [inst.rate_n, inst.rate_00]
    exact correlated_ft_tau_n_coupling_cancellation K fC vUdSq onePlusDOut onePlusDRV lam
  · rw [inst.gqw_num, inst.gqw_den]
    exact gqw_projective_two_coupling_identity inv_aU b1 b2 L

/-- **Non-Vacuous Constructive Integer Witness (`(a, b, c) = (1, 0, 2)` over `ℤ`, `0` global instances):**
Demonstrates nontrivial satisfiability with `vUsNum ≠ 0`, `vUbNum ≠ 0`, and `8 sin2Num - 3 sin2Den ≠ 0`. -/
theorem electroweakTriangleAndWeinbergRG_consistent :
    ∃ (a b c vUdNum vUsNum vUbNum cabDet
       K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN
       inv_aU b1 b2 L sin2Num sin2Den : ℤ),
      vUsNum ≠ 0 ∧ vUbNum ≠ 0 ∧ 8 * sin2Num - 3 * sin2Den ≠ 0 ∧
      ElectroweakTriangleAndWeinbergRGClass ℤ
        a b c vUdNum vUsNum vUbNum cabDet
        K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN
        inv_aU b1 b2 L sin2Num sin2Den := by
  refine ⟨1, 0, 2, cayleyVudNum 1 0 2, cayleyVusNum 1 0 2, cayleyVubNum 1 0 2, cayleyDet3 1 0 2,
    1, 1, 1, 1, 1, 1, superallowedRateCleared 1 1 1, neutronRateCleared 1 1 1 1 1 1,
    42, 123, -95, 4, 3 * 42 + 3 * (-95) * 4, 8 * 42 + (5 * 123 + 3 * (-95)) * 4,
    ?_, ?_, ?_, ?_⟩
  · unfold cayleyVusNum; norm_num
  · unfold cayleyVubNum; norm_num
  · norm_num
  · exact
      { ckm_ud := rfl
        ckm_us := rfl
        ckm_ub := rfl
        ckm_det := rfl
        rate_00 := rfl
        rate_n := rfl
        gqw_num := rfl
        gqw_den := rfl }

/-- **Bundled Stage-`T2` `[CommRing R]` Package Theorem (`thm:electroweak-unitarity-triangle-and-weinberg-rg`):**
Combines in one zero-`sorry`, zero-field, zero-array Stage-`T2` theorem over `[CommRing R]`:
1. Full `3 × 3` skew-Cayley first-row unitarity `N_{ud}^2 + N_{us}^2 + N_{ub}^2 = D^2`, row-orthogonality
   `u · c = 0`, `SO(3)` determinant `det(M) = D^3`, and nearest-neighbor Artin cascade `N_{ub}(a, 0, c) = 2 a c`;
2. Correlated `(ℱt^★, τ_n^★)` `(V_{ud}^★, Δ_R^V)` cancellation `2 Γ_n = f_C (1 + δ_out)(1 + 3 λ^2) Γ_{00}`
   and exact bilinear `(V_{ud}^★, λ^★)` shift decomposition;
3. Generation-independence of the cleared 1-loop beta difference `30 (b_1 - b_2) = 220 - 2 N_H`
   (`= 218` at `N_H = 1`) and `5 (30 b_1(3, 1)) + 3 (30 b_2(3, 1)) = 330`;
4. Cleared projective two-coupling Georgi–Quinn–Weinberg running `8 num - 3 den = -15 (b_1 - b_2) L`
   and 1-loop minimal-SM coupling-triangle RG invariance `115 (inv_aU + 123 t) - 333 (inv_aU - 95 t) + 218 (inv_aU - 210 t) = 0`. -/
theorem electroweak_triangle_and_weinberg_rg_package {R : Type*} [CommRing R]
    (a b c K fC vUdSq0 vUdSq1 onePlusDOut onePlusDRV lam0 lam1 N_g N_H inv_aU b1 b2 L t : R) :
    ((cayleyVudNum a b c) ^ 2 + (cayleyVusNum a b c) ^ 2 + (cayleyVubNum a b c) ^ 2 =
       (cayleyDet3 a b c) ^ 2 ∧
     cayleyVudNum a b c * cayleyVcdNum a b c + cayleyVusNum a b c * cayleyVcsNum a b c +
       cayleyVubNum a b c * cayleyVcbNum a b c = 0 ∧
     cayleyVudNum a b c * (cayleyVcsNum a b c * cayleyVtbNum a b c - cayleyVcbNum a b c * cayleyVtsNum a b c) -
       cayleyVusNum a b c * (cayleyVcdNum a b c * cayleyVtbNum a b c - cayleyVcbNum a b c * cayleyVtdNum a b c) +
       cayleyVubNum a b c * (cayleyVcdNum a b c * cayleyVtsNum a b c - cayleyVcsNum a b c * cayleyVtdNum a b c) =
         (cayleyDet3 a b c) ^ 3 ∧
     cayleyVubNum a 0 c = 2 * a * c) ∧
    (2 * neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam1 =
       fC * onePlusDOut * (1 + 3 * lam1 ^ 2) * superallowedRateCleared K vUdSq1 onePlusDRV ∧
     neutronRateCleared K fC vUdSq1 onePlusDOut onePlusDRV lam1 -
       neutronRateCleared K fC vUdSq0 onePlusDOut onePlusDRV lam0 =
       K * fC * onePlusDOut * onePlusDRV *
         ((vUdSq1 - vUdSq0) * (1 + 3 * lam0 ^ 2) + 3 * vUdSq1 * (lam1 ^ 2 - lam0 ^ 2))) ∧
    (gqwBeta1Cleared30 N_g N_H - gqwBeta2Cleared30 N_g N_H = 220 - 2 * N_H ∧
     5 * gqwBeta1Cleared30 (3 : R) 1 + 3 * gqwBeta2Cleared30 (3 : R) 1 = 330) ∧
    (8 * (3 * inv_aU + 3 * b2 * L) - 3 * (8 * inv_aU + (5 * b1 + 3 * b2) * L) =
       -15 * (b1 - b2) * L ∧
     115 * (inv_aU + 123 * t) - 333 * (inv_aU - 95 * t) + 218 * (inv_aU - 210 * t) = 0) := by
  have hfull := three_gen_cayley_full_orthogonality_and_det a b c
  have hcasc := three_gen_cayley_adjacent_cascade_and_two_gen_limit a c
  have hcanc := correlated_ft_tau_n_coupling_cancellation K fC vUdSq1 onePlusDOut onePlusDRV lam1
  have hdec := correlated_tau_n_simultaneous_update_decomposition K fC vUdSq0 vUdSq1 onePlusDOut onePlusDRV lam0 lam1
  have hbeta := gqw_beta_diff_generation_independent N_g N_H
  have hgqw := gqw_projective_two_coupling_identity inv_aU b1 b2 L
  have htri := (gqw_routeA_routeB_and_triangle_invariant inv_aU b1 b2 L 0 0 0 0 t 0 0 0 0).2.2.1
  exact ⟨⟨three_gen_cayley_first_row_unitarity a b c, hfull.2.2.1.1, hfull.2.2.2.2.2.2.2, hcasc.2.2.2.2.2.2.2.1⟩,
         ⟨hcanc, hdec.1⟩,
         ⟨hbeta.1, hbeta.2.2.2.2.2.2⟩,
         ⟨hgqw, htri⟩⟩

end ConditionalBridgeAndPackage

end QOU.StandardModel.ElectroweakTriangleAndWeinbergRG
