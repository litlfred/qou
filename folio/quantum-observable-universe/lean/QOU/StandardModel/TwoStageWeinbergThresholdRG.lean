/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Stage-`T2` Two-Stage Projective Georgi–Quinn–Weinberg Chiral/Type-B Threshold RG & Bottle-vs-Beam `τ_n` Discriminator (`qou-w5e5`)

Purely algebraic, division-free, radical-free, array-free Stage-`T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`,
`0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 classical`, `0 ℝ`) formalization for Wave-5 C
bean `qou-w5e5`:

1. **§1. Two-Stage Projective Georgi–Quinn–Weinberg Threshold Matching (`[CommRing R]`):**
   - `gqw_two_stage_threshold_identity`: running from `M_U` to an intermediate chiral/Type-B
     threshold `M_R` with `(b1_UV, b2_UV)` over log-interval `L_UV` and from `M_R` to `M_Z` with
     `(b1_IR, b2_IR)` over log-interval `L_IR` satisfies the additive UV-coupling-free law
     `8 * num(sin² θ_W(M_Z)) - 3 * den(sin² θ_W(M_Z)) = -15 * ((b1_UV - b2_UV) * L_UV + (b1_IR - b2_IR) * L_IR)`.
   - `gqw_two_stage_vs_single_desert_shift`: relative to a single-desert run over the same total
     log-interval `L_tot = L_UV + L_IR`, inserting a UV phase above `M_R` shifts `8 num - 3 den`
     by `+15 * ((b1_IR - b2_IR) - (b1_UV - b2_UV)) * L_UV`.
   - `gqw_two_stage_routeB_uv_elimination`: eliminating `inv_aU` against cleared internal
     electromagnetic coupling `inv_aEM` at `M_Z`.

2. **§2. Left–Right Braided Parity `SU(2)_L × SU(2)_R × U(1)_{B-L}` Hypercharge Embedding &
   Type-B `N_H = 2` Cleared Beta Algebra (`[CommRing R]`):**
   - `lr_hypercharge_embedding_slope_reduction`: under the GUT-normalized hypercharge embedding
     `5 b1_LR = 3 b2R + 2 b_BL` (`α_1⁻¹ = (3/5) α_{2R}⁻¹ + (2/5) α_{BL}⁻¹`) and `q ↔ q⁻¹`
     bar-parity `b2R = b2L`, `5 (b1_LR - b2L) = 2 (b_BL - b2L)`, replacing abelian screening on
     the `3/5` piece with non-abelian `SU(2)_R` asymptotic freedom.
   - `sm_and_lr_cleared30_beta_identities`: exact `30×`-cleared integer-coefficient one-loop beta
     polynomials over `[CommRing R]` for `N_g`-generation SM with `N_H` Higgs doublets (`N_H = 1`
     minimal SM vs `N_H = 2` Type-B two-channel Higgs doublet) and `SU(3)_C × SU(2)_L × SU(2)_R × U(1)_{B-L}`
     with `(N_Phi, N_chi, N_Delta)` bidoublet, doublet, and Mohapatra–Senjanović seesaw-triplet scalars,
     proving generation-independence of every pairwise slope difference.

3. **§3. Exact Two-Stage Coupling-Triangle Shift Law & Minimal-SM Desert `α_s(M_Z)` Offset Resolution
   (`[CommRing R]` & `[IsStrictOrderedRing R]`):**
   - `two_stage_coupling_triangle_shift_law`: proves that the minimal-SM coupling triangle
     `sm1Triangle(α_1⁻¹, α_2⁻¹, α_3⁻¹) := 115 α_1⁻¹ - 333 α_2⁻¹ + 218 α_3⁻¹` (which vanishes on any
     single-desert `N_H = 1` trajectory) shifts on any two-stage LR + `N_H`-Higgs trajectory to
     `-(13860 + 2640 N_Phi + 630 N_chi + 1140 N_Delta) t_UV - 1320 (N_H - 1) t_IR`, and satisfies
     `218 α_3⁻¹ = (402 α_2⁻¹ - 69 α_EM⁻¹) + sm1Triangle`.
   - `two_stage_lr_strictly_lowers_invA3_vs_desert`: over `[IsStrictOrderedRing R]`, every active
     LR UV segment `t_UV > 0` with `N_Phi, N_chi, N_Delta ≥ 0` and `N_H ≥ 1`, `t_IR ≥ 0` enforces
     `sm1Triangle < 0` and `218 invA3 < 402 invA2 - 69 invAEM` (strictly lifting `α_s(M_Z)` above
     the minimal-SM single-desert undershoot at matched `(α_EM(M_Z), sin² θ_W(M_Z))`).

4. **§4. Cleared Bottle-vs-Beam Free-Neutron Lifetime `τ_n^★` Bracket & Fixed-`ℱt_{00}` Axial
   Discriminator (`[CommRing R]` & `[IsStrictOrderedRing R]`):**
   - `fixed_ft_neutron_rate_axial_discriminator`: proves that at fixed superallowed `0⁺ → 0⁺` Fermi
     rate `Γ_{00}`, `|V_{ud}|²` and `1 + Δ_R^V` cancel identically between any two axial trial
     couplings `λ_1, λ_2`, locking `2 (Γ_n(λ_1) - Γ_n(λ_2)) = 3 f_C (1 + δ_out) Γ_{00} (λ_1² - λ_2²)`.
   - `bottle_vs_beam_reciprocal_bracket` and `bottle_vs_beam_integer_ms_witness`: order-reversing
     division-free rate-to-lifetime bracket over `[IsStrictOrderedRing R]` plus certified integer
     millisecond separation placing `τ_n^★(q_0)_{qCG} = 882.649 s` strictly inside `(878.400 s, 887.700 s)`
     within `< 10%` of the bottle–beam midpoint while excluding bare `Sym³` (`899.408 s > 887.700 s`).

