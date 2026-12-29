/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Star.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Group
import MathlibExt.Electrical.StarMesh
import MathlibExt.Electrical.TopologicalFoldingRebound
import MathlibExt.QStep
import MathlibExt.YekutieliIntegration
import QOU.BraidsAndKnots.LayeredFlipPtolemyStokes
import QOU.Core.HuygensTautochroneAndAbelCatalanBridge
import QOU.Nuclear.IotaOddSaddleOffsetAmphichiral

/-!
# High-Energy Impact $q$-Tetrahedron Folding, Non-Abelian Yekutieli Stokes Cost, and Stiffened Rebound

Closes the topological folding-energy gap in `prop:high-energy-impact-folding-rebound` by deriving
`ΔE_fold` directly from **discrete Non-Abelian Yekutieli Stokes** (`YekutieliIntegration`)
coupled to **covariant parallel / Kron star–mesh elimination** (`MathlibExt.Electrical.StarMesh`
and `MathlibExt.Electrical.TopologicalFoldingRebound`), strictly over `[Group G]`, `[CommRing R]`,
and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0 sorry`, `0` `ℝ`/`ℂ` imports):

1. **§1 Primary Geometry — Hinge-Fold of a $q$-Tetrahedron Over an Edge (`Δ_q³ --e₁₂--> Δ_q²`):**
   * Folding facet `F₁ = [v₀, v₁, v₂]` over hinge edge `e₁₂ = (v₁, v₂)` onto `F₂ = [v₃, v₁, v₂]`
     identifies `v₀ ↦ v₃` along spine transport `U₀₃`, collapsing left cheek `F_L = [v₁, v₀, v₃]`
     and right cheek `F_R = [v₂, v₀, v₃]` onto the two folded wing edges of a single facet
     `Δ_fold² = [v_*, v₁, v₂]`.
   * `qTetrahedron_hinge_yekutieli_stokes`: in any `[Group G]`, the four `v₁`-rooted Yekutieli
     plaquette holonomies satisfy `H₁ = K_R_v1 * H₂ * K_L⁻¹`, `H₁ * K_L = K_R_v1 * H₂`, and
     closed clamshell pocket holonomy `H₁ * H₂⁻¹ = K_R_v1 * H₂ * K_L⁻¹ * H₂⁻¹`.
   * `qTetrahedron_hinge_fold_cost`: under spine identification `ψ₀ = T₀₃ ψ₃`, merging each pair
     of wing edges leaves exact covariant parallel frustration proportional to `‖(I - K_L) T₁₃ ψ₃‖²`
     and `‖(I - K_R) T₂₃ ψ₃‖²`, vanishing when `K_L = K_R = I` and strictly positive under
     non-trivial cheek curvature.
   * `unitK4_hinge_pleat_conductance_jump`: on unit-conductance `K₄`, hinge-folding merges edge
     conductances into `(1, 2, 2)` (`1` on hinge `e₁₂`, `2` on each folded wing) and jumps wing
     effective conductance from `2` to `8/3` — an exact `4/3x` (`+33.3%`) rebound stiffening!
   * `qTetrahedron_hinge_frob_stokes_bound`: for orthogonal matrix transports,
     `(1/4) ‖I - H₁ H₂ᵀ‖_F² ≤ ΔE_hinge = (1/2) (‖I - K_L‖_F² + ‖I - K_R‖_F²)`, giving a strictly
     positive gauge-invariant non-abelian Stokes floor whenever `H₁ ≠ H₂`.

2. **§2 Companion Geometry — Covariant Kron Star–Mesh Tetrahedron-to-Facet Folding (`Δ³ --v₀--> Δ²`):**
   * `tetrahedron_yekutieli_kite_prod`: 3-simplex Yekutieli kite Bianchi identity
     `K₁₂ * K₂₃ * K₃₁ = K_base`, plus non-abelian defect expansion
     `1 - K₁₂ K₂₃ K₃₁ = u₁ + u₂ + u₃ - (u₁ u₂ + u₁ u₃ + u₂ u₃) + u₁ u₂ u₃` and
     `[uᵢ, uⱼ] = [Kᵢ, Kⱼ]` (non-commuting lateral kites force non-trivial base holonomy even when
     abelianized flux `u₁ + u₂ + u₃ = 0`).
   * `kron_yekutieli_tetrahedron_fold_cost` & `kron_apex_frob_stokes_bound`: exact Kron apex
     elimination + parallel frustration with unit-`K₄` harmonic weight `1/4` per base edge (`3/4`
     total) and gauge-invariant Stokes lower bound `(1/12) ‖I - K_base‖_F² ≤ ΔE_apex`.

3. **§3 Hecke Double-Crossing Split, Stiffened Rebound Wall, & Stokes-Driven Restitution:**
   * `hecke_double_crossing_fold_rebound`: `T² = stepTwo q qinv • T + 1`, with zero fold defect at
     `q = 1` and strictly positive `q`-tetrahedron fold amplitude `stepTwo q qinv > 0` for `1 < q`.
   * `stiffened_rebound_force_and_penetration`, `qTetrahedron_hinge_restitution_from_stokes`, and
     `four_regime_collision_classification`: plugs `ΔE_hinge > 0` directly into
     `foldRestitutionSq ΔE_hinge E_cm * E_cm = E_cm - ΔE_hinge`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Core.ElectricalFoldingRebound

open Finset
open scoped Matrix
open MathlibExt.Electrical
open _root_.QStep
open YekutieliIntegration

/-! ## §1. Primary Geometry: $q$-Tetrahedron Hinge-Fold Over an Edge (`Δ_q³ --e₁₂--> Δ_q²`) -/

section HingeFoldYekutieliStokes

/-- **4-Facet Non-Abelian Yekutieli Stokes Hinge Identity (`[Group G]`).**
On a tetrahedron `Δ³ = [v₀, v₁, v₂, v₃]` folded across hinge edge `e₁₂ = (v₁, v₂)` by identifying
`v₀ ↦ v₃` along `U₀₃`, the `v₁`-rooted face holonomies
* `H₁ = holonomy [U₁₂, U₂₀, U₀₁]` (folding facet `[v₁, v₂, v₀]`),
* `H₂ = holonomy [U₁₂, U₂₃, U₃₁]` (target facet `[v₁, v₂, v₃]`),
* `K_L = holonomy [U₀₁⁻¹, U₀₃, U₃₁]` (collapsed left cheek `[v₁, v₀, v₃]`),
* `K_R = holonomy [U₂₀, U₀₃, U₂₃⁻¹]` (collapsed right cheek `[v₂, v₀, v₃]`, whiskered to `v₁` as
  `K_R_v1 = U₁₂ * K_R * U₁₂⁻¹`),
satisfy `H₁ = K_R_v1 * H₂ * K_L⁻¹`, `H₁ * K_L = K_R_v1 * H₂`, and closed clamshell pocket
holonomy `H₁ * H₂⁻¹ = K_R_v1 * H₂ * K_L⁻¹ * H₂⁻¹`. -/
theorem qTetrahedron_hinge_yekutieli_stokes {G : Type*} [Group G]
    (U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : G) :
    let H₁ := holonomy [U₁₂, U₂₀, U₀₁]
    let H₂ := holonomy [U₁₂, U₂₃, U₃₁]
    let K_L := holonomy [U₀₁⁻¹, U₀₃, U₃₁]
    let K_R := holonomy [U₂₀, U₀₃, U₂₃⁻¹]
    let K_R_v1 := U₁₂ * K_R * U₁₂⁻¹
    H₁ = K_R_v1 * H₂ * K_L⁻¹ ∧
    H₁ * K_L = K_R_v1 * H₂ ∧
    H₁ * H₂⁻¹ = K_R_v1 * H₂ * K_L⁻¹ * H₂⁻¹ ∧
    (IsFlatPlaquette K_L ∧ IsFlatPlaquette K_R → H₁ = H₂ ∧ IsFlatPlaquette (H₁ * H₂⁻¹)) := by
  dsimp only
  simp only [holonomy, List.prod_cons, List.prod_nil, mul_one, IsFlatPlaquette]
  refine ⟨by group, by group, by group, ?_⟩
  rintro ⟨hL, hR⟩
  have h12 : U₁₂ * (U₂₀ * U₀₁) = U₁₂ * (U₂₃ * U₃₁) := by
    calc
      U₁₂ * (U₂₀ * U₀₁)
          = (U₁₂ * (U₂₀ * (U₀₃ * U₂₃⁻¹)) * U₁₂⁻¹) * (U₁₂ * (U₂₃ * U₃₁)) *
              (U₀₁⁻¹ * (U₀₃ * U₃₁))⁻¹ := by group
      _ = (U₁₂ * 1 * U₁₂⁻¹) * (U₁₂ * (U₂₃ * U₃₁)) * 1⁻¹ := by rw [hR, hL]
      _ = U₁₂ * (U₂₃ * U₃₁) := by group
  exact ⟨h12, by rw [h12]; group⟩

/-- **Exact ring telescoping of the hinge facet mismatch (`H₁ - H₂`).** -/
theorem qTetrahedron_hinge_defect_split {A : Type*} [Ring A]
    {H₁ H₂ K_L K_L_inv K_R_v1 : A}
    (hH₁ : H₁ = K_R_v1 * H₂ * K_L_inv)
    (hKL : K_L * K_L_inv = 1) :
    H₁ - H₂ = (K_R_v1 - 1) * H₂ * K_L_inv - H₂ * (K_L - 1) * K_L_inv := by
  calc
    H₁ - H₂ = K_R_v1 * H₂ * K_L_inv - H₂ * 1 := by rw [hH₁, mul_one]
    _ = K_R_v1 * H₂ * K_L_inv - H₂ * (K_L * K_L_inv) := by rw [hKL]
    _ = (K_R_v1 - 1) * H₂ * K_L_inv - H₂ * (K_L - 1) * K_L_inv := by
      simp only [sub_mul, mul_sub, one_mul, mul_one, mul_assoc]
      abel

/-- **Division-free covariant hinge-fold energy decomposition (`[CommRing R]`).**
When `ψ₀ = T₀₃ ψ₃` identifies the folding apex `v₀` with `v₃`, the two pairs of wing edges
`{(v₁, v₃), (v₁, v₀)}` and `{(v₂, v₃), (v₂, v₀)}` merge in parallel into `(c₁₃ + c₁₀, c₂₃ + c₂₀)`
plus exact Yekutieli cheek-holonomy residuals `c₁₃ * c₁₀ * B ((1 - K_L) (T₁₃ ψ₃)) (...)` and
`c₂₃ * c₂₀ * B ((1 - K_R) (T₂₃ ψ₃)) (...)`. -/
theorem qTetrahedron_hinge_fold_cost {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (B : M →ₗ[R] M →ₗ[R] R)
    (T₁₃ T₁₀ T₂₃ T₂₀ T₀₃ : M ≃ₗ[R] M)
    (c₁₃ c₁₀ c₂₃ c₂₀ : R) (ψ₁ ψ₂ ψ₃ : M) :
    let ψ₀ := T₀₃ ψ₃
    let K_L : M →ₗ[R] M := T₁₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₁₃.symm.toLinearMap)
    let K_R : M →ₗ[R] M := T₂₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₂₃.symm.toLinearMap)
    ((c₁₃ + c₁₀) *
      (c₁₃ * B (ψ₁ - T₁₃ ψ₃) (ψ₁ - T₁₃ ψ₃) + c₁₀ * B (ψ₁ - T₁₀ ψ₀) (ψ₁ - T₁₀ ψ₀)) =
      B ((c₁₃ + c₁₀) • ψ₁ - (c₁₃ • T₁₃ ψ₃ + c₁₀ • T₁₀ ψ₀))
        ((c₁₃ + c₁₀) • ψ₁ - (c₁₃ • T₁₃ ψ₃ + c₁₀ • T₁₀ ψ₀)) +
        c₁₃ * c₁₀ * B ((LinearMap.id (R := R) (M := M) - K_L) (T₁₃ ψ₃))
          ((LinearMap.id (R := R) (M := M) - K_L) (T₁₃ ψ₃))) ∧
    ((c₂₃ + c₂₀) *
      (c₂₃ * B (ψ₂ - T₂₃ ψ₃) (ψ₂ - T₂₃ ψ₃) + c₂₀ * B (ψ₂ - T₂₀ ψ₀) (ψ₂ - T₂₀ ψ₀)) =
      B ((c₂₃ + c₂₀) • ψ₂ - (c₂₃ • T₂₃ ψ₃ + c₂₀ • T₂₀ ψ₀))
        ((c₂₃ + c₂₀) • ψ₂ - (c₂₃ • T₂₃ ψ₃ + c₂₀ • T₂₀ ψ₀)) +
        c₂₃ * c₂₀ * B ((LinearMap.id (R := R) (M := M) - K_R) (T₂₃ ψ₃))
          ((LinearMap.id (R := R) (M := M) - K_R) (T₂₃ ψ₃))) := by
  dsimp only
  have hL_vec : T₁₃ ψ₃ - T₁₀ (T₀₃ ψ₃) =
      (LinearMap.id (R := R) (M := M) -
        T₁₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₁₃.symm.toLinearMap)) (T₁₃ ψ₃) := by
    simp
  have hR_vec : T₂₃ ψ₃ - T₂₀ (T₀₃ ψ₃) =
      (LinearMap.id (R := R) (M := M) -
        T₂₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₂₃.symm.toLinearMap)) (T₂₃ ψ₃) := by
    simp
  refine ⟨?_, ?_⟩
  · rw [parallel_two_channel_completion_of_squares B c₁₃ c₁₀ ψ₁ (T₁₃ ψ₃) (T₁₀ (T₀₃ ψ₃)), hL_vec]
  · rw [parallel_two_channel_completion_of_squares B c₂₃ c₂₀ ψ₂ (T₂₃ ψ₃) (T₂₀ (T₀₃ ψ₃)), hR_vec]

/-- Unit-conductance complete tetrahedron network `K₄` on `Fin 4` (`v₀ = 0, v₁ = 1, v₂ = 2, v₃ = 3`). -/
def unitK4Net {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    Network (Fin 4) K where
  c x y := if x = y then 0 else 1
  symm x y := by
    by_cases h : x = y
    · subst h; rfl
    · simp [h, Ne.symm h]
  nonneg x y := by split_ifs <;> norm_num

/-- Hinge-fold quotient `Fin 4 → Fin 3` folding `v₀ = 0` over hinge `(v₁ = 1, v₂ = 2)` onto
`v₃ = 3`: sends `1 ↦ 0` (`v₁`), `2 ↦ 1` (`v₂`), and `0, 3 ↦ 2` (`v_*`). -/
def hingeFoldMap : Fin 4 → Fin 3
  | 0 => 2
  | 1 => 0
  | 2 => 1
  | 3 => 2

@[simp] theorem hingeFoldMap_zero : hingeFoldMap 0 = 2 := rfl
@[simp] theorem hingeFoldMap_one : hingeFoldMap 1 = 0 := rfl
@[simp] theorem hingeFoldMap_two : hingeFoldMap 2 = 1 := rfl
@[simp] theorem hingeFoldMap_three : hingeFoldMap 3 = 2 := rfl

/-- **Unit-conductance `K₄` hinge-fold single-facet `(1, 2, 2)` merge & `4/3x` rebound stiffening.**
Folding `[v₀, v₁, v₂]` over hinge `(v₁, v₂)` onto `[v₃, v₁, v₂]`:
1. Produces exact single-facet conductances `c(v₁, v₂) = 1` (hinge) and `c(v₁, v_*) = c(v₂, v_*) = 2`
   (both folded wings);
2. Lowers wing effective resistance strictly from `R_eff(K₄; v₁, v₃) = 1/2` to
   `R_eff(Δ_fold²; v₁, v_*) = 3/8`;
3. Raises wing effective conductance strictly from `C_eff = 2` to `C_eff = 8/3` (exact `4/3x`,
   `+33.3%` rebound stiffening), while preserving hinge effective conductance `C_eff(v₁, v₂) = 2`. -/
theorem unitK4_hinge_pleat_conductance_jump {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    let K4 := unitK4Net (K := K)
    let F_fold := K4.pleat hingeFoldMap
    F_fold.c 0 1 = 1 ∧
    F_fold.c 0 2 = 2 ∧
    F_fold.c 1 2 = 2 ∧
    K4.effRes 1 3 = 1 / 2 ∧
    F_fold.effRes 0 2 = 3 / 8 ∧
    K4.effCond 1 3 = 2 ∧
    F_fold.effCond 0 2 = 8 / 3 ∧
    F_fold.effCond 0 1 = 2 ∧
    4 * K4.effCond 1 3 = 3 * F_fold.effCond 0 2 ∧
    K4.effCond 1 3 < F_fold.effCond 0 2 := by
  dsimp only
  have hc01 : ((unitK4Net (K := K)).pleat hingeFoldMap).c 0 1 = 1 := by
    simp [Network.pleat, unitK4Net, Fin.sum_univ_four, Finset.sum_filter]
  have hc02 : ((unitK4Net (K := K)).pleat hingeFoldMap).c 0 2 = 2 := by
    simp [Network.pleat, unitK4Net, Fin.sum_univ_four, Finset.sum_filter]
    ring
  have hc12 : ((unitK4Net (K := K)).pleat hingeFoldMap).c 1 2 = 2 := by
    simp [Network.pleat, unitK4Net, Fin.sum_univ_four, Finset.sum_filter]
    ring
  have hconn4 : (unitK4Net (K := K)).Connected := by
    intro x y
    by_cases hxy : x = y
    · subst hxy; exact Relation.ReflTransGen.refl
    · exact Relation.ReflTransGen.single (by simp [Network.Adj, unitK4Net, hxy])
  have hL4 : (unitK4Net (K := K)).Liouville :=
    (unitK4Net (K := K)).liouville_of_connected hconn4
  have hsurj : Function.Surjective hingeFoldMap := by
    intro u
    fin_cases u
    · exact ⟨1, rfl⟩
    · exact ⟨2, rfl⟩
    · exact ⟨3, rfl⟩
  have hL_fold : ((unitK4Net (K := K)).pleat hingeFoldMap).Liouville :=
    (unitK4Net (K := K)).pleat_liouville hL4 hsurj
  set φ₄ : Fin 4 → K := ![1 / 4, 1 / 2, 1 / 4, 0]
  have hlap₄ : (unitK4Net (K := K)).lap φ₄ = unitSrc 1 3 := by
    funext x
    fin_cases x <;>
      simp [Network.lap, unitK4Net, unitSrc, Fin.sum_univ_four, φ₄] <;>
      ring
  have hR₄ : (unitK4Net (K := K)).effRes 1 3 = 1 / 2 := by
    rw [(unitK4Net (K := K)).effRes_eq hL4 hlap₄]
    simp [φ₄]
  set φ_wing : Fin 3 → K := ![3 / 8, 1 / 8, 0]
  have hlap_wing : ((unitK4Net (K := K)).pleat hingeFoldMap).lap φ_wing =
      unitSrc 0 2 := by
    funext u
    fin_cases u <;>
      simp [Network.lap, Network.pleat, unitK4Net, unitSrc,
        Fin.sum_univ_three, Fin.sum_univ_four, Finset.sum_filter, φ_wing] <;>
      ring
  have hR_wing : ((unitK4Net (K := K)).pleat hingeFoldMap).effRes 0 2 = 3 / 8 := by
    rw [((unitK4Net (K := K)).pleat hingeFoldMap).effRes_eq hL_fold hlap_wing]
    simp [φ_wing]
  set φ_hinge : Fin 3 → K := ![1 / 2, 0, 1 / 4]
  have hlap_hinge : ((unitK4Net (K := K)).pleat hingeFoldMap).lap φ_hinge =
      unitSrc 0 1 := by
    funext u
    fin_cases u <;>
      simp [Network.lap, Network.pleat, unitK4Net, unitSrc,
        Fin.sum_univ_three, Fin.sum_univ_four, Finset.sum_filter, φ_hinge] <;>
      ring
  have hR_hinge : ((unitK4Net (K := K)).pleat hingeFoldMap).effRes 0 1 = 1 / 2 := by
    rw [((unitK4Net (K := K)).pleat hingeFoldMap).effRes_eq hL_fold hlap_hinge]
    simp [φ_hinge]
  have hC₄ : (unitK4Net (K := K)).effCond 1 3 = 2 := by
    unfold Network.effCond; rw [hR₄]; norm_num
  have hC_wing : ((unitK4Net (K := K)).pleat hingeFoldMap).effCond 0 2 = 8 / 3 := by
    unfold Network.effCond; rw [hR_wing]; norm_num
  have hC_hinge : ((unitK4Net (K := K)).pleat hingeFoldMap).effCond 0 1 = 2 := by
    unfold Network.effCond; rw [hR_hinge]; norm_num
  refine ⟨hc01, hc02, hc12, hR₄, hR_wing, hC₄, hC_wing, hC_hinge, ?_, ?_⟩
  · rw [hC₄, hC_wing]; norm_num
  · rw [hC₄, hC_wing]; norm_num

/-- Map shorting the hinge crease `{v₁ = 1, v₂ = 2}` into terminal `0` while keeping `v₀ = 0 ↦ 1`
and `v₃ = 3 ↦ 2` distinct (normal-to-hinge head-on clamshell geometry). -/
def shortHingeCrease : Fin 4 → Fin 3
  | 0 => 1
  | 1 => 0
  | 2 => 0
  | 3 => 2

@[simp] theorem shortHingeCrease_zero : shortHingeCrease 0 = 1 := rfl
@[simp] theorem shortHingeCrease_one : shortHingeCrease 1 = 0 := rfl
@[simp] theorem shortHingeCrease_two : shortHingeCrease 2 = 0 := rfl
@[simp] theorem shortHingeCrease_three : shortHingeCrease 3 = 2 := rfl

/-- Spine-folding map `Fin 3 → Fin 2` identifying `v₀` (`1`) with `v₃` (`2`) after shorting the hinge. -/
def foldSpinePerp : Fin 3 → Fin 2
  | 0 => 0
  | 1 => 1
  | 2 => 1

@[simp] theorem foldSpinePerp_zero : foldSpinePerp 0 = 0 := rfl
@[simp] theorem foldSpinePerp_one : foldSpinePerp 1 = 1 := rfl
@[simp] theorem foldSpinePerp_two : foldSpinePerp 2 = 1 := rfl

/-- **Full 3-Axis Directional Stiffening Anisotropy Tensor on Unit `K₄ → [1, 2, 2]`.**
1. **Normal to hinge (`{v₁, v₂} ↔ v_*`, head-on clamshell):** `C_unfold_perp = 8/3`, `C_fold_perp = 4`,
   giving exact stiffening `S_perp = 3/2` (`2 * C_fold_perp = 3 * C_unfold_perp`, `+50%` stiffer);
2. **Oblique single-wing (`v₁ ↔ v_*`):** `C_unfold = 2`, `C_fold = 8/3`, giving `S_wing = 4/3` (`+33.3%`);
3. **Parallel to hinge crease (`v₁ ↔ v₂`):** `C_unfold_par = 2`, `C_fold_par = 2`, giving `S_par = 1`. -/
theorem unitK4_hinge_anisotropy_tensor {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    let K4 := unitK4Net (K := K)
    let K4_perp := K4.pleat shortHingeCrease
    let F_perp := K4_perp.pleat foldSpinePerp
    K4_perp.effCond 0 2 = 8 / 3 ∧
    F_perp.effCond 0 1 = 4 ∧
    2 * F_perp.effCond 0 1 = 3 * K4_perp.effCond 0 2 ∧
    F_perp.effCond 0 1 / K4_perp.effCond 0 2 = 3 / 2 ∧
    K4.effCond 1 2 = 2 ∧
    (K4.pleat hingeFoldMap).effCond 0 1 = 2 := by
  dsimp only
  have hconn4 : (unitK4Net (K := K)).Connected := by
    intro x y
    by_cases hxy : x = y
    · subst hxy; exact Relation.ReflTransGen.refl
    · exact Relation.ReflTransGen.single (by simp [Network.Adj, unitK4Net, hxy])
  have hL4 : (unitK4Net (K := K)).Liouville :=
    (unitK4Net (K := K)).liouville_of_connected hconn4
  have hsurj_crease : Function.Surjective shortHingeCrease := by
    intro u; fin_cases u
    · exact ⟨1, rfl⟩
    · exact ⟨0, rfl⟩
    · exact ⟨3, rfl⟩
  have hsurj_spine : Function.Surjective foldSpinePerp := by
    intro u; fin_cases u
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
  have hL_perp : ((unitK4Net (K := K)).pleat shortHingeCrease).Liouville :=
    (unitK4Net (K := K)).pleat_liouville hL4 hsurj_crease
  have hL_fperp : (((unitK4Net (K := K)).pleat shortHingeCrease).pleat foldSpinePerp).Liouville :=
    ((unitK4Net (K := K)).pleat shortHingeCrease).pleat_liouville hL_perp hsurj_spine
  set φ_pu : Fin 3 → K := ![3 / 8, 1 / 4, 0]
  have hlap_pu : ((unitK4Net (K := K)).pleat shortHingeCrease).lap φ_pu = unitSrc 0 2 := by
    funext u; fin_cases u <;>
      simp [Network.lap, Network.pleat, unitK4Net, unitSrc,
        Fin.sum_univ_three, Fin.sum_univ_four, Finset.sum_filter, φ_pu] <;> ring
  have hR_pu : ((unitK4Net (K := K)).pleat shortHingeCrease).effRes 0 2 = 3 / 8 := by
    rw [((unitK4Net (K := K)).pleat shortHingeCrease).effRes_eq hL_perp hlap_pu]; simp [φ_pu]
  have hC_pu : ((unitK4Net (K := K)).pleat shortHingeCrease).effCond 0 2 = 8 / 3 := by
    unfold Network.effCond; rw [hR_pu]; norm_num
  set φ_pf : Fin 2 → K := ![1 / 4, 0]
  have hlap_pf : (((unitK4Net (K := K)).pleat shortHingeCrease).pleat foldSpinePerp).lap φ_pf =
      unitSrc 0 1 := by
    funext u; fin_cases u <;>
      simp [Network.lap, Network.pleat, unitK4Net,
        unitSrc, Fin.sum_univ_two, Fin.sum_univ_three, Fin.sum_univ_four,
        Finset.sum_filter, φ_pf] <;> ring
  have hR_pf : (((unitK4Net (K := K)).pleat shortHingeCrease).pleat foldSpinePerp).effRes 0 1 =
      1 / 4 := by
    rw [(((unitK4Net (K := K)).pleat shortHingeCrease).pleat foldSpinePerp).effRes_eq hL_fperp
      hlap_pf]; simp [φ_pf]
  have hC_pf : (((unitK4Net (K := K)).pleat shortHingeCrease).pleat foldSpinePerp).effCond 0 1 =
      4 := by
    unfold Network.effCond; rw [hR_pf]; norm_num
  set φ_par : Fin 4 → K := ![1 / 4, 1 / 2, 0, 1 / 4]
  have hlap_par : (unitK4Net (K := K)).lap φ_par = unitSrc 1 2 := by
    funext x; fin_cases x <;>
      simp [Network.lap, unitK4Net, unitSrc, Fin.sum_univ_four, φ_par] <;> try ring
  have hC_par : (unitK4Net (K := K)).effCond 1 2 = 2 := by
    unfold Network.effCond
    rw [(unitK4Net (K := K)).effRes_eq hL4 hlap_par]
    simp only [φ_par, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons,
      sub_zero]
    norm_num
  have hwing := unitK4_hinge_pleat_conductance_jump (K := K)
  refine ⟨hC_pu, hC_pf, by rw [hC_pu, hC_pf]; norm_num, by rw [hC_pu, hC_pf]; norm_num,
    hC_par, hwing.2.2.2.2.2.2.2.1⟩

private lemma qinv_pos_of_mul_eq_one {K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qinv : K} (hq : q * qinv = 1) (hq_pos : 0 < q) : 0 < qinv := by
  by_contra hle
  push_neg at hle
  have hmul : q * qinv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
  linarith [zero_lt_one (α := K)]

private lemma unitSrc_apply_val {n : ℕ} {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K] (s t x : Fin n) :
    unitSrc (K := K) s t x =
      (if x.val = s.val then 1 else 0) - (if x.val = t.val then 1 else 0) := by
  simp only [unitSrc, Fin.ext_iff]

/-- Chiral `q`-weighted tetrahedron network (`c₁₂ = c₀₃ = 1`, `c₁₃ = c₂₀ = q`, `c₁₀ = c₂₃ = q⁻¹`). -/
def chiralQTetNet {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qinv : K) (hq : 0 ≤ q) (hqinv : 0 ≤ qinv) : Network (Fin 4) K where
  c x y :=
    match x.val, y.val with
    | 0, 1 | 1, 0 => qinv
    | 0, 2 | 2, 0 => q
    | 0, 3 | 3, 0 => 1
    | 1, 2 | 2, 1 => 1
    | 1, 3 | 3, 1 => q
    | 2, 3 | 3, 2 => qinv
    | _, _ => 0
  symm x y := by fin_cases x <;> fin_cases y <;> rfl
  nonneg x y := by
    fin_cases x <;> fin_cases y <;>
      first | exact le_rfl | exact zero_le_one | exact hq | exact hqinv

/-- **Exact Chiral `q`-Tetrahedron Folded Conductances (`[1, [2]_q, [2]_q]`) & Normal Stiffening
`S_perp(q) = 2(1 + [2]_q)/(2 + [2]_q) > 3/2`.** -/
theorem chiral_qTetrahedron_stiffening_closed_forms {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qinv : K} (hq : q * qinv = 1) (hq1 : 1 < q) :
    let hq_pos := lt_trans zero_lt_one hq1
    let hqinv_pos := qinv_pos_of_mul_eq_one hq hq_pos
    let Q4 := chiralQTetNet q qinv (le_of_lt hq_pos) (le_of_lt hqinv_pos)
    let two_q := qIntSym q qinv 2
    let F_wing := Q4.pleat hingeFoldMap
    let Q4_perp := Q4.pleat shortHingeCrease
    let F_perp := Q4_perp.pleat foldSpinePerp
    F_wing.c 0 1 = 1 ∧
    F_wing.c 0 2 = two_q ∧
    F_wing.c 1 2 = two_q ∧
    F_wing.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) ∧
    Q4_perp.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) ∧
    F_perp.effCond 0 1 = 2 * two_q ∧
    F_perp.effCond 0 1 / Q4_perp.effCond 0 2 = 2 * (1 + two_q) / (2 + two_q) ∧
    (3 / 2 : K) < F_perp.effCond 0 1 / Q4_perp.effCond 0 2 := by
  dsimp only
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqinv_pos : 0 < qinv := qinv_pos_of_mul_eq_one hq hq_pos
  set Q4 := chiralQTetNet q qinv (le_of_lt hq_pos) (le_of_lt hqinv_pos)
  set two_q := qIntSym q qinv 2
  have htwo_eq : two_q = q + qinv := qIntSym_two q qinv
  have htwo_gt_two : 2 < two_q := by
    have hdiff : two_q - 2 = (q - 1) ^ 2 * qinv := by
      rw [htwo_eq]
      linear_combination (2 - q) * hq
    have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (sub_pos.2 hq1)
    linarith [mul_pos hsq hqinv_pos]
  have htwo_pos : 0 < two_q := lt_trans two_pos htwo_gt_two
  have h1_pos : 0 < 1 + two_q := by linarith
  have h2_pos : 0 < 2 + two_q := by linarith
  have htwo_ne : two_q ≠ 0 := ne_of_gt htwo_pos
  have h1_ne : 1 + two_q ≠ 0 := ne_of_gt h1_pos
  have h2_ne : 2 + two_q ≠ 0 := ne_of_gt h2_pos
  set F_wing := Q4.pleat hingeFoldMap
  set Q4_perp := Q4.pleat shortHingeCrease
  set F_perp := Q4_perp.pleat foldSpinePerp
  have hc01 : F_wing.c 0 1 = 1 := by
    simp [F_wing, Network.pleat, Q4, chiralQTetNet, Fin.sum_univ_four, Finset.sum_filter]
  have hc02 : F_wing.c 0 2 = two_q := by
    simp [F_wing, Network.pleat, Q4, chiralQTetNet, Fin.sum_univ_four, Finset.sum_filter,
      htwo_eq]; ring
  have hc12 : F_wing.c 1 2 = two_q := by
    simp [F_wing, Network.pleat, Q4, chiralQTetNet, Fin.sum_univ_four, Finset.sum_filter,
      htwo_eq]
  have hc10 : F_wing.c 1 0 = 1 := by rw [F_wing.symm, hc01]
  have hc20 : F_wing.c 2 0 = two_q := by rw [F_wing.symm, hc02]
  have hc21 : F_wing.c 2 1 = two_q := by rw [F_wing.symm, hc12]
  have hqp01 : Q4_perp.c 0 1 = two_q := by
    simp [Q4_perp, Network.pleat, Q4, chiralQTetNet, Fin.sum_univ_four,
      Finset.sum_filter, htwo_eq]; ring
  have hqp02 : Q4_perp.c 0 2 = two_q := by
    simp [Q4_perp, Network.pleat, Q4, chiralQTetNet, Fin.sum_univ_four,
      Finset.sum_filter, htwo_eq]
  have hqp12 : Q4_perp.c 1 2 = 1 := by
    simp [Q4_perp, Network.pleat, Q4, chiralQTetNet, Fin.sum_univ_four,
      Finset.sum_filter]
  have hqp10 : Q4_perp.c 1 0 = two_q := by rw [Q4_perp.symm, hqp01]
  have hqp20 : Q4_perp.c 2 0 = two_q := by rw [Q4_perp.symm, hqp02]
  have hqp21 : Q4_perp.c 2 1 = 1 := by rw [Q4_perp.symm, hqp12]
  have hfp01 : F_perp.c 0 1 = 2 * two_q := by
    simp [F_perp, Network.pleat, Fin.sum_univ_three, Finset.sum_filter,
      hqp01, hqp02]; ring
  have hfp10 : F_perp.c 1 0 = 2 * two_q := by rw [F_perp.symm, hfp01]
  have hconnQ : Q4.Connected := by
    intro x y
    by_cases hxy : x = y
    · subst hxy; exact Relation.ReflTransGen.refl
    · refine Relation.ReflTransGen.single ?_
      fin_cases x <;> fin_cases y <;>
        (try exact absurd rfl hxy) <;>
        (simp only [Network.Adj, Q4, chiralQTetNet];
         first | exact zero_lt_one | exact hq_pos | exact hqinv_pos)
  have hLQ : Q4.Liouville := Q4.liouville_of_connected hconnQ
  have hsurj_h : Function.Surjective hingeFoldMap := by
    intro u; fin_cases u; exact ⟨1, rfl⟩; exact ⟨2, rfl⟩; exact ⟨3, rfl⟩
  have hsurj_c : Function.Surjective shortHingeCrease := by
    intro u; fin_cases u; exact ⟨1, rfl⟩; exact ⟨0, rfl⟩; exact ⟨3, rfl⟩
  have hsurj_s : Function.Surjective foldSpinePerp := by
    intro u; fin_cases u; exact ⟨0, rfl⟩; exact ⟨1, rfl⟩
  have hL_fw : F_wing.Liouville := Q4.pleat_liouville hLQ hsurj_h
  have hL_qp : Q4_perp.Liouville := Q4.pleat_liouville hLQ hsurj_c
  have hL_fp : F_perp.Liouville := Q4_perp.pleat_liouville hL_qp hsurj_s
  set φ_fw : Fin 3 → K := fun u =>
    if u.val = 0 then (1 + two_q) / (two_q * (2 + two_q))
    else if u.val = 1 then 1 / (two_q * (2 + two_q))
    else 0
  have hlap_fw : F_wing.lap φ_fw = unitSrc 0 2 := by
    funext u
    rw [unitSrc_apply_val]
    fin_cases u <;>
      · simp [Network.lap, Fin.sum_univ_three, hc01, hc02, hc10, hc12, hc20, hc21, φ_fw]
        field_simp [htwo_ne, h2_ne]
        ring
  have hC_fw : F_wing.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) := by
    unfold Network.effCond
    rw [F_wing.effRes_eq hL_fw hlap_fw]
    simp [φ_fw]
  set φ_qp : Fin 3 → K := fun u =>
    if u.val = 0 then (1 + two_q) / (two_q * (2 + two_q))
    else if u.val = 1 then 1 / (2 + two_q)
    else 0
  have hlap_qp : Q4_perp.lap φ_qp = unitSrc 0 2 := by
    funext u
    rw [unitSrc_apply_val]
    fin_cases u <;>
      · simp [Network.lap, Fin.sum_univ_three, hqp01, hqp02, hqp10, hqp12, hqp20, hqp21, φ_qp]
        field_simp [htwo_ne, h2_ne]
        ring
  have hC_qp : Q4_perp.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) := by
    unfold Network.effCond
    rw [Q4_perp.effRes_eq hL_qp hlap_qp]
    simp [φ_qp]
  set φ_fp : Fin 2 → K := fun u => if u.val = 0 then 1 / (2 * two_q) else 0
  have hlap_fp : F_perp.lap φ_fp = unitSrc 0 1 := by
    funext u
    rw [unitSrc_apply_val]
    fin_cases u <;>
      · simp [Network.lap, Fin.sum_univ_two, hfp01, hfp10, φ_fp]
        field_simp [htwo_ne]
  have hC_fp : F_perp.effCond 0 1 = 2 * two_q := by
    unfold Network.effCond
    rw [F_perp.effRes_eq hL_fp hlap_fp]
    simp [φ_fp]
  have hratio : F_perp.effCond 0 1 / Q4_perp.effCond 0 2 = 2 * (1 + two_q) / (2 + two_q) := by
    rw [hC_fp, hC_qp]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (2*(2 + two_q)⁻¹*(two_q*two_q⁻¹ - 1)) * htwo_eq + (2*(2 + two_q)⁻¹*(q
        + qinv + 1)) * (mul_inv_cancel₀ htwo_ne)
  refine ⟨hc01, hc02, hc12, hC_fw, hC_qp, hC_fp, hratio, ?_⟩
  rw [hratio, lt_div_iff₀ h2_pos]
  linarith

end HingeFoldYekutieliStokes

/-! ## §1b. Matrix Frobenius Norm & Gauge-Invariant Non-Abelian Stokes Lower Bounds -/

section MatrixFrobeniusStokesBounds

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Squared Frobenius norm `∑_{i, j} (X i j)²` over any `[CommRing R]`. -/
def frobNormSq {R : Type*} [CommRing R] (X : Matrix n n R) : R :=
  ∑ i : n, ∑ j : n, (X i j) ^ 2

/-- Symmetric Frobenius `R`-bilinear pairing `⟨X, Y⟩_F = ∑_{i, j} X i j * Y i j`. -/
def frobBilin {R : Type*} [CommRing R] : Matrix n n R →ₗ[R] Matrix n n R →ₗ[R] R where
  toFun X :=
    { toFun := fun Y => ∑ i : n, ∑ j : n, X i j * Y i j
      map_add' := fun Y₁ Y₂ => by
        simp only [Matrix.add_apply, mul_add, Finset.sum_add_distrib]
      map_smul' := fun r Y => by
        simp only [Matrix.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring }
  map_add' X₁ X₂ := by
    ext Y
    simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply, Matrix.add_apply,
      add_mul, Finset.sum_add_distrib]
  map_smul' r X := by
    ext Y
    simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, Matrix.smul_apply,
      smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem frobBilin_self_eq_frobNormSq {R : Type*} [CommRing R] (X : Matrix n n R) :
    frobBilin X X = frobNormSq X := by
  simp [frobBilin, frobNormSq, sq]

theorem frobNormSq_eq_trace_transpose_mul {R : Type*} [CommRing R] (X : Matrix n n R) :
    frobNormSq X = Matrix.trace (Xᵀ * X) := by
  unfold frobNormSq Matrix.trace
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp [Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply, sq]

theorem frobNormSq_eq_trace_mul_transpose {R : Type*} [CommRing R] (X : Matrix n n R) :
    frobNormSq X = Matrix.trace (X * Xᵀ) := by
  unfold frobNormSq Matrix.trace
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply, sq]

/-- Left multiplication by an orthogonal transport (`Uᵀ * U = 1`) preserves `frobNormSq`. -/
theorem frobNormSq_mul_left_orth {R : Type*} [CommRing R] {U : Matrix n n R}
    (hU : Uᵀ * U = 1) (X : Matrix n n R) :
    frobNormSq (U * X) = frobNormSq X := by
  rw [frobNormSq_eq_trace_transpose_mul, Matrix.transpose_mul, ← Matrix.mul_assoc,
    Matrix.mul_assoc Xᵀ Uᵀ U, hU, Matrix.mul_one, ← frobNormSq_eq_trace_transpose_mul]

/-- Right multiplication by an orthogonal transport (`U * Uᵀ = 1`) preserves `frobNormSq`. -/
theorem frobNormSq_mul_right_orth {R : Type*} [CommRing R] {U : Matrix n n R}
    (hU : U * Uᵀ = 1) (X : Matrix n n R) :
    frobNormSq (X * U) = frobNormSq X := by
  rw [frobNormSq_eq_trace_mul_transpose, Matrix.transpose_mul, Matrix.mul_assoc,
    ← Matrix.mul_assoc U Uᵀ Xᵀ, hU, one_mul, ← frobNormSq_eq_trace_mul_transpose]

theorem frobNormSq_neg {R : Type*} [CommRing R] (X : Matrix n n R) :
    frobNormSq (-X) = frobNormSq X := by
  unfold frobNormSq
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  simp [sq]

theorem frobNormSq_sub_comm {R : Type*} [CommRing R] (X Y : Matrix n n R) :
    frobNormSq (X - Y) = frobNormSq (Y - X) := by
  have h : X - Y = -(Y - X) := by abel
  rw [h, frobNormSq_neg]

theorem frobNormSq_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X : Matrix n n R) : 0 ≤ frobNormSq X :=
  Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg (X i j)

theorem frobNormSq_pos_of_ne {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {X Y : Matrix n n R} (hne : X ≠ Y) : 0 < frobNormSq (X - Y) := by
  refine lt_of_le_of_ne (frobNormSq_nonneg (X - Y)) fun hzero => hne ?_
  have hzero' : ∑ i : n, ∑ j : n, (X i j - Y i j) ^ 2 = 0 := hzero.symm
  have hrow : ∀ i ∈ (univ : Finset n), 0 ≤ ∑ j : n, (X i j - Y i j) ^ 2 :=
    fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _
  ext i j
  have hi := (Finset.sum_eq_zero_iff_of_nonneg hrow).1 hzero' i (mem_univ i)
  have hj := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (X i j - Y i j))).1 hi j
    (mem_univ j)
  have hsub : X i j - Y i j = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hj
  exact sub_eq_zero.1 hsub

theorem frobNormSq_add_two_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X Y : Matrix n n R) :
    frobNormSq (X + Y) ≤ 2 * (frobNormSq X + frobNormSq Y) := by
  have h := (psd_two_term_sum_sq_le (frobBilin (n := n) (R := R))
    (fun A B => by
      simp only [frobBilin, LinearMap.coe_mk, AddHom.coe_mk]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => mul_comm _ _)
    (fun A => by rw [frobBilin_self_eq_frobNormSq]; exact frobNormSq_nonneg A) X Y).2
  simpa only [frobBilin_self_eq_frobNormSq] using h

theorem frobNormSq_add_three_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X Y Z : Matrix n n R) :
    frobNormSq (X + Y + Z) ≤ 3 * (frobNormSq X + frobNormSq Y + frobNormSq Z) := by
  have h := (psd_three_term_sum_sq_le (frobBilin (n := n) (R := R))
    (fun A B => by
      simp only [frobBilin, LinearMap.coe_mk, AddHom.coe_mk]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => mul_comm _ _)
    (fun A => by rw [frobBilin_self_eq_frobNormSq]; exact frobNormSq_nonneg A) X Y Z).2
  simpa only [frobBilin_self_eq_frobNormSq] using h

/-- Predicate that a matrix `U` is two-sided orthogonal (`Uᵀ * U = 1 ∧ U * Uᵀ = 1`). -/
def IsOrthMatrix {R : Type*} [CommRing R] (U : Matrix n n R) : Prop :=
  Uᵀ * U = 1 ∧ U * Uᵀ = 1

theorem isOrthMatrix_mul {R : Type*} [CommRing R] {U V : Matrix n n R}
    (hU : IsOrthMatrix U) (hV : IsOrthMatrix V) : IsOrthMatrix (U * V) := by
  refine ⟨?_, ?_⟩
  · rw [Matrix.transpose_mul, ← Matrix.mul_assoc, Matrix.mul_assoc Vᵀ Uᵀ U, hU.1,
      Matrix.mul_one, hV.1]
  · rw [Matrix.transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc V Vᵀ Uᵀ, hV.2,
      one_mul, hU.2]

theorem isOrthMatrix_transpose {R : Type*} [CommRing R] {U : Matrix n n R}
    (hU : IsOrthMatrix U) : IsOrthMatrix Uᵀ :=
  ⟨by simpa using hU.2, by simpa using hU.1⟩

/-- Unit-conductance `K₄` hinge-fold Frobenius energy
`ΔE_hinge = (1/2) (‖I - K_L‖_F² + ‖I - K_R‖_F²)`. -/
def hingeFoldEnergy {K : Type*} [Field K] (K_L K_R : Matrix n n K) : K :=
  (1 / 2 : K) * (frobNormSq (1 - K_L) + frobNormSq (1 - K_R))

/-- **Gauge-Invariant Non-Abelian Stokes Lower Bound for the Hinge Fold (`Δ_q³ --e₁₂--> Δ_q²`).**
For any orthogonal edge transports, `frobNormSq (1 - H₁ * H₂ᵀ) ≤ 2 (‖1 - K_L‖_F² + ‖1 - K_R‖_F²)`,
so `(1/4) ‖1 - H₁ * H₂ᵀ‖_F² ≤ hingeFoldEnergy K_L K_R`, which is strictly positive whenever
`H₁ ≠ H₂` regardless of the spine transport `U₀₃`! -/
theorem qTetrahedron_hinge_frob_stokes_bound {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : Matrix n n K}
    (h₁₂ : IsOrthMatrix U₁₂) (_h₂₀ : IsOrthMatrix U₂₀) (h₀₁ : IsOrthMatrix U₀₁)
    (h₂₃ : IsOrthMatrix U₂₃) (h₃₁ : IsOrthMatrix U₃₁) (h₀₃ : IsOrthMatrix U₀₃) :
    let H₁ := U₁₂ * U₂₀ * U₀₁
    let H₂ := U₁₂ * U₂₃ * U₃₁
    let K_L := U₀₁ᵀ * U₀₃ * U₃₁
    let K_R := U₂₀ * U₀₃ * U₂₃ᵀ
    frobNormSq (1 - H₁ * H₂ᵀ) ≤ 2 * (frobNormSq (1 - K_L) + frobNormSq (1 - K_R)) ∧
    (1 / 4 : K) * frobNormSq (1 - H₁ * H₂ᵀ) ≤ hingeFoldEnergy K_L K_R ∧
    (H₁ ≠ H₂ → 0 < hingeFoldEnergy K_L K_R) := by
  dsimp only
  set H₁ := U₁₂ * U₂₀ * U₀₁
  set H₂ := U₁₂ * U₂₃ * U₃₁
  set K_L := U₀₁ᵀ * U₀₃ * U₃₁
  set K_R := U₂₀ * U₀₃ * U₂₃ᵀ
  set K_R_v1 := U₁₂ * K_R * U₁₂ᵀ
  have hH₂_orth : IsOrthMatrix H₂ := isOrthMatrix_mul (isOrthMatrix_mul h₁₂ h₂₃) h₃₁
  have hKL_orth : IsOrthMatrix K_L :=
    isOrthMatrix_mul (isOrthMatrix_mul (isOrthMatrix_transpose h₀₁) h₀₃) h₃₁
  have hH₁_eq : H₁ = K_R_v1 * H₂ * K_Lᵀ := by
    dsimp only [H₁, H₂, K_L, K_R, K_R_v1]
    simp only [Matrix.transpose_mul, Matrix.transpose_transpose]
    calc
      U₁₂ * U₂₀ * U₀₁
          = U₁₂ * U₂₀ * (U₀₃ * U₀₃ᵀ) * (U₀₁ * U₀₁ᵀ) * U₀₁ := by
            rw [h₀₃.2, h₀₁.2]; simp [Matrix.mul_assoc]
      _ = U₁₂ * U₂₀ * U₀₃ * (U₂₃ᵀ * U₂₃) * (U₃₁ * U₃₁ᵀ) * U₀₃ᵀ * U₀₁ := by
            rw [h₂₃.1, h₃₁.2]
            simp only [Matrix.mul_one, Matrix.mul_assoc]
            rw [h₀₁.1, Matrix.mul_one]
      _ = U₁₂ * (U₂₀ * U₀₃ * U₂₃ᵀ) * (U₁₂ᵀ * U₁₂) * (U₂₃ * U₃₁) * (U₃₁ᵀ * (U₀₃ᵀ * U₀₁)) := by
            rw [h₁₂.1]
            simp [Matrix.mul_assoc]
      _ = (U₁₂ * (U₂₀ * U₀₃ * U₂₃ᵀ) * U₁₂ᵀ) * (U₁₂ * U₂₃ * U₃₁) * (U₃₁ᵀ * (U₀₃ᵀ * U₀₁)) := by
            simp [Matrix.mul_assoc]
  have hsplit : H₁ - H₂ = (K_R_v1 - 1) * (H₂ * K_Lᵀ) + (-(H₂ * (K_L - 1) * K_Lᵀ)) := by
    have hs := qTetrahedron_hinge_defect_split hH₁_eq hKL_orth.2
    calc
      H₁ - H₂ = (K_R_v1 - 1) * H₂ * K_Lᵀ - H₂ * (K_L - 1) * K_Lᵀ := hs
      _ = (K_R_v1 - 1) * (H₂ * K_Lᵀ) + (-(H₂ * (K_L - 1) * K_Lᵀ)) := by
        simp [Matrix.mul_assoc, sub_eq_add_neg]
  have hclamshell : frobNormSq (1 - H₁ * H₂ᵀ) = frobNormSq (H₁ - H₂) := by
    have hrew : 1 - H₁ * H₂ᵀ = (H₂ - H₁) * H₂ᵀ := by
      rw [sub_mul, hH₂_orth.2]
    rw [hrew, frobNormSq_mul_right_orth (isOrthMatrix_transpose hH₂_orth).2,
      frobNormSq_sub_comm]
  have hterm1 : frobNormSq ((K_R_v1 - 1) * (H₂ * K_Lᵀ)) = frobNormSq (1 - K_R) := by
    have horth_HK : IsOrthMatrix (H₂ * K_Lᵀ) :=
      isOrthMatrix_mul hH₂_orth (isOrthMatrix_transpose hKL_orth)
    rw [frobNormSq_mul_right_orth horth_HK.2]
    have hconj : K_R_v1 - 1 = U₁₂ * (K_R - 1) * U₁₂ᵀ := by
      dsimp only [K_R_v1]
      rw [mul_sub, sub_mul, mul_one, h₁₂.2]
    rw [hconj, frobNormSq_mul_right_orth (isOrthMatrix_transpose h₁₂).2,
      frobNormSq_mul_left_orth h₁₂.1, frobNormSq_sub_comm]
  have hterm2 : frobNormSq (-(H₂ * (K_L - 1) * K_Lᵀ)) = frobNormSq (1 - K_L) := by
    rw [frobNormSq_neg, frobNormSq_mul_right_orth (isOrthMatrix_transpose hKL_orth).2,
      frobNormSq_mul_left_orth hH₂_orth.1, frobNormSq_sub_comm]
  have hbound : frobNormSq (1 - H₁ * H₂ᵀ) ≤
      2 * (frobNormSq (1 - K_L) + frobNormSq (1 - K_R)) := by
    rw [hclamshell, hsplit]
    have h2 := frobNormSq_add_two_le ((K_R_v1 - 1) * (H₂ * K_Lᵀ)) (-(H₂ * (K_L - 1) * K_Lᵀ))
    rw [hterm1, hterm2] at h2
    linarith
  have hbound_energy : (1 / 4 : K) * frobNormSq (1 - H₁ * H₂ᵀ) ≤ hingeFoldEnergy K_L K_R := by
    unfold hingeFoldEnergy
    linarith
  refine ⟨hbound, hbound_energy, fun hne => ?_⟩
  have hpos_diff : 0 < frobNormSq (H₁ - H₂) := frobNormSq_pos_of_ne hne
  rw [← hclamshell] at hpos_diff
  linarith

end MatrixFrobeniusStokesBounds

/-! ## §2. Companion Geometry: Covariant Kron Apex Star–Mesh Folding (`Δ³ --v₀--> Δ²`) -/

section KronApexYekutieliStokes

/-- **3-Simplex Yekutieli Kite Bianchi Identity (`[Group G]`).**
On a tetrahedron `Δ³ = [v₀, v₁, v₂, v₃]` with apex spoke transports `g₁, g₂, g₃` (`vᵢ → v₀`) and
base-facet transports `b₁₂, b₂₃, b₃₁`, the three `v₀`-rooted lateral kite holonomies
`K₁₂ = g₁ b₁₂ g₂⁻¹`, `K₂₃ = g₂ b₂₃ g₃⁻¹`, `K₃₁ = g₃ b₃₁ g₁⁻¹` multiply in cyclic surface order to
the `v₀`-whiskered base holonomy `K_base = g₁ (b₁₂ b₂₃ b₃₁) g₁⁻¹`. -/
theorem tetrahedron_yekutieli_kite_prod {G : Type*} [Group G]
    (g₁ g₂ g₃ b₁₂ b₂₃ b₃₁ : G) :
    let K₁₂ := holonomy [g₁, b₁₂, g₂⁻¹]
    let K₂₃ := holonomy [g₂, b₂₃, g₃⁻¹]
    let K₃₁ := holonomy [g₃, b₃₁, g₁⁻¹]
    let K_base := g₁ * holonomy [b₁₂, b₂₃, b₃₁] * g₁⁻¹
    K₁₂ * K₂₃ * K₃₁ = K_base := by
  dsimp only
  simp only [holonomy, List.prod_cons, List.prod_nil, mul_one]
  group

/-- **Non-abelian kite defect expansion & commutator identity (`[Ring A]`).**
Setting `u₁ = 1 - K₁`, `u₂ = 1 - K₂`, `u₃ = 1 - K₃`, the 3-kite product defect expands exactly
with quadratic and cubic cross terms and `[uᵢ, uⱼ] = [Kᵢ, Kⱼ]` — proving that non-commuting
lateral kites generate non-trivial base curvature even when the abelianized flux `u₁ + u₂ + u₃`
vanishes! -/
theorem yekutieli_kite_ring_telescoping {A : Type*} [Ring A] (K₁ K₂ K₃ : A) :
    let u₁ := 1 - K₁
    let u₂ := 1 - K₂
    let u₃ := 1 - K₃
    1 - K₁ * K₂ * K₃ =
      u₁ + u₂ + u₃ - (u₁ * u₂ + u₁ * u₃ + u₂ * u₃) + u₁ * u₂ * u₃ ∧
    1 - K₁ * K₂ * K₃ = (1 - K₁) + K₁ * (1 - K₂) + K₁ * K₂ * (1 - K₃) ∧
    u₁ * u₂ - u₂ * u₁ = K₁ * K₂ - K₂ * K₁ := by
  dsimp only
  have h1 : 1 - K₁ * K₂ * K₃ = (1 - K₁) + K₁ * (1 - K₂) + K₁ * K₂ * (1 - K₃) := by
    simp only [mul_sub, mul_one]
    abel
  have h2 : (1 - K₁) + (1 - K₂) + (1 - K₃) -
      ((1 - K₁) * (1 - K₂) + (1 - K₁) * (1 - K₃) + (1 - K₂) * (1 - K₃)) +
      (1 - K₁) * (1 - K₂) * (1 - K₃) = 1 - K₁ * K₂ * K₃ := by
    simp only [sub_mul, mul_sub, one_mul, mul_one, mul_assoc]
    abel
  have h3 : (1 - K₁) * (1 - K₂) - (1 - K₂) * (1 - K₁) = K₁ * K₂ - K₂ * K₁ := by
    simp only [sub_mul, mul_sub, one_mul, mul_one]
    abel
  exact ⟨h2.symm, h1, h3⟩

/-- **Covariant Kron Star–Mesh Tetrahedron-to-Facet Folding Cost (`[CommRing R]`).**
1. Eliminating apex `v₀` via Lagrange star completion leaves induced tent differences
   `U₀ᵢ ψᵢ - U₀ⱼ ψⱼ`;
2. Merging each direct base edge `(cᵢⱼ, Bᵢⱼ)` with its induced tent channel `(βᵢⱼ, U₀ᵢ⁻¹ U₀ⱼ)`
   yields frustration defect `cᵢⱼ * βᵢⱼ * B ((Bᵢⱼ - U₀ᵢ⁻¹ U₀ⱼ) ψⱼ) (...)`;
3. When `U₀ᵢ` preserves `B`, `B ((Bᵢⱼ - U₀ᵢ⁻¹ U₀ⱼ) y) (...) = B ((Kᵢⱼ - 1) (U₀ⱼ y)) (...)` where
   `Kᵢⱼ = U₀ᵢ ∘ Bᵢⱼ ∘ U₀ⱼ⁻¹` is the Yekutieli lateral kite holonomy;
4. On unit-conductance `K₄` (`cᵢⱼ = 1`, `βᵢⱼ = 1/3`), the exact harmonic folding weight per base
   edge is `(1 * (1/3)) / (1 + 1/3) = 1/4` (`3/4` summed over the 3 base edges), and when
   `Kᵢⱼ = id` the defect vanishes identically (`StarMesh.starMesh` flat Kennelly limit). -/
theorem kron_yekutieli_tetrahedron_fold_cost {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (B : M →ₗ[R] M →ₗ[R] R)
    (U₀ᵢ U₀ⱼ : M ≃ₗ[R] M)
    (hU₀ᵢ_iso : ∀ z : M, B (U₀ᵢ z) (U₀ᵢ z) = B z z)
    (Bᵢⱼ : M →ₗ[R] M) (y : M) :
    let T_tent : M →ₗ[R] M := U₀ᵢ.symm.toLinearMap.comp U₀ⱼ.toLinearMap
    let Kᵢⱼ : M →ₗ[R] M := U₀ᵢ.toLinearMap.comp (Bᵢⱼ.comp U₀ⱼ.symm.toLinearMap)
    B ((Bᵢⱼ - T_tent) y) ((Bᵢⱼ - T_tent) y) =
      B ((Kᵢⱼ - LinearMap.id (R := R) (M := M)) (U₀ⱼ y))
        ((Kᵢⱼ - LinearMap.id (R := R) (M := M)) (U₀ⱼ y)) ∧
    (Kᵢⱼ = LinearMap.id (R := R) (M := M) → B ((Bᵢⱼ - T_tent) y) ((Bᵢⱼ - T_tent) y) = 0) := by
  dsimp only
  have hvec : U₀ᵢ ((Bᵢⱼ - U₀ᵢ.symm.toLinearMap.comp U₀ⱼ.toLinearMap) y) =
      (U₀ᵢ.toLinearMap.comp (Bᵢⱼ.comp U₀ⱼ.symm.toLinearMap) -
        LinearMap.id (R := R) (M := M)) (U₀ⱼ y) := by
    simp
  have hiso : B ((Bᵢⱼ - U₀ᵢ.symm.toLinearMap.comp U₀ⱼ.toLinearMap) y)
      ((Bᵢⱼ - U₀ᵢ.symm.toLinearMap.comp U₀ⱼ.toLinearMap) y) =
      B ((U₀ᵢ.toLinearMap.comp (Bᵢⱼ.comp U₀ⱼ.symm.toLinearMap) -
          LinearMap.id (R := R) (M := M)) (U₀ⱼ y))
        ((U₀ᵢ.toLinearMap.comp (Bᵢⱼ.comp U₀ⱼ.symm.toLinearMap) -
          LinearMap.id (R := R) (M := M)) (U₀ⱼ y)) := by
    rw [← hU₀ᵢ_iso, hvec]
  refine ⟨hiso, fun hflat => ?_⟩
  rw [hiso, hflat]
  simp

/-- Unit-conductance `K₄` Kron apex-elimination harmonic weight is `1/4` per base edge (`3/4` total)
and merged base conductance is `StarMesh.starMesh = 1 + 1 * 1 * (1/3) = 4/3`. -/
theorem unitK4_kron_apex_harmonic_weights {K : Type*} [Field K] [CharZero K] :
    let c_base : K := 1
    let β_tent : K := 1 * 1 / (1 + 1 + 1)
    let w_edge : K := c_base * β_tent / (c_base + β_tent)
    β_tent = 1 / 3 ∧
    c_base + β_tent = 4 / 3 ∧
    w_edge = 1 / 4 ∧
    3 * w_edge = 3 / 4 := by
  dsimp only
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Unit-conductance `K₄` Kron apex-fold Frobenius energy
`ΔE_apex = (1/4) (‖1 - K₁₂‖_F² + ‖1 - K₂₃‖_F² + ‖1 - K₃₁‖_F²)`. -/
def apexFoldEnergy {n K : Type*} [Fintype n] [DecidableEq n] [Field K]
    (K₁₂ K₂₃ K₃₁ : Matrix n n K) : K :=
  (1 / 4 : K) * (frobNormSq (1 - K₁₂) + frobNormSq (1 - K₂₃) + frobNormSq (1 - K₃₁))

/-- **Gauge-Invariant Non-Abelian Stokes Lower Bound for Kron Apex Elimination (`Δ³ → Δ²`).**
Regardless of apex spoke gauge `(g₁, g₂, g₃)`, `(1/12) ‖1 - K_base‖_F² ≤ apexFoldEnergy K₁₂ K₂₃ K₃₁`,
which is strictly positive whenever `K_base ≠ 1`! -/
theorem kron_apex_frob_stokes_bound {n K : Type*} [Fintype n] [DecidableEq n]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {g₁ g₂ g₃ b₁₂ b₂₃ b₃₁ : Matrix n n K}
    (hg₁ : IsOrthMatrix g₁) (hg₂ : IsOrthMatrix g₂) (hg₃ : IsOrthMatrix g₃)
    (hb₁₂ : IsOrthMatrix b₁₂) (hb₂₃ : IsOrthMatrix b₂₃) (_hb₃₁ : IsOrthMatrix b₃₁) :
    let K₁₂ := g₁ * b₁₂ * g₂ᵀ
    let K₂₃ := g₂ * b₂₃ * g₃ᵀ
    let K₃₁ := g₃ * b₃₁ * g₁ᵀ
    let K_base := g₁ * (b₁₂ * b₂₃ * b₃₁) * g₁ᵀ
    frobNormSq (1 - K_base) ≤
      3 * (frobNormSq (1 - K₁₂) + frobNormSq (1 - K₂₃) + frobNormSq (1 - K₃₁)) ∧
    (1 / 12 : K) * frobNormSq (1 - K_base) ≤ apexFoldEnergy K₁₂ K₂₃ K₃₁ ∧
    (K_base ≠ 1 → 0 < apexFoldEnergy K₁₂ K₂₃ K₃₁) := by
  dsimp only
  set K₁₂ := g₁ * b₁₂ * g₂ᵀ
  set K₂₃ := g₂ * b₂₃ * g₃ᵀ
  set K₃₁ := g₃ * b₃₁ * g₁ᵀ
  set K_base := g₁ * (b₁₂ * b₂₃ * b₃₁) * g₁ᵀ
  have hK₁₂_orth : IsOrthMatrix K₁₂ :=
    isOrthMatrix_mul (isOrthMatrix_mul hg₁ hb₁₂) (isOrthMatrix_transpose hg₂)
  have hK₂₃_orth : IsOrthMatrix K₂₃ :=
    isOrthMatrix_mul (isOrthMatrix_mul hg₂ hb₂₃) (isOrthMatrix_transpose hg₃)
  have hprod : K₁₂ * K₂₃ * K₃₁ = K_base := by
    dsimp only [K₁₂, K₂₃, K₃₁, K_base]
    calc
      (g₁ * b₁₂ * g₂ᵀ) * (g₂ * b₂₃ * g₃ᵀ) * (g₃ * b₃₁ * g₁ᵀ)
          = g₁ * b₁₂ * (g₂ᵀ * g₂) * b₂₃ * (g₃ᵀ * g₃) * b₃₁ * g₁ᵀ := by
            simp [Matrix.mul_assoc]
      _ = g₁ * (b₁₂ * b₂₃ * b₃₁) * g₁ᵀ := by
            rw [hg₂.1, hg₃.1]
            simp [Matrix.mul_assoc]
  have htelesc : 1 - K_base = (1 - K₁₂) + K₁₂ * (1 - K₂₃) + (K₁₂ * K₂₃) * (1 - K₃₁) := by
    rw [← hprod]
    exact (yekutieli_kite_ring_telescoping K₁₂ K₂₃ K₃₁).2.1
  have hbound : frobNormSq (1 - K_base) ≤
      3 * (frobNormSq (1 - K₁₂) + frobNormSq (1 - K₂₃) + frobNormSq (1 - K₃₁)) := by
    rw [htelesc]
    have h3 := frobNormSq_add_three_le (1 - K₁₂) (K₁₂ * (1 - K₂₃)) ((K₁₂ * K₂₃) * (1 - K₃₁))
    rw [frobNormSq_mul_left_orth hK₁₂_orth.1,
      frobNormSq_mul_left_orth (isOrthMatrix_mul hK₁₂_orth hK₂₃_orth).1] at h3
    exact h3
  have henergy : (1 / 12 : K) * frobNormSq (1 - K_base) ≤ apexFoldEnergy K₁₂ K₂₃ K₃₁ := by
    unfold apexFoldEnergy
    linarith
  refine ⟨hbound, henergy, fun hne => ?_⟩
  have hpos : 0 < frobNormSq (1 - K_base) := frobNormSq_pos_of_ne (Ne.symm hne)
  linarith

end KronApexYekutieliStokes

/-! ## §3. Hecke Double-Crossing Split, Stiffened Rebound Wall, & Stokes-Driven Restitution -/

section HeckeAndStokesRestitution

/-- **Canonical Hecke double-crossing fold-and-rebound split (`[CommRing R]`).**
Whenever `T : A` satisfies `(T - q · 1) * (T + q⁻¹ · 1) = 0` with `q * qinv = 1`, driving two
crossings together (`T²`) decomposes into the folded crossing channel `stepTwo q qinv • T` plus
the uncrossed rebound channel `1`. -/
theorem hecke_double_crossing_fold_rebound {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {q qinv : R} (hq : q * qinv = 1) (T : A)
    (hquad : (T - algebraMap R A q) * (T + algebraMap R A qinv) = 0) :
    T ^ 2 = stepTwo q qinv • T + 1 := by
  have hexpand :
      (T - algebraMap R A q) * (T + algebraMap R A qinv) =
        T ^ 2 - algebraMap R A (q - qinv) * T - algebraMap R A (q * qinv) := by
    rw [mul_add, sub_mul, sub_mul, sq, ← Algebra.commutes qinv T, ← map_mul, map_sub, sub_mul]
    abel
  rw [hq, map_one] at hexpand
  have hzero : T ^ 2 - algebraMap R A (stepTwo q qinv) * T - 1 = 0 := by
    unfold stepTwo
    rw [← hexpand]
    exact hquad
  rw [Algebra.smul_def]
  exact eq_of_sub_eq_zero (by
    have hsub : T ^ 2 - (algebraMap R A (stepTwo q qinv) * T + 1) =
        T ^ 2 - algebraMap R A (stepTwo q qinv) * T - 1 := by abel
    rw [hsub, hzero])

/-- **Mirror inversion swaps crossing chirality while preserving the rebound channel `1`.** -/
theorem hecke_fold_rebound_mirror_swap {R : Type*} [CommRing R] (q qinv : R) :
    stepTwo qinv q = - stepTwo q qinv ∧ (1 : R) = 1 := by
  refine ⟨?_, rfl⟩
  unfold stepTwo
  ring

/-- **Strict positivity of the Hecke fold amplitude `h = q - q⁻¹` for `1 < q` (and vanishing at `q = 1`).** -/
theorem hecke_fold_amplitude_pos_of_one_lt {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv : R} (hq : q * qinv = 1) (hq1 : 1 < q) :
    stepTwo (1 : R) 1 = 0 ∧ 0 < qinv ∧ qinv < 1 ∧ 0 < stepTwo q qinv := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqinv_pos : 0 < qinv := by
    by_contra hle
    push_neg at hle
    have hmul_nonpos : q * qinv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith [zero_lt_one (α := R)]
  have hqinv_lt_one : qinv < 1 := by
    by_contra hge
    push_neg at hge
    have h1 : q * 1 ≤ q * qinv := mul_le_mul_of_nonneg_left hge (le_of_lt hq_pos)
    rw [mul_one, hq] at h1
    linarith
  refine ⟨by unfold stepTwo; ring, hqinv_pos, hqinv_lt_one, ?_⟩
  unfold stepTwo
  linarith

/-- **Triple over-compression split (`T³ = (h² + 1) • T + h • 1`).** -/
theorem hecke_triple_crossing_fold_rebound {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {q qinv : R} (hq : q * qinv = 1) (T : A)
    (hquad : (T - algebraMap R A q) * (T + algebraMap R A qinv) = 0) :
    T ^ 3 = (stepTwo q qinv ^ 2 + 1) • T + stepTwo q qinv • (1 : A) := by
  have h2 := hecke_double_crossing_fold_rebound hq T hquad
  have hpow : T ^ 3 = T ^ 2 * T := by rw [pow_succ, sq]
  rw [hpow, h2, add_mul, one_mul, Algebra.smul_mul_assoc, ← sq, h2, smul_add, smul_smul, ← sq]
  rw [add_smul, one_smul]
  abel

/-- Two-terminal repulsive wall stiffness `ρ(G; a, b) = Λ₀ * C_eff(G; a, b)`. -/
noncomputable def wallStiffness {V K : Type*} [Fintype V] [DecidableEq V]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (Λ₀ : K) (N : Network V K) (a b : V) : K :=
  Λ₀ * N.effCond a b

/-- **Pleating increases repulsive wall stiffness (`ρ(G) ≤ ρ(G_fold)`).** -/
theorem pleated_wall_stiffness_le {V W K : Type*}
    [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {Λ₀ : K} (hΛ : 0 ≤ Λ₀) (N : Network V K) {π : V → W}
    (hL : N.Liouville) (hπ : Function.Surjective π) {a b : V} (hπab : π a ≠ π b) :
    wallStiffness Λ₀ N a b ≤ wallStiffness Λ₀ (N.pleat π) (π a) (π b) :=
  mul_le_mul_of_nonneg_left (N.pleating_increases_effective_conductance hL hπ hπab) hΛ

/-- Squared turnaround penetration depth `y_min² = 2 E_res / ρ` (`0` square roots). -/
def turnaroundDepthSq {K : Type*} [Field K] (ρ E_res : K) : K :=
  2 * E_res / ρ

/-- Squared restoring force at turnaround `F_turn² = 2 ρ E_res` (`0` square roots). -/
def turnaroundForceSq {K : Type*} [CommRing K] (ρ E_res : K) : K :=
  2 * ρ * E_res

/-- **Stiffened rebound wall comparison (`0 < ρ ≤ ρ_fold`, `0 < E_res`).** -/
theorem stiffened_rebound_force_and_penetration {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {ρ ρ_fold E_res : K} (hρ : 0 < ρ) (hpleat : ρ ≤ ρ_fold) (hE : 0 < E_res) :
    (∀ {y : K}, 0 < y → ρ * y ≤ ρ_fold * y) ∧
    0 < turnaroundDepthSq ρ_fold E_res ∧
    turnaroundDepthSq ρ_fold E_res ≤ turnaroundDepthSq ρ E_res ∧
    turnaroundForceSq ρ E_res ≤ turnaroundForceSq ρ_fold E_res ∧
    (ρ < ρ_fold →
      turnaroundDepthSq ρ_fold E_res < turnaroundDepthSq ρ E_res ∧
      turnaroundForceSq ρ E_res < turnaroundForceSq ρ_fold E_res) := by
  have hρ_fold : 0 < ρ_fold := lt_of_lt_of_le hρ hpleat
  have h2E : 0 < 2 * E_res := mul_pos two_pos hE
  refine ⟨fun hy => mul_le_mul_of_nonneg_right hpleat (le_of_lt hy),
    div_pos h2E hρ_fold,
    div_le_div_of_nonneg_left (le_of_lt h2E) hρ hpleat,
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hpleat zero_le_two) (le_of_lt hE),
    fun hlt => ⟨div_lt_div_of_pos_left h2E hρ hlt, ?_⟩⟩
  unfold turnaroundForceSq
  exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hlt two_pos) hE

/-- **Stokes-driven hinge-fold restitution theorem (`ΔE_hinge` plugged directly into `e_fold²`).**
Whenever orthogonal $q$-tetrahedron edge transports have non-matching hinge face holonomies
`H₁ ≠ H₂`, the Yekutieli hinge-fold energy `ΔE_hinge = hingeFoldEnergy K_L K_R` is strictly
positive, and every impact with `ΔE_hinge < E_cm` rebounds with
`foldRestitutionSq ΔE_hinge E_cm * E_cm = E_cm - ΔE_hinge` and `0 < e_fold² < 1`. -/
theorem qTetrahedron_hinge_restitution_from_stokes {n K : Type*} [Fintype n] [DecidableEq n]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : Matrix n n K}
    (h₁₂ : IsOrthMatrix U₁₂) (_h₂₀ : IsOrthMatrix U₂₀) (h₀₁ : IsOrthMatrix U₀₁)
    (h₂₃ : IsOrthMatrix U₂₃) (h₃₁ : IsOrthMatrix U₃₁) (h₀₃ : IsOrthMatrix U₀₃)
    (hne : U₁₂ * U₂₀ * U₀₁ ≠ U₁₂ * U₂₃ * U₃₁)
    {E_cm : K}
    (hE : hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ) < E_cm) :
    let ΔE := hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ)
    0 < ΔE ∧
    (1 / 4 : K) * frobNormSq (1 - (U₁₂ * U₂₀ * U₀₁) * (U₁₂ * U₂₃ * U₃₁)ᵀ) ≤ ΔE ∧
    foldRestitutionSq ΔE E_cm * E_cm = E_cm - ΔE ∧
    0 < foldRestitutionSq ΔE E_cm ∧
    foldRestitutionSq ΔE E_cm < 1 := by
  dsimp only
  have hstokes := qTetrahedron_hinge_frob_stokes_bound h₁₂ _h₂₀ h₀₁ h₂₃ h₃₁ h₀₃
  have hΔ_pos : 0 < hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ) := hstokes.2.2 hne
  have hrest := (folding_restitution_sq_dichotomy hΔ_pos).2.2 hE
  have hE_pos : 0 < E_cm := lt_trans hΔ_pos hE
  refine ⟨hΔ_pos, hstokes.2.1, ?_, hrest.2.1, hrest.2.2⟩
  rw [hrest.1, div_mul_cancel₀ _ (ne_of_gt hE_pos)]

/-- Outgoing centre-of-mass kinetic energy `E_out = E_cm - ΔE_fold - Q_open`. -/
def generalOutgoingKinetic {K : Type*} [CommRing K] (E_cm ΔE_fold Q_open : K) : K :=
  E_cm - ΔE_fold - Q_open

/-- Rational Cayley `SO(2)` matrix `((1 - (t/2)²) I + t J_skew) / (1 + (t/2)²)` (`0` square roots). -/
def cayleySO2 {K : Type*} [Field K] (t : K) : Matrix (Fin 2) (Fin 2) K :=
  let d := 1 + (t / 2) ^ 2
  fun i j =>
    if i = 0 then (if j = 0 then (1 - (t / 2) ^ 2) / d else -(t / d))
    else (if j = 0 then t / d else (1 - (t / 2) ^ 2) / d)

/-- `cayleySO2 t` is strictly orthogonal over any ordered field (`IsOrthMatrix (cayleySO2 t)`). -/
theorem cayleySO2_isOrthMatrix {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (t : K) : IsOrthMatrix (cayleySO2 t) := by
  have hd : 0 < 1 + (t / 2) ^ 2 := by linarith [sq_nonneg (t / 2)]
  have hd_ne : 1 + (t / 2) ^ 2 ≠ 0 := ne_of_gt hd
  refine ⟨?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two,
        Matrix.one_apply] <;>
      simp only [cayleySO2, Fin.isValue, ↓reduceIte, Fin.zero_eta, Fin.mk_one, one_ne_zero,
        zero_ne_one] <;>
      (try field_simp [hd_ne]; try ring)
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two,
        Matrix.one_apply] <;>
      simp only [cayleySO2, Fin.isValue, ↓reduceIte, Fin.zero_eta, Fin.mk_one, one_ne_zero,
        zero_ne_one] <;>
      (try field_simp [hd_ne]; try ring)

/-- **Closed-Form $q$-Tetrahedron Hinge-Fold Energy Formula (`ΔE_hinge(q) = 128 h_q² / [2]_q⁴`).**
On a unit-conductance $q$-tetrahedron whose upper and lower facet wings carry opposite Cayley
`SO(2)` crossing chiralities `± stepTwo q qinv` (`U₀₃ = 1`):
1. At `q = 1` (`qinv = 1`), `hingeFoldEnergy = 0` (flat symmetric-group limit);
2. Over any ordered field with `q * qinv = 1` and `1 < q`, the Non-Abelian Yekutieli Stokes
   hinge-fold energy evaluates in closed rational form to
   `128 * (stepTwo q qinv) ^ 2 / (qIntSym q qinv 2) ^ 4 > 0`! -/
theorem cayley_qTetrahedron_hinge_energy_closed_form {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qinv : K} (hq : q * qinv = 1) (hq1 : 1 < q) :
    let h := stepTwo q qinv
    let K_L := (cayleySO2 h)ᵀ * (1 : Matrix (Fin 2) (Fin 2) K) * cayleySO2 (-h)
    let K_R := cayleySO2 h * (1 : Matrix (Fin 2) (Fin 2) K) * (cayleySO2 (-h))ᵀ
    hingeFoldEnergy ((cayleySO2 (0 : K))ᵀ * 1 * cayleySO2 (-0))
      (cayleySO2 (0 : K) * 1 * (cayleySO2 (-0))ᵀ) = 0 ∧
    hingeFoldEnergy K_L K_R = 128 * h ^ 2 / (qIntSym q qinv 2) ^ 4 ∧
    0 < hingeFoldEnergy K_L K_R := by
  dsimp only
  have hzero : hingeFoldEnergy ((cayleySO2 (0 : K))ᵀ * 1 * cayleySO2 (-0))
      (cayleySO2 (0 : K) * 1 * (cayleySO2 (-0))ᵀ) = 0 := by
    simp only [hingeFoldEnergy, frobNormSq, Fin.sum_univ_two, Matrix.mul_apply,
      Matrix.sub_apply, Matrix.one_apply, Matrix.transpose_apply]
    simp [cayleySO2]
  have hstep := hecke_fold_amplitude_pos_of_one_lt hq hq1
  have h_pos : 0 < stepTwo q qinv := hstep.2.2.2
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqinv_pos : 0 < qinv := hstep.2.1
  have htwo_eq : qIntSym q qinv 2 = q + qinv := qIntSym_two q qinv
  have htwo_pos : 0 < qIntSym q qinv 2 := by rw [htwo_eq]; linarith
  have htwo_ne : qIntSym q qinv 2 ≠ 0 := ne_of_gt htwo_pos
  have hd_pos : 0 < 1 + (stepTwo q qinv / 2) ^ 2 := by
    linarith [sq_nonneg (stepTwo q qinv / 2)]
  have hd_ne : 1 + (stepTwo q qinv / 2) ^ 2 ≠ 0 := ne_of_gt hd_pos
  have hd_neg_ne : 1 + (-stepTwo q qinv / 2) ^ 2 ≠ 0 := by
    have : (-stepTwo q qinv / 2) ^ 2 = (stepTwo q qinv / 2) ^ 2 := by ring
    rw [this]; exact hd_ne
  have hrat : hingeFoldEnergy
      ((cayleySO2 (stepTwo q qinv))ᵀ * 1 * cayleySO2 (-stepTwo q qinv))
      (cayleySO2 (stepTwo q qinv) * 1 * (cayleySO2 (-stepTwo q qinv))ᵀ) =
      8 * (stepTwo q qinv) ^ 2 / (1 + (stepTwo q qinv / 2) ^ 2) ^ 2 := by
    simp only [Matrix.mul_one, hingeFoldEnergy, frobNormSq, Fin.sum_univ_two,
      Matrix.sub_apply, Matrix.one_apply, Matrix.mul_apply, Matrix.transpose_apply]
    simp only [cayleySO2, Fin.isValue, ↓reduceIte, one_ne_zero, zero_ne_one]
    field_simp [hd_ne, hd_neg_ne]
    ring
  have hdenom : 1 + (stepTwo q qinv / 2) ^ 2 = (qIntSym q qinv 2) ^ 2 / 4 := by
    rw [htwo_eq]
    unfold stepTwo
    linear_combination -hq
  have hclosed : 8 * (stepTwo q qinv) ^ 2 / (1 + (stepTwo q qinv / 2) ^ 2) ^ 2 =
      128 * (stepTwo q qinv) ^ 2 / (qIntSym q qinv 2) ^ 4 := by
    rw [hdenom]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · ring
  refine ⟨hzero, hrat.trans hclosed, ?_⟩
  rw [hrat, hclosed]
  exact div_pos (mul_pos (by norm_num) (sq_pos_of_pos h_pos)) (pow_pos htwo_pos 4)

/-- **Four-regime braided electrical collision classification (`[Field K]`).** -/
theorem four_regime_collision_classification {V W K : Type*}
    [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : Network V K) {π : V → W} (hL : N.Liouville) (hπ : Function.Surjective π)
    {a b : V} (hπab : π a ≠ π b) {ΔE_fold : K} (hΔ : 0 < ΔE_fold) :
    (∀ {E_cm : K}, E_cm < ΔE_fold → foldRestitutionSq ΔE_fold E_cm = 1) ∧
    foldRestitutionSq ΔE_fold ΔE_fold = 0 ∧
    (∀ {E_cm : K}, ΔE_fold < E_cm →
      0 < foldRestitutionSq ΔE_fold E_cm ∧
      foldRestitutionSq ΔE_fold E_cm < 1 ∧
      reboundKinetic ΔE_fold E_cm + ΔE_fold = E_cm ∧
      N.effCond a b ≤ (N.pleat π).effCond (π a) (π b)) ∧
    (∀ (E_cm : K), generalOutgoingKinetic E_cm ΔE_fold (E_cm - ΔE_fold) = 0) := by
  refine ⟨fun hlt => (folding_restitution_sq_dichotomy hΔ).1 hlt,
    (folding_restitution_sq_dichotomy hΔ).2.1 rfl, ?_, fun E_cm => by
      unfold generalOutgoingKinetic; ring⟩
  intro E_cm hgt
  have hd := (folding_restitution_sq_dichotomy hΔ).2.2 hgt
  refine ⟨hd.2.1, hd.2.2, by unfold reboundKinetic; ring,
    N.pleating_increases_effective_conductance hL hπ hπab⟩

end HeckeAndStokesRestitution

/-! ## §4. Forward Cellular Unfolding Filtration: `0D` Huygens Point → `2D` Amphichiral `q`-Triangle → `3D` Chiral/Anti-Chiral Bipyramid & Pachner `2 → 3` Axial-Bond Stiffening -/

section HuygensBipyramidUnfoldingAndPachner23

open QOU.BraidsAndKnots.LayeredFlipPtolemyStokes
open QOU.Core.HuygensTautochroneAndAbelCatalanBridge
open QOU.QBeta.IotaOddSaddleOffsetAmphichiral

/-- Generic chirality swap involution `(a, b) ↦ (b, a)` on `R × R`. -/
def chiralitySwapLM {R : Type*} [CommRing R] : (R × R) →ₗ[R] (R × R) where
  toFun p := (p.2, p.1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **1. `0D` Huygens Contact Point & `2D` Amphichiral `ι`-Fixed Triangle (`offset = 0`).**
1. Along Huygens's cycloid gradient (`cycloid_arc_speed_sq`), two particles meet at the `0D` origin
   `p₀ = cycloidPoint rad 0 1 0 = (0, 0)` where intrinsic arc-length potential `8 * rad * y = 0`;
2. Resolving `p₀` under the bar-involution `ι : (a, b) ↦ (b, a)` (`offset`) gives `offset = 0` on
   every `ι`-fixed amphichiral state `(a, a)` (including `saddleFourOne`), whereas a single chiral
   spoke pair `(q, qinv)` carries `ι`-odd numerator `q - qinv = stepTwo q qinv` (`≠ 0` when `q ≠ qinv`),
   and pairing chiral `(q, qinv)` with anti-chiral `ι(q, qinv) = (qinv, q)` restores an exact
   amphichiral sum `(qIntSym q qinv 2, qIntSym q qinv 2)` with `offset = 0`! -/
theorem huygens_contact_origin_zero_and_amphichiral_offset_zero
    {R : Type*} [CommRing R] [Invertible (2 : R)] (rad a q qinv : R) :
    let p₀ := cycloidPoint rad 0 1 0
    p₀ = (0, 0) ∧
    (4 * rad * (0 : R)) ^ 2 = 8 * rad * p₀.2 ∧
    offset (chiralitySwapLM (R := R)) (a, a) = 0 ∧
    offset swapLM saddleFourOne = 0 ∧
    ((q, qinv) - chiralitySwapLM (q, qinv)).1 = stepTwo q qinv ∧
    (q, qinv) + chiralitySwapLM (q, qinv) = (qIntSym q qinv 2, qIntSym q qinv 2) ∧
    offset (chiralitySwapLM (R := R)) ((q, qinv) + chiralitySwapLM (q, qinv)) = 0 := by
  dsimp only
  have hcyc := cycloid_arc_speed_sq (R := R) (rad := rad) (θ := 0) (c := 1) (s := 0)
    (ch := 1) (sh := 0) (by ring) (by ring) (by ring)
  have hp0 : cycloidPoint rad 0 1 0 = ((0 : R), (0 : R)) := by
    unfold cycloidPoint
    ext <;> ring
  have hamphi : offset (chiralitySwapLM (R := R)) (a, a) = 0 :=
    (offset_eq_zero_iff_iotaFixed (chiralitySwapLM (R := R)) (a, a)).2 rfl
  have hsum : (q, qinv) + chiralitySwapLM (q, qinv) = (qIntSym q qinv 2, qIntSym q qinv 2) := by
    rw [qIntSym_two]
    ext <;> simp [chiralitySwapLM, add_comm]
  have hsum_zero :
      offset (chiralitySwapLM (R := R)) ((q, qinv) + chiralitySwapLM (q, qinv)) = 0 := by
    rw [hsum]
    exact (offset_eq_zero_iff_iotaFixed (chiralitySwapLM (R := R)) _).2 rfl
  refine ⟨hp0, hcyc.2.1, hamphi, offset_fourone_zero, ?_, hsum, hsum_zero⟩
  simp [chiralitySwapLM, stepTwo]

/-- **2. Two-Tetrahedron Bipyramid Yekutieli Holonomy Split (`[Group G]`).**
On the triangular bipyramid `Σ(Δ_amphi²) = Δ₊³ ∪_{Δ_amphi²} Δ₋³` sharing equatorial triangle
`[v₁, v₂, v₃]` (`b₁₂, b₂₃, b₃₁ : G`) with upper chiral spokes `g_{+i}` and lower anti-chiral spokes
`g_{-i}`:
1. Both `v₁`-rooted 3-kite products equal the shared equatorial holonomy `H_eq = holonomy [b₁₂, b₂₃, b₃₁]`;
2. Their oriented closed 6-face bipyramid boundary cancels (`K₊ * K₋⁻¹ = 1`);
3. Each axial 2-edge lens holonomy `L₁₂ = K_{+,12} * K_{-,12}⁻¹` vanishes when `g_{+i} = g_{-i}`
   and isolates the chiral/anti-chiral spoke mismatch `b₁₂ (g_{+,2}⁻¹ g_{+,1}) (g_{-,1}⁻¹ g_{-,2}) b₁₂⁻¹` across `Δ_amphi²`! -/
theorem bipyramid_yekutieli_holonomy_split {G : Type*} [Group G]
    (g_pos_1 g_pos_2 g_pos_3 g_neg_1 g_neg_2 g_neg_3 b₁₂ b₂₃ b₃₁ : G) :
    let K_pos_12 := g_pos_1⁻¹ * holonomy [g_pos_1, b₁₂, g_pos_2⁻¹] * g_pos_1
    let K_pos_23 := g_pos_1⁻¹ * holonomy [g_pos_2, b₂₃, g_pos_3⁻¹] * g_pos_1
    let K_pos_31 := g_pos_1⁻¹ * holonomy [g_pos_3, b₃₁, g_pos_1⁻¹] * g_pos_1
    let K_neg_12 := g_neg_1⁻¹ * holonomy [g_neg_1, b₁₂, g_neg_2⁻¹] * g_neg_1
    let K_neg_23 := g_neg_1⁻¹ * holonomy [g_neg_2, b₂₃, g_neg_3⁻¹] * g_neg_1
    let K_neg_31 := g_neg_1⁻¹ * holonomy [g_neg_3, b₃₁, g_neg_1⁻¹] * g_neg_1
    let H_eq := holonomy [b₁₂, b₂₃, b₃₁]
    let L₁₂ := K_pos_12 * K_neg_12⁻¹
    K_pos_12 * K_pos_23 * K_pos_31 = H_eq ∧
    K_neg_12 * K_neg_23 * K_neg_31 = H_eq ∧
    IsFlatPlaquette ((K_pos_12 * K_pos_23 * K_pos_31) * (K_neg_12 * K_neg_23 * K_neg_31)⁻¹) ∧
    L₁₂ = b₁₂ * (g_pos_2⁻¹ * g_pos_1) * (g_neg_1⁻¹ * g_neg_2) * b₁₂⁻¹ ∧
    (g_pos_1 = g_neg_1 ∧ g_pos_2 = g_neg_2 → IsFlatPlaquette L₁₂) := by
  dsimp only
  simp only [holonomy, List.prod_cons, List.prod_nil, mul_one, IsFlatPlaquette]
  refine ⟨by group, by group, by group, by group, ?_⟩
  rintro ⟨h1, h2⟩
  rw [h1, h2]
  group

/-- **3. Division-Free Equatorial Equipotentiality & Zero Abelian Equatorial Current (`[CommRing R]`).**
When the three equatorial vertices `{v₁, v₂, v₃}` of `Δ₊³ ∪_{Δ_amphi²} Δ₋³` share potential `φ_eq`
satisfying `(q + qinv) * φ_eq = q * V_pos + qinv * V_neg`, Kirchhoff's Current Law holds at every
equatorial vertex for **arbitrary** equatorial conductances `c_eq : Fin 3 → Fin 3 → R`, and every
abelian equatorial current `c_eq i j * (φ_eq - φ_eq)` vanishes identically! -/
theorem bipyramid_equatorial_kcl_equipotential_zero_abelian_current
    {R : Type*} [CommRing R] {q qinv V_pos V_neg φ_eq : R}
    (hkcl : (q + qinv) * φ_eq = q * V_pos + qinv * V_neg)
    (c_eq : Fin 3 → Fin 3 → R) (i j : Fin 3) :
    c_eq i j * (φ_eq - φ_eq) = 0 ∧
    q * (φ_eq - V_pos) + qinv * (φ_eq - V_neg) + ∑ k : Fin 3, c_eq i k * (φ_eq - φ_eq) = 0 := by
  refine ⟨by ring, ?_⟩
  simp only [sub_self, mul_zero, Finset.sum_const_zero, add_zero]
  linear_combination hkcl

/-- Five-vertex amphichiral triangular bipyramid network (`0 = v₊`, `1 = v₋`, `2,3,4 = Δ_amphi²`)
with chiral upper spokes `q`, anti-chiral lower spokes `qinv`, symmetric nonnegative equatorial
conductances `c_eq : Fin 3 → Fin 3 → K` (`c_eq r r = 0`), and axial bond conductance `c_ax` on `(v₊, v₋)`. -/
def bipyramidNet {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qinv c_ax : K) (c_eq : Fin 3 → Fin 3 → K)
    (hq : 0 ≤ q) (hqinv : 0 ≤ qinv) (hax : 0 ≤ c_ax)
    (heq_symm : ∀ r s, c_eq r s = c_eq s r)
    (heq_nn : ∀ r s, 0 ≤ c_eq r s) : Network (Fin 5) K where
  c x y :=
    match x.val, y.val with
    | 0, 1 | 1, 0 => c_ax
    | 0, 2 | 2, 0 | 0, 3 | 3, 0 | 0, 4 | 4, 0 => q
    | 1, 2 | 2, 1 | 1, 3 | 3, 1 | 1, 4 | 4, 1 => qinv
    | 2, 3 => c_eq 0 1
    | 3, 2 => c_eq 1 0
    | 2, 4 => c_eq 0 2
    | 4, 2 => c_eq 2 0
    | 3, 4 => c_eq 1 2
    | 4, 3 => c_eq 2 1
    | _, _ => 0
  symm x y := by
    fin_cases x <;> fin_cases y <;>
      first | rfl | exact heq_symm 0 1 | exact heq_symm 1 0 | exact heq_symm 0 2
            | exact heq_symm 2 0 | exact heq_symm 1 2 | exact heq_symm 2 1
  nonneg x y := by
    fin_cases x <;> fin_cases y <;>
      first | exact le_rfl | exact hax | exact hq | exact hqinv
            | exact heq_nn 0 1 | exact heq_nn 1 0 | exact heq_nn 0 2
            | exact heq_nn 2 0 | exact heq_nn 1 2 | exact heq_nn 2 1

private lemma bipyramidNet_connected {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qinv c_ax : K} {c_eq : Fin 3 → Fin 3 → K}
    (hq : 0 < q) (hqinv : 0 < qinv) (hax : 0 ≤ c_ax)
    (heq_symm : ∀ r s, c_eq r s = c_eq s r)
    (heq_nn : ∀ r s, 0 ≤ c_eq r s) :
    (bipyramidNet q qinv c_ax c_eq (le_of_lt hq) (le_of_lt hqinv) hax heq_symm heq_nn).Connected := by
  set N := bipyramidNet q qinv c_ax c_eq (le_of_lt hq) (le_of_lt hqinv) hax heq_symm heq_nn
  have h02 : N.Adj 0 2 := by simp [Network.Adj, N, bipyramidNet, hq]
  have h03 : N.Adj 0 3 := by simp [Network.Adj, N, bipyramidNet, hq]
  have h04 : N.Adj 0 4 := by simp [Network.Adj, N, bipyramidNet, hq]
  have h12 : N.Adj 1 2 := by simp [Network.Adj, N, bipyramidNet, hqinv]
  have h20 : N.Adj 2 0 := by simp [Network.Adj, N, bipyramidNet, hq]
  have h30 : N.Adj 3 0 := by simp [Network.Adj, N, bipyramidNet, hq]
  have h40 : N.Adj 4 0 := by simp [Network.Adj, N, bipyramidNet, hq]
  have h21 : N.Adj 2 1 := by simp [Network.Adj, N, bipyramidNet, hqinv]
  have to0 : ∀ x : Fin 5, Relation.ReflTransGen N.Adj x 0 := by
    intro x; fin_cases x
    · exact Relation.ReflTransGen.refl
    · exact (Relation.ReflTransGen.single h12).tail h20
    · exact Relation.ReflTransGen.single h20
    · exact Relation.ReflTransGen.single h30
    · exact Relation.ReflTransGen.single h40
  have from0 : ∀ y : Fin 5, Relation.ReflTransGen N.Adj 0 y := by
    intro y; fin_cases y
    · exact Relation.ReflTransGen.refl
    · exact (Relation.ReflTransGen.single h02).tail h21
    · exact Relation.ReflTransGen.single h02
    · exact Relation.ReflTransGen.single h03
    · exact Relation.ReflTransGen.single h04
  intro x y
  exact (to0 x).trans (from0 y)

/-- **4. Exact Amphichiral Bipyramid Conductance (`3 / [2]_q`) & Pachner `2 → 3` Axial-Bond
Stiffening (`1 + [2]_q / 3 > 5/3`).**
1. **Euler invariance of Pachner `2 → 3`:** `(5 - 9 + 7 - 2 : ℤ) = 5 - 10 + 9 - 3 = 1`
   (`7` 2-faces = `6` boundary + `1` interior equatorial face; `9` 2-faces = `6` boundary +
   `3` interior axial faces);
2. **Pre-bond (`c_ax = 0`) conductance:** `C_bip(v₊, v₋) = 3 / [2]_q` (`3/2` at `q = 1`), independent
   of arbitrary equatorial triangle conductances `c_eq`;
3. **Post-bond Pachner `2 → 3` (`c_ax = 1`) conductance:** `C_P23(v₊, v₋) = (3 + [2]_q) / [2]_q`;
4. **Exact stiffening ratio:** `C_P23 / C_bip = 1 + [2]_q / 3` (`5/3` at `q = 1`, and strictly
   `> 5/3` for every `0 < q` with `q ≠ 1` and `q * qinv = 1`!). -/
theorem bipyramid_conductance_and_pachner23_stiffening {K : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qinv : K} (hq : q * qinv = 1) (hq_pos : 0 < q) (hq_ne : q ≠ 1)
    (c_eq : Fin 3 → Fin 3 → K)
    (heq_symm : ∀ r s, c_eq r s = c_eq s r)
    (heq_nn : ∀ r s, 0 ≤ c_eq r s) :
    let hqinv_pos := qinv_pos_of_mul_eq_one hq hq_pos
    let two_q := qIntSym q qinv 2
    let N_bip := bipyramidNet q qinv 0 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
      le_rfl heq_symm heq_nn
    let N_p23 := bipyramidNet q qinv 1 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
      zero_le_one heq_symm heq_nn
    ((5 : ℤ) - 9 + 7 - 2 = 1 ∧ (5 : ℤ) - 10 + 9 - 3 = 1) ∧
    N_bip.effCond 0 1 = 3 / two_q ∧
    N_p23.effCond 0 1 = (3 + two_q) / two_q ∧
    N_p23.effCond 0 1 / N_bip.effCond 0 1 = 1 + two_q / 3 ∧
    (1 : K) + qIntSym (1 : K) 1 2 / 3 = 5 / 3 ∧
    (5 / 3 : K) < N_p23.effCond 0 1 / N_bip.effCond 0 1 := by
  dsimp only
  have hqinv_pos : 0 < qinv := qinv_pos_of_mul_eq_one hq hq_pos
  set two_q := qIntSym q qinv 2
  have htwo_eq : two_q = q + qinv := qIntSym_two q qinv
  have htwo_gt_two : 2 < two_q := by
    have hdiff : two_q - 2 = (q - 1) ^ 2 * qinv := by
      rw [htwo_eq]
      linear_combination (2 - q) * hq
    have hsub_ne : q - 1 ≠ 0 := sub_ne_zero.2 hq_ne
    have hsq_pos : 0 < (q - 1) ^ 2 := sq_pos_of_ne_zero hsub_ne
    linarith [mul_pos hsq_pos hqinv_pos]
  have htwo_pos : 0 < two_q := lt_trans two_pos htwo_gt_two
  have h3_pos : 0 < 3 + two_q := by linarith
  have htwo_ne : two_q ≠ 0 := ne_of_gt htwo_pos
  have h3_ne : 3 + two_q ≠ 0 := ne_of_gt h3_pos
  set N_bip := bipyramidNet q qinv 0 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
    le_rfl heq_symm heq_nn
  set N_p23 := bipyramidNet q qinv 1 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
    zero_le_one heq_symm heq_nn
  have hL_bip : N_bip.Liouville := N_bip.liouville_of_connected
    (bipyramidNet_connected hq_pos hqinv_pos le_rfl heq_symm heq_nn)
  have hL_p23 : N_p23.Liouville := N_p23.liouville_of_connected
    (bipyramidNet_connected hq_pos hqinv_pos zero_le_one heq_symm heq_nn)
  set φ_bip : Fin 5 → K := fun x =>
    if x.val = 0 then two_q / 3
    else if x.val = 1 then 0
    else q / 3
  have hlap_bip : N_bip.lap φ_bip = unitSrc 0 1 := by
    funext x
    rw [unitSrc_apply_val]
    fin_cases x <;>
      simp [Network.lap, N_bip, bipyramidNet, Fin.sum_univ_five, φ_bip]
    · rw [htwo_eq]; linear_combination hq
    · linear_combination -hq
    · rw [htwo_eq]; ring
    · rw [htwo_eq]; ring
    · rw [htwo_eq]; ring
  have hC_bip : N_bip.effCond 0 1 = 3 / two_q := by
    unfold Network.effCond
    rw [N_bip.effRes_eq hL_bip hlap_bip]
    simp [φ_bip]
  set φ_p23 : Fin 5 → K := fun x =>
    if x.val = 0 then two_q / (3 + two_q)
    else if x.val = 1 then 0
    else q / (3 + two_q)
  have hlap_p23 : N_p23.lap φ_p23 = unitSrc 0 1 := by
    funext x
    rw [unitSrc_apply_val]
    fin_cases x <;>
      simp [Network.lap, N_p23, bipyramidNet, Fin.sum_univ_five, φ_p23]
    · rw [htwo_eq]
      field_simp [show 3 + (q + qinv) ≠ 0 by rw [← htwo_eq]; exact h3_ne]
      linear_combination 3 * hq
    · rw [htwo_eq]
      field_simp [show 3 + (q + qinv) ≠ 0 by rw [← htwo_eq]; exact h3_ne]
      linear_combination -3 * hq
    · rw [htwo_eq]
      field_simp [show 3 + (q + qinv) ≠ 0 by rw [← htwo_eq]; exact h3_ne]
      ring
    · rw [htwo_eq]
      field_simp [show 3 + (q + qinv) ≠ 0 by rw [← htwo_eq]; exact h3_ne]
      ring
    · rw [htwo_eq]
      field_simp [show 3 + (q + qinv) ≠ 0 by rw [← htwo_eq]; exact h3_ne]
      ring
  have hC_p23 : N_p23.effCond 0 1 = (3 + two_q) / two_q := by
    unfold Network.effCond
    rw [N_p23.effRes_eq hL_p23 hlap_p23]
    simp [φ_p23]
  have hratio : N_p23.effCond 0 1 / N_bip.effCond 0 1 = 1 + two_q / 3 := by
    rw [hC_p23, hC_bip]
    field_simp [htwo_ne]
  have hq1_val : (1 : K) + qIntSym (1 : K) 1 2 / 3 = 5 / 3 := by
    rw [qIntSym_two]
    norm_num
  refine ⟨⟨by norm_num, by norm_num⟩, hC_bip, hC_p23, hratio, hq1_val, ?_⟩
  rw [hratio]
  linarith

/-- **5. Unified Huygens `X = 1/16` & Figure-Eight `4₁ = RL` Two-Tetrahedron Stationary Bridge.**
Links Huygens's equilateral cyclotomic tautochrone point `u = 1/2 ⟹ X = u²/4 = 1/16`
(`sixth_root_cycloid_quarter_amplitude_eq_inv16`), the two-tetrahedron `4₁ = RL` stationary ideal
cross-ratio fixed point (`fig8_RL_stationary_fixed_point` at `ω² - ω + 1 = 0`), and the certified
amphichiral `offset = 0` gate (`offset_fourone_zero`). -/
theorem huygens_equilateral_fig8_RL_bridge {R : Type*} [CommRing R]
    {ω : R} (hω : ω ^ 2 - ω + 1 = 0) (n : ℕ) :
    let u : ℚ := 1 / 2
    let t : R × R × R := (1 + ω, 2 - ω, 2 - ω)
    u ^ 2 / 4 = 1 / 16 ∧
    (3 : ℚ) * (2 * (n : ℚ) + 1) * abelVol41SummandAtInv16 n = 2 * abelPiSummandAtInv16 n ∧
    markovCubic t = 0 ∧
    applyFareyWord [.R, .L] t = t ∧
    offset swapLM saddleFourOne = 0 := by
  dsimp only
  have hh := sixth_root_cycloid_quarter_amplitude_eq_inv16 n
  have hf := fig8_RL_stationary_fixed_point hω
  exact ⟨hh.2.1, hh.2.2.2, hf.1, hf.2.1, offset_fourone_zero⟩

end HuygensBipyramidUnfoldingAndPachner23

/-! ## §5. Huygens Gradient Trajectories as Yekutieli Kite Tails (`p₀` Basepoint Root) -/

section HuygensYekutieliKiteTails

/-- **1. Pure 1D Huygens Tail Rebound Has Trivial Holonomy (`H_head = 1 ⟹ holonomy = 1`).**
When no 2D/3D kite head opens at the meeting point `p₀`, inward approach along a Huygens gradient
tail `tail : List G` followed by outward rebound along `(tail.map (·⁻¹)).reverse` has identity
Yekutieli holonomy (`e² = 1` pure elastic bounce, zero folding cost). -/
theorem huygens_tail_pure_rebound_holonomy_one {G : Type*} [Group G] (tail : List G) :
    holonomy (tail ++ (tail.map (·⁻¹)).reverse) = 1 ∧
    holonomy (tail ++ [1] ++ (tail.map (·⁻¹)).reverse) = 1 := by
  refine ⟨?_, ?_⟩
  · rw [holonomy_append, holonomy_reverse_map_inv, mul_inv_cancel]
  · rw [holonomy_append, holonomy_append, holonomy_singleton, mul_one,
      holonomy_reverse_map_inv, mul_inv_cancel]

/-- **2. Tail-Invariance of the Yekutieli Kite Folding Energy (`StarRing A` + Tracial `τ`).**
For any unitary Huygens tail transport `W : A` (`star W * W = 1`, `W * star W = 1`), any kite-head
holonomy `H : A`, and any tracial map `τ : A → M` (`τ (a * b) = τ (b * a)`),
`τ ((1 - W H W*)^* (1 - W H W*)) = τ ((1 - H)^* (1 - H))`: 100% of the topological folding energy
comes from the $q$-tetrahedron kite head at `p₀`, strictly independent of the Huygens tail! -/
theorem yekutieli_kite_folding_cost_tail_invariant {A M : Type*} [Ring A] [StarRing A]
    {W : A} (hW_left : star W * W = 1) (hW_right : W * star W = 1)
    (H : A) (τ : A → M) (hcyc : ∀ a b : A, τ (a * b) = τ (b * a)) :
    τ (star (1 - W * H * star W) * (1 - W * H * star W)) =
      τ (star (1 - H) * (1 - H)) := by
  have h1 : 1 - W * H * star W = W * (1 - H) * star W := by
    rw [mul_sub, mul_one, sub_mul, hW_right]
  have h2 : star (W * (1 - H) * star W) = W * star (1 - H) * star W := by
    simp [star_mul, mul_assoc]
  have h3 : (W * star (1 - H) * star W) * (W * (1 - H) * star W) =
      (W * (star (1 - H) * (1 - H))) * star W := by
    calc
      (W * star (1 - H) * star W) * (W * (1 - H) * star W)
          = W * star (1 - H) * (star W * W) * (1 - H) * star W := by simp [mul_assoc]
      _ = (W * (star (1 - H) * (1 - H))) * star W := by
          rw [hW_left, mul_one]; simp [mul_assoc]
  rw [h1, h2, h3, hcyc, ← mul_assoc, hW_left, one_mul]

/-- **3. Relative Huygens Tail Transport Governs Two-Kite Channel Alignment (`[Group G]`).**
When two particles arrive isochronously along Huygens kite tails `W₁, W₂` to the common spacetime
basepoint `(p₀, T₀)`, their composite based kite `(W₁ H₁ W₁⁻¹) (W₂ H₂ W₂⁻¹)` factors through the
relative tail transport `U₁₂ = W₁⁻¹ * W₂`, and cancels (`= 1`, amphichiral singlet closure) iff
`U₁₂ * H₂ * U₁₂⁻¹ = H₁⁻¹`. -/
theorem two_colliding_kites_relative_tail_alignment {G : Type*} [Group G]
    (W₁ W₂ H₁ H₂ : G) :
    let U₁₂ := W₁⁻¹ * W₂
    (W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹) = W₁ * (H₁ * (U₁₂ * H₂ * U₁₂⁻¹)) * W₁⁻¹ ∧
    ((W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹) = 1 ↔ U₁₂ * H₂ * U₁₂⁻¹ = H₁⁻¹) := by
  dsimp only
  refine ⟨by group, ⟨?_, ?_⟩⟩
  · intro hprod
    calc
      (W₁⁻¹ * W₂) * H₂ * (W₁⁻¹ * W₂)⁻¹
          = H₁⁻¹ * W₁⁻¹ * ((W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹)) * W₁ := by group
      _ = H₁⁻¹ * W₁⁻¹ * 1 * W₁ := by rw [hprod]
      _ = H₁⁻¹ := by group
  · intro hrel
    calc
      (W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹)
          = W₁ * (H₁ * ((W₁⁻¹ * W₂) * H₂ * (W₁⁻¹ * W₂)⁻¹)) * W₁⁻¹ := by group
      _ = W₁ * (H₁ * H₁⁻¹) * W₁⁻¹ := by rw [hrel]
      _ = 1 := by group

/-- **4. Tree-Like Kite-Tail Series Resistance Cancels in the Head Stiffening Drop (`[CommRing R]`).** -/
theorem kite_tail_series_resistance_cancels_in_stiffening_drop {R : Type*} [CommRing R]
    (R_tail R_unfold R_fold : R) :
    (R_tail + R_unfold) - (R_tail + R_fold) = R_unfold - R_fold := by
  ring

end HuygensYekutieliKiteTails

end QOU.Core.ElectricalFoldingRebound