5. **§5. `§3b-cond` Zero-Instance Hypothesis Class, Constructive `ℤ` Witness & Bundled Package.**

-- Ref: [leitner2026] thm:two-stage-weinberg-chiral-threshold-rg — Wave-5 Phase 5C (qou-w5e5)
-- Ref: [georgi-quinn-weinberg1974] Phys. Rev. Lett. 33 (1974), 451–454
-- Ref: [mohapatra-senjanovic1975] Phys. Rev. Lett. 34 (1975), 962–965
-- Ref: [amaldi-deboer-furstenau1991] Phys. Lett. B 260 (1991), 447–455
-- Ref: [yue-dewey-gilliam2013] Phys. Rev. Lett. 111 (1991/2013), 222501
-- Ref: [gonzalez-ucntau2021] Phys. Rev. Lett. 127 (2021), 162501
-/

namespace QOU.StandardModel.TwoStageWeinbergThresholdRG

/-! ## §1. Two-Stage Projective Georgi–Quinn–Weinberg Threshold Matching (`[CommRing R]`) -/

section TwoStageProjectiveGQW

/-- Two-stage one-loop evolved inverse gauge coupling `inv_aU + b_UV * L_UV + b_IR * L_IR`. -/
def twoStageInvCoupling {R : Type*} [CommRing R] (inv_aU b_UV L_UV b_IR L_IR : R) : R :=
  inv_aU + b_UV * L_UV + b_IR * L_IR

/-- Projective `sin² θ_W(M_Z)` numerator `3 * α_2⁻¹(M_Z)` for two-stage running. -/
def twoStageWeinbergNum {R : Type*} [CommRing R] (inv_aU b2_UV L_UV b2_IR L_IR : R) : R :=
  3 * twoStageInvCoupling inv_aU b2_UV L_UV b2_IR L_IR

/-- Projective `sin² θ_W(M_Z)` denominator `5 * α_1⁻¹(M_Z) + 3 * α_2⁻¹(M_Z) = 3 * α_EM⁻¹(M_Z)`. -/
def twoStageWeinbergDen {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR : R) : R :=
  5 * twoStageInvCoupling inv_aU b1_UV L_UV b1_IR L_IR +
    3 * twoStageInvCoupling inv_aU b2_UV L_UV b2_IR L_IR

/-- **Exact Two-Stage Projective Georgi–Quinn–Weinberg Threshold Identity (`[CommRing R]`):**
Running from `M_U` to intermediate chiral/Type-B threshold `M_R` with `(b1_UV, b2_UV)` over
log-interval `L_UV` and from `M_R` to `M_Z` with `(b1_IR, b2_IR)` over log-interval `L_IR`
satisfies the additive cleared law
`8 * num(sin² θ_W(M_Z)) - 3 * den(sin² θ_W(M_Z)) = -15 * ((b1_UV - b2_UV) * L_UV + (b1_IR - b2_IR) * L_IR)`,
cancelling `inv_aU` identically over any commutative ring `R`. -/
theorem gqw_two_stage_threshold_identity {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR : R) :
    let inv_a1_MZ := inv_aU + b1_UV * L_UV + b1_IR * L_IR
    let inv_a2_MZ := inv_aU + b2_UV * L_UV + b2_IR * L_IR
    let num := 3 * inv_a2_MZ
    let den := 5 * inv_a1_MZ + 3 * inv_a2_MZ
    8 * num - 3 * den =
      -15 * ((b1_UV - b2_UV) * L_UV + (b1_IR - b2_IR) * L_IR) := by
  dsimp only
  ring

/-- **Two-Stage vs Single-Desert Projective Weinberg Shift at Fixed Total Log-Run `L_UV + L_IR`:**
Relative to a single-desert run over `L_UV + L_IR` with IR slopes `(b1_IR, b2_IR)`, activating
a UV phase with slopes `(b1_UV, b2_UV)` over `L_UV` shifts `8 * num - 3 * den` by
`+15 * ((b1_IR - b2_IR) - (b1_UV - b2_UV)) * L_UV`. -/
theorem gqw_two_stage_vs_single_desert_shift {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR : R) :
    (8 * twoStageWeinbergNum inv_aU b2_UV L_UV b2_IR L_IR -
       3 * twoStageWeinbergDen inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR) -
    (8 * twoStageWeinbergNum inv_aU b2_IR L_UV b2_IR L_IR -
       3 * twoStageWeinbergDen inv_aU b1_IR b2_IR L_UV b1_IR b2_IR L_IR) =
      15 * ((b1_IR - b2_IR) - (b1_UV - b2_UV)) * L_UV := by
  unfold twoStageWeinbergNum twoStageWeinbergDen twoStageInvCoupling
  ring

/-- **Route-B UV-Coupling Elimination for Two-Stage Threshold Running (`[CommRing R]`):**
Whenever `8 * inv_aU = 3 * inv_aEM - (5 * d1 + 3 * d2)` (fixing `inv_aU` from internal `inv_aEM`
at `M_Z` and total 2-stage drifts `d_i = b_{i,UV} L_UV + b_{i,IR} L_IR`), both `8 * (inv_aU + d2)`
and `8 * (inv_aU + d3)` depend solely on `inv_aEM` and the drift differences `d_i - d_j`. -/
theorem gqw_two_stage_routeB_uv_elimination {R : Type*} [CommRing R]
    (inv_aU inv_aEM d1 d2 d3 : R)
    (hEM : 8 * inv_aU = 3 * inv_aEM - (5 * d1 + 3 * d2)) :
    8 * (inv_aU + d2) = 3 * inv_aEM - 5 * (d1 - d2) ∧
    8 * (inv_aU + d3) = 3 * inv_aEM - 5 * (d1 - d3) - 3 * (d2 - d3) := by
  constructor
  · linear_combination hEM
  · linear_combination hEM

end TwoStageProjectiveGQW

/-! ## §2. Left–Right Braided Parity `SU(2)_L × SU(2)_R × U(1)_{B-L}` Embedding & Beta Algebra -/

section LeftRightAndTypeBBetaAlgebra

/-- **Left–Right Braided Parity Hypercharge Embedding Slope Reduction (`[CommRing R]`):**
Under GUT-normalized `U(1)_Y ⊂ SU(2)_R × U(1)_{B-L}` matching `5 * b1_LR = 3 * b2R + 2 * b_BL`
(`α_1⁻¹ = (3/5) α_{2R}⁻¹ + (2/5) α_{BL}⁻¹`) and `q ↔ q⁻¹` bar-involution parity `b2R = b2L`,
`5 * (b1_LR - b2L) = 2 * (b_BL - b2L)`. -/
theorem lr_hypercharge_embedding_slope_reduction {R : Type*} [CommRing R]
    (b1_LR b2L b2R b_BL : R)
    (hEmb : 5 * b1_LR = 3 * b2R + 2 * b_BL)
    (hBar : b2R = b2L) :
    5 * (b1_LR - b2L) = 2 * (b_BL - b2L) := by
  linear_combination hEmb + 3 * hBar

/-- `30×`-cleared 1-loop `U(1)_Y` SM beta polynomial `30 * ((4/3) N_g + (1/10) N_H) = 40 N_g + 3 N_H`. -/
def smBeta1Cleared30 {R : Type*} [CommRing R] (Ng NH : R) : R :=
  40 * Ng + 3 * NH

/-- `30×`-cleared 1-loop `SU(2)_L` SM beta polynomial `30 * (-22/3 + (4/3) N_g + (1/6) N_H) = 40 N_g - 220 + 5 N_H`. -/
def smBeta2Cleared30 {R : Type*} [CommRing R] (Ng NH : R) : R :=
  40 * Ng - 220 + 5 * NH

/-- `30×`-cleared 1-loop `SU(3)_C` SM/LR beta polynomial `30 * (-11 + (4/3) N_g) = 40 N_g - 330`. -/
def smBeta3Cleared30 {R : Type*} [CommRing R] (Ng : R) : R :=
  40 * Ng - 330

/-- `30×`-cleared 1-loop `U(1)_{B-L}` LR beta polynomial
`30 * ((4/3) N_g + (1/2) N_chi + 3 N_Delta) = 40 N_g + 15 N_chi + 90 N_Delta`. -/
def lrBetaBLCleared30 {R : Type*} [CommRing R] (Ng Nchi NDelta : R) : R :=
  40 * Ng + 15 * Nchi + 90 * NDelta

/-- `30×`-cleared 1-loop `SU(2)_{L,R}` `D`-parity LR beta polynomial
`30 * (-22/3 + (4/3) N_g + (1/3) N_Phi + (1/6) N_chi + (2/3) N_Delta) = 40 N_g - 220 + 10 N_Phi + 5 N_chi + 20 N_Delta`. -/
def lrBeta2Cleared30 {R : Type*} [CommRing R] (Ng NPhi Nchi NDelta : R) : R :=
  40 * Ng - 220 + 10 * NPhi + 5 * Nchi + 20 * NDelta

/-- `30×`-cleared 1-loop effective `U(1)_Y` LR beta polynomial `(3/5) B_2^{LR} + (2/5) B_{BL}`:
`40 N_g - 132 + 6 N_Phi + 9 N_chi + 48 N_Delta` (integer coefficients with zero division!). -/
def lrBeta1Cleared30 {R : Type*} [CommRing R] (Ng NPhi Nchi NDelta : R) : R :=
  40 * Ng - 132 + 6 * NPhi + 9 * Nchi + 48 * NDelta

/-- **Exact `30×`-Cleared SM (`N_H = 1, 2`) and Left–Right Parity Beta Algebra (`[CommRing R]`):**
1. Exact GUT embedding `5 B_1^{LR} = 3 B_2^{LR} + 2 B_{BL}` over any `[CommRing R]`;
2. Generation-independence of SM and LR slope differences;
3. Concrete evaluations for minimal SM (`N_H = 1`: `B_1 - B_2 = 218`), Type-B two-channel Higgs
   (`N_H = 2`: `B_1 - B_2 = 216`, `B_2 - B_3 = 120`), doublet-LR (`(1, 1, 0)`: `(B_1, B_2, B_3) = (3, -85, -210)`,
   `B_1 - B_2 = 88`), and Mohapatra–Senjanović triplet-seesaw LR (`(1, 0, 1)`: `(B_1, B_2, B_3) = (42, -70, -210)`,
   `B_1 - B_2 = 112`). -/
theorem sm_and_lr_cleared30_beta_identities {R : Type*} [CommRing R]
    (Ng NH NPhi Nchi NDelta : R) :
    5 * lrBeta1Cleared30 Ng NPhi Nchi NDelta =
      3 * lrBeta2Cleared30 Ng NPhi Nchi NDelta + 2 * lrBetaBLCleared30 Ng Nchi NDelta ∧
    smBeta1Cleared30 Ng NH - smBeta2Cleared30 Ng NH = 220 - 2 * NH ∧
    smBeta2Cleared30 Ng NH - smBeta3Cleared30 Ng = 110 + 5 * NH ∧
    lrBeta1Cleared30 Ng NPhi Nchi NDelta - lrBeta2Cleared30 Ng NPhi Nchi NDelta =
      88 - 4 * NPhi + 4 * Nchi + 28 * NDelta ∧
    lrBeta2Cleared30 Ng NPhi Nchi NDelta - smBeta3Cleared30 Ng =
      110 + 10 * NPhi + 5 * Nchi + 20 * NDelta ∧
    (smBeta1Cleared30 (3 : R) 2 = 126 ∧ smBeta2Cleared30 (3 : R) 2 = -90 ∧
     smBeta1Cleared30 (3 : R) 2 - smBeta2Cleared30 (3 : R) 2 = 216) ∧
    (lrBeta1Cleared30 (3 : R) 1 1 0 = 3 ∧ lrBeta2Cleared30 (3 : R) 1 1 0 = -85 ∧
     lrBeta1Cleared30 (3 : R) 1 0 1 = 42 ∧ lrBeta2Cleared30 (3 : R) 1 0 1 = -70) := by
  unfold smBeta1Cleared30 smBeta2Cleared30 smBeta3Cleared30
    lrBetaBLCleared30 lrBeta2Cleared30 lrBeta1Cleared30
  refine ⟨by ring, by ring, by ring, by ring, by ring, ⟨by ring, by ring, by ring⟩,
    ⟨by ring, by ring, by ring, by ring⟩⟩

end LeftRightAndTypeBBetaAlgebra

/-! ## §3. Exact Two-Stage Coupling-Triangle Shift Law & Minimal-SM Desert `α_s(M_Z)` Offset -/

section CouplingTriangleShift

/-- Minimal-SM (`N_H = 1`) 1-loop coupling-triangle linear form `115 a1 - 333 a2 + 218 a3`. -/
def sm1Triangle {R : Type*} [CommRing R] (a1 a2 a3 : R) : R :=
  115 * a1 - 333 * a2 + 218 * a3

/-- **Exact Two-Stage Left–Right + Type-B Coupling-Triangle Shift Law (`[CommRing R]`):**
On any two-stage trajectory running from unified `inv_aU` through Left–Right parity `(N_Phi, N_chi, N_Delta)`
for scaled log-step `t_UV` (`= L_UV / 30`) and `N_H`-doublet SM for scaled log-step `t_IR` (`= L_IR / 30`):
1. `sm1Triangle invA1 invA2 invA3 = -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * (NH_IR - 1) * t_IR`,
   cancelling `inv_aU`, `Ng_UV`, and `Ng_IR` identically;
2. Whenever `3 * invAEM = 5 * invA1 + 3 * invA2`,
   `218 * invA3 = (402 * invA2 - 69 * invAEM) + sm1Triangle invA1 invA2 invA3`. -/
theorem two_stage_coupling_triangle_shift_law {R : Type*} [CommRing R]
    (inv_aU Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM : R)
    (h1 : invA1 = inv_aU + lrBeta1Cleared30 Ng_UV NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng_IR NH_IR * t_IR)
    (h2 : invA2 = inv_aU + lrBeta2Cleared30 Ng_UV NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng_IR NH_IR * t_IR)
    (h3 : invA3 = inv_aU + smBeta3Cleared30 Ng_UV * t_UV + smBeta3Cleared30 Ng_IR * t_IR) :
    sm1Triangle invA1 invA2 invA3 =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * (NH_IR - 1) * t_IR ∧
    (3 * invAEM = 5 * invA1 + 3 * invA2 →
      218 * invA3 = (402 * invA2 - 69 * invAEM) + sm1Triangle invA1 invA2 invA3) := by
  refine ⟨?_, ?_⟩
  · subst h1; subst h2; subst h3
    unfold sm1Triangle lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30 smBeta3Cleared30
    ring
  · intro hEM_def
    unfold sm1Triangle
    linear_combination 23 * hEM_def

/-- **Strict Reduction of `α_3⁻¹(M_Z)` (Enhancement of `α_s(M_Z)`) Across Any Active LR Threshold (`[IsStrictOrderedRing R]`):**
For `0 ≤ NPhi`, `0 ≤ Nchi`, `0 ≤ NDelta`, `1 ≤ NH_IR`, `0 < t_UV`, and `0 ≤ t_IR`, any two-stage
Left–Right + `N_H`-Higgs trajectory enforces `sm1Triangle invA1 invA2 invA3 < 0` and therefore
`218 * invA3 < 402 * invA2 - 69 * invAEM`, strictly lowering `invA3` (raising `α_s(M_Z)`) relative
to the single-desert `N_H = 1` minimal-SM relation `218 * invA3_desert = 402 * invA2 - 69 * invAEM`
at matched `(invAEM, invA2)`. -/
theorem two_stage_lr_strictly_lowers_invA3_vs_desert
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (inv_aU Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM : R)
    (hPhi : 0 ≤ NPhi) (hchi : 0 ≤ Nchi) (hDelta : 0 ≤ NDelta) (hNH : 1 ≤ NH_IR)
    (htUV : 0 < t_UV) (htIR : 0 ≤ t_IR)
    (h1 : invA1 = inv_aU + lrBeta1Cleared30 Ng_UV NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng_IR NH_IR * t_IR)
    (h2 : invA2 = inv_aU + lrBeta2Cleared30 Ng_UV NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng_IR NH_IR * t_IR)
    (h3 : invA3 = inv_aU + smBeta3Cleared30 Ng_UV * t_UV + smBeta3Cleared30 Ng_IR * t_IR)
    (hEM_def : 3 * invAEM = 5 * invA1 + 3 * invA2) :
    sm1Triangle invA1 invA2 invA3 < 0 ∧
    218 * invA3 < 402 * invA2 - 69 * invAEM := by
  have hlaw := two_stage_coupling_triangle_shift_law
    inv_aU Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM h1 h2 h3
  have htri_eq := hlaw.1
  have ha3_eq := hlaw.2 hEM_def
  have hcoeff_pos : (0 : R) < 13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta := by linarith
  have hterm1_pos : 0 < (13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV :=
    mul_pos hcoeff_pos htUV
  have hNH_nonneg : (0 : R) ≤ 1320 * (NH_IR - 1) := by linarith
  have hterm2_nonneg : 0 ≤ (1320 * (NH_IR - 1)) * t_IR :=
    mul_nonneg hNH_nonneg htIR
  have htri_neg : sm1Triangle invA1 invA2 invA3 < 0 := by linarith
  exact ⟨htri_neg, by linarith⟩

end CouplingTriangleShift

/-! ## §4. Bottle-vs-Beam `τ_n^★` Bracket & Fixed-`ℱt_{00}` Axial Discriminator -/

section BottleVsBeamDiscriminator

/-- Cleared superallowed `0⁺ → 0⁺` Fermi decay rate `Γ_{00} := 2 K v (1 + Δ_R^V)`. -/
def superallowedRateCleared {R : Type*} [CommRing R] (K vUdSq onePlusDRV : R) : R :=
  2 * K * vUdSq * onePlusDRV

/-- Cleared free-neutron decay rate `Γ_n := K f_C v (1 + δ_out)(1 + Δ_R^V)(1 + 3 λ²)`. -/
def neutronRateCleared {R : Type*} [CommRing R]
    (K fC vUdSq onePlusDOut onePlusDRV lam : R) : R :=
  K * fC * vUdSq * onePlusDOut * onePlusDRV * (1 + 3 * lam ^ 2)

/-- **Fixed-`ℱt_{00}` Axial-Only Bottle-vs-Beam Rate Discriminator (`[CommRing R]`):**
At fixed superallowed `0⁺ → 0⁺` Fermi rate `Γ_{00}`, both `|V_{ud}|²` and `1 + Δ_R^V` cancel
between any two axial couplings `λ_1, λ_2`, locking the neutron-rate difference purely to `λ_1² - λ_2²`. -/
theorem fixed_ft_neutron_rate_axial_discriminator {R : Type*} [CommRing R]
    (K fC vUdSq onePlusDOut onePlusDRV lam1 lam2 : R) :
    (1 + 3 * lam2 ^ 2) * neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam1 =
      (1 + 3 * lam1 ^ 2) * neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam2 ∧
    2 * (neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam1 -
         neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam2) =
      3 * fC * onePlusDOut * superallowedRateCleared K vUdSq onePlusDRV * (lam1 ^ 2 - lam2 ^ 2) := by
  unfold neutronRateCleared superallowedRateCleared
  exact ⟨by ring, by ring⟩

/-- **Division-Free Reciprocal Rate-to-Lifetime Bottle–Beam Bracket (`[IsStrictOrderedRing R]`):**
If cleared lifetimes and rates satisfy `tBottle * gBottle = C`, `tStar * gStar = C`, and
`tBeam * gBeam = C` with positive factors, then `gBeam < gStar ∧ gStar < gBottle` is strictly
equivalent to `tBottle < tStar ∧ tStar < tBeam`. -/
theorem bottle_vs_beam_reciprocal_bracket
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (tBottle tStar tBeam gBottle gStar gBeam C : R)
    (htBottle : 0 < tBottle) (htStar : 0 < tStar) (_htBeam : 0 < tBeam)
    (_hgBottle : 0 < gBottle) (hgStar : 0 < gStar) (hgBeam : 0 < gBeam)
    (hBottle : tBottle * gBottle = C)
    (hStar : tStar * gStar = C)
    (hBeam : tBeam * gBeam = C) :
    (gBeam < gStar ∧ gStar < gBottle) ↔ (tBottle < tStar ∧ tStar < tBeam) := by
  have hrel1 : gStar * (tStar - tBottle) = tBottle * (gBottle - gStar) := by
    linear_combination hStar - hBottle
  have hrel2 : gBeam * (tBeam - tStar) = tStar * (gStar - gBeam) := by
    linear_combination hBeam - hStar
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · have hp : 0 < gStar * (tStar - tBottle) := by
        rw [hrel1]
        exact mul_pos htBottle (sub_pos.mpr h2)
      by_contra hnot
      have hnp : tStar - tBottle ≤ 0 := by linarith
      have hle : gStar * (tStar - tBottle) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hgStar.le hnp
      linarith
    · have hp : 0 < gBeam * (tBeam - tStar) := by
        rw [hrel2]
        exact mul_pos htStar (sub_pos.mpr h1)
      by_contra hnot
      have hnp : tBeam - tStar ≤ 0 := by linarith
      have hle : gBeam * (tBeam - tStar) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hgBeam.le hnp
      linarith
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · have hp : 0 < tStar * (gStar - gBeam) := by
        rw [← hrel2]
        exact mul_pos hgBeam (sub_pos.mpr h2)
      by_contra hnot
      have hnp : gStar - gBeam ≤ 0 := by linarith
      have hle : tStar * (gStar - gBeam) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos htStar.le hnp
      linarith
    · have hp : 0 < tBottle * (gBottle - gStar) := by
        rw [← hrel1]
        exact mul_pos hgStar (sub_pos.mpr h1)
      by_contra hnot
      have hnp : gBottle - gStar ≤ 0 := by linarith
      have hle : tBottle * (gBottle - gStar) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos htBottle.le hnp
      linarith

/-- **Certified Integer-Millisecond Bottle-vs-Beam Bracket Witness (`ℤ`):**
Records the exact millisecond ordering across UCNτ (`877750`), PDG bottle (`878400`),
QOU `2×2` AG + `q`-CG (`881516`), QOU `3×3` skew-Cayley + `q`-CG (`882649`), bottle–beam
midpoint (`883050`), NIST beam (`887700`), and bare one-body `Sym³` (`899408`). -/
theorem bottle_vs_beam_integer_ms_witness :
    (877750 : ℤ) < 878400 ∧
    (878400 : ℤ) < 881516 ∧
    (881516 : ℤ) < 882649 ∧
    (882649 : ℤ) < 887700 ∧
    (887700 : ℤ) < 899408 ∧
    2 * ((883050 : ℤ) - 882649) < 887700 - 878400 := by
  decide

end BottleVsBeamDiscriminator

/-! ## §5. `§3b-cond` Zero-Instance Hypothesis Class, Constructive `ℤ` Witness & Bundled Package -/

section ConditionalBridgeAndPackage

/-- **`§3b-cond` Conditional Physical-Bridge Class (`0` Global Instances) for `qou-w5e5`:**
Packages:
1. Two-stage projective Georgi–Quinn–Weinberg `(sin2Num, sin2Den)` identification across `(L_UV, L_IR)`;
2. Two-stage Left–Right `(N_Phi, N_chi, N_Delta)` + `N_H`-Higgs evolved inverse couplings `(invA1, invA2, invA3)`
   with cleared electromagnetic sum `3 invAEM = 5 invA1 + 3 invA2`;
3. Fixed-`ℱt_{00}` cleared neutron decay rate `gammaN` from `(K, fC, vUdSq, onePlusDOut, onePlusDRV, lam)`.
Strictly `0` global instances are declared. -/
class TwoStageWeinbergThresholdRGClass (R : Type*) [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR sin2Num sin2Den
     Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : R) : Prop where
  gqw_num : sin2Num = twoStageWeinbergNum inv_aU b2_UV L_UV b2_IR L_IR
  gqw_den : sin2Den = twoStageWeinbergDen inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR
  rg_a1 : invA1 = inv_aU + lrBeta1Cleared30 Ng_UV NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng_IR NH_IR * t_IR
  rg_a2 : invA2 = inv_aU + lrBeta2Cleared30 Ng_UV NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng_IR NH_IR * t_IR
  rg_a3 : invA3 = inv_aU + smBeta3Cleared30 Ng_UV * t_UV + smBeta3Cleared30 Ng_IR * t_IR
  em_sum : 3 * invAEM = 5 * invA1 + 3 * invA2
  rate_00 : gamma00 = superallowedRateCleared K vUdSq onePlusDRV
  rate_n : gammaN = neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam

/-- Consequences deduced over `[CommRing R]` under explicit `[TwoStageWeinbergThresholdRGClass ...]`. -/
theorem twoStageWeinbergThresholdRG_consequences {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR sin2Num sin2Den
     Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : R)
    [h : TwoStageWeinbergThresholdRGClass R
      inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR sin2Num sin2Den
      Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM
      K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN] :
    8 * sin2Num - 3 * sin2Den = -15 * ((b1_UV - b2_UV) * L_UV + (b1_IR - b2_IR) * L_IR) ∧
    218 * invA3 = (402 * invA2 - 69 * invAEM) -
      (13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * (NH_IR - 1) * t_IR ∧
    2 * gammaN = fC * onePlusDOut * (1 + 3 * lam ^ 2) * gamma00 := by
  have hlaw := two_stage_coupling_triangle_shift_law
    inv_aU Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM
    h.rg_a1 h.rg_a2 h.rg_a3
  refine ⟨?_, ?_, ?_⟩
  · rw [h.gqw_num, h.gqw_den]
    exact gqw_two_stage_threshold_identity inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR
  · have ha3 := hlaw.2 h.em_sum
    have htr := hlaw.1
    linear_combination ha3 + htr
  · rw [h.rate_n, h.rate_00]
    unfold neutronRateCleared superallowedRateCleared
    ring

/-- **Constructive Non-Vacuity Witness over `ℤ` for `TwoStageWeinbergThresholdRGClass`:**
Instantiates Mohapatra–Senjanović triplet-seesaw LR (`Ng = 3, NPhi = 1, Nchi = 0, NDelta = 1`:
`(B_1, B_2, B_3) = (42, -70, -210)`) + Type-B two-channel Higgs SM (`Ng = 3, NH = 2`:
`(B_1, B_2, B_3) = (126, -90, -210)`) at `inv_aU = 1290`, `t_UV = 2`, `t_IR = 3`:
`invA1 = 1290 + 84 + 378 = 1752`, `invA2 = 1290 - 140 - 270 = 880`, `invA3 = 1290 - 420 - 630 = 240`,
`invAEM = (5 * 1752 + 3 * 880) / 3 = (8760 + 2640) / 3 = 3800`, with strictly positive couplings
and strictly negative minimal-SM triangle `sm1Triangle = -39240 < 0`. -/
theorem twoStageWeinbergThresholdRG_consistent :
    ∃ (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR sin2Num sin2Den
       Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM
       K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : ℤ),
      0 < sin2Den ∧ 0 < invA3 ∧ sm1Triangle invA1 invA2 invA3 < 0 ∧
      TwoStageWeinbergThresholdRGClass ℤ
        inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR sin2Num sin2Den
        Ng_UV NPhi Nchi NDelta t_UV Ng_IR NH_IR t_IR invA1 invA2 invA3 invAEM
        K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN := by
  refine ⟨1290, 42, -70, 2, 126, -90, 3, 2640, 11400,
          3, 1, 0, 1, 2, 3, 2, 3, 1752, 880, 240, 3800,
          1, 1, 1, 1, 1, 1, 2, 4, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · unfold sm1Triangle; decide
  · exact
      { gqw_num := rfl
        gqw_den := rfl
        rg_a1 := rfl
        rg_a2 := rfl
        rg_a3 := rfl
        em_sum := rfl
        rate_00 := rfl
        rate_n := rfl }

/-- **The scale pair is forced by the couplings (inversion).** Inside the class, with the same number of
generations above and below `M_R`, colour runs with one slope on both sides, so
`invA3 - inv_aU = B₃ (t_UV + t_IR)` (`B₃ = smBeta3Cleared30 Ng`), and the electromagnetic sum gives
`3 invAEM - 8 inv_aU = C_UV t_UV + C_IR t_IR` with `C = 5 B₁ + 3 B₂` on each side. These are two linear
equations in `(t_UV, t_IR)`. So once `(inv_aU, invAEM, invA3)` and the matter content are fixed, the
threshold scales are not free inputs; a scale chosen independently (such as `M_R = M_Z (q₀² - 1)⁻¹⁴`)
must agree with this solution or the instance does not exist. -/
theorem twoStage_scales_linear_system {R : Type*} [CommRing R]
    (inv_aU Ng NPhi Nchi NDelta NH t_UV t_IR invA1 invA2 invA3 invAEM : R)
    (h1 : invA1 = inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng NH * t_IR)
    (h2 : invA2 = inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng NH * t_IR)
    (h3 : invA3 = inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_IR)
    (hem : 3 * invAEM = 5 * invA1 + 3 * invA2) :
    invA3 - inv_aU = smBeta3Cleared30 Ng * (t_UV + t_IR) ∧
    3 * invAEM - 8 * inv_aU =
      (5 * lrBeta1Cleared30 Ng NPhi Nchi NDelta + 3 * lrBeta2Cleared30 Ng NPhi Nchi NDelta) * t_UV +
      (5 * smBeta1Cleared30 Ng NH + 3 * smBeta2Cleared30 Ng NH) * t_IR := by
  refine ⟨by rw [h3]; ring, ?_⟩
  rw [hem, h1, h2]; ring

/-- **Uniqueness of the threshold scales.** Over an integral domain, two solutions of the system above
with the same couplings and matter content have the same `(t_UV, t_IR)`, provided the determinant
`B₃ (C_IR - C_UV)` is nonzero. -/
theorem twoStage_scales_unique {R : Type*} [CommRing R] [IsDomain R]
    (inv_aU invA3 invAEM B3 C_UV C_IR t_UV t_IR s_UV s_IR : R)
    (hdet : B3 * (C_IR - C_UV) ≠ 0)
    (e3 : invA3 - inv_aU = B3 * (t_UV + t_IR)) (eem : 3 * invAEM - 8 * inv_aU = C_UV * t_UV + C_IR * t_IR)
    (f3 : invA3 - inv_aU = B3 * (s_UV + s_IR)) (fem : 3 * invAEM - 8 * inv_aU = C_UV * s_UV + C_IR * s_IR) :
    t_UV = s_UV ∧ t_IR = s_IR := by
  have hB3 : B3 ≠ 0 := left_ne_zero_of_mul hdet
  have hC : C_IR - C_UV ≠ 0 := right_ne_zero_of_mul hdet
  have hsum : (t_UV + t_IR) - (s_UV + s_IR) = 0 := by
    have : B3 * ((t_UV + t_IR) - (s_UV + s_IR)) = 0 := by linear_combination f3 - e3
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hB3
    · exact h
  have hIR : t_IR = s_IR := by
    have : (C_IR - C_UV) * (t_IR - s_IR) = 0 := by
      linear_combination fem - eem - C_UV * hsum
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hC
    · exact sub_eq_zero.mp h
  refine ⟨?_, hIR⟩
  linear_combination hsum - hIR

/-- The determinant `B₃ (C_IR - C_UV)` for three generations, `N_H = 2` below `M_R` and the triplet-seesaw
Left–Right content `(NPhi, Nchi, NDelta) = (1, 0, 1)`: `B₃ = -210`, `C_IR = 5·126 + 3·(-90) = 360`,
`C_UV = 5·42 + 3·(-70) = 0`, so the determinant is `-75600 ≠ 0` and the scales are unique. -/
theorem twoStage_det_triplet_nh2 :
    smBeta3Cleared30 (3 : ℤ) *
      ((5 * smBeta1Cleared30 (3 : ℤ) 2 + 3 * smBeta2Cleared30 (3 : ℤ) 2) -
       (5 * lrBeta1Cleared30 (3 : ℤ) 1 0 1 + 3 * lrBeta2Cleared30 (3 : ℤ) 1 0 1)) = -75600 := by
  decide

/-- **Bundled Stage-`T2` `[CommRing R]` Package Theorem (`thm:two-stage-weinberg-chiral-threshold-rg`):**
Combines in one zero-`sorry`, zero-field, zero-array Stage-`T2` theorem over `[CommRing R]`:
1. Two-stage projective Georgi–Quinn–Weinberg threshold matching
   `8 num - 3 den = -15 ((b1_UV - b2_UV) L_UV + (b1_IR - b2_IR) L_IR)`;
2. Left–Right `SU(2)_L × SU(2)_R × U(1)_{B-L}` bar-parity slope reduction `5 B_1^{LR} = 3 B_2^{LR} + 2 B_{BL}`
   and generation-independence `B_1^{LR} - B_2^{LR} = 88 - 4 N_Phi + 4 N_chi + 28 N_Delta`;
3. Exact two-stage coupling-triangle shift law
   `sm1Triangle(invA1, invA2, invA3) = -(13860 + 2640 N_Phi + 630 N_chi + 1140 N_Delta) t_UV - 1320 (NH_IR - 1) t_IR`;
4. Fixed-`ℱt_{00}` bottle-vs-beam axial rate discriminator
   `2 (Γ_n(λ_1) - Γ_n(λ_2)) = 3 f_C (1 + δ_out) Γ_{00} (λ_1² - λ_2²)`. -/
theorem two_stage_weinberg_threshold_rg_package {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR
     Ng NPhi Nchi NDelta t_UV NH_IR t_IR
     K fC vUdSq onePlusDOut onePlusDRV lam1 lam2 : R) :
    (8 * twoStageWeinbergNum inv_aU b2_UV L_UV b2_IR L_IR -
       3 * twoStageWeinbergDen inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR =
      -15 * ((b1_UV - b2_UV) * L_UV + (b1_IR - b2_IR) * L_IR)) ∧
    (5 * lrBeta1Cleared30 Ng NPhi Nchi NDelta =
       3 * lrBeta2Cleared30 Ng NPhi Nchi NDelta + 2 * lrBetaBLCleared30 Ng Nchi NDelta ∧
     lrBeta1Cleared30 Ng NPhi Nchi NDelta - lrBeta2Cleared30 Ng NPhi Nchi NDelta =
       88 - 4 * NPhi + 4 * Nchi + 28 * NDelta ∧
     smBeta1Cleared30 Ng NH_IR - smBeta2Cleared30 Ng NH_IR = 220 - 2 * NH_IR) ∧
    (sm1Triangle
       (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng NH_IR * t_IR)
       (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng NH_IR * t_IR)
       (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_IR) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * (NH_IR - 1) * t_IR) ∧
    (2 * (neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam1 -
          neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam2) =
       3 * fC * onePlusDOut * superallowedRateCleared K vUdSq onePlusDRV * (lam1 ^ 2 - lam2 ^ 2)) := by
  have hgqw := gqw_two_stage_threshold_identity inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR
  have hbeta := sm_and_lr_cleared30_beta_identities Ng NH_IR NPhi Nchi NDelta
  have htri := (two_stage_coupling_triangle_shift_law
    inv_aU Ng NPhi Nchi NDelta t_UV Ng NH_IR t_IR
    (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta1Cleared30 Ng NH_IR * t_IR)
    (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV + smBeta2Cleared30 Ng NH_IR * t_IR)
    (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_IR)
    0 rfl rfl rfl).1
  have hdisc := (fixed_ft_neutron_rate_axial_discriminator K fC vUdSq onePlusDOut onePlusDRV lam1 lam2).2
  exact ⟨hgqw, ⟨hbeta.1, hbeta.2.2.2.1, hbeta.2.1⟩, htri, hdisc⟩

end ConditionalBridgeAndPackage

end QOU.StandardModel.TwoStageWeinbergThresholdRG
