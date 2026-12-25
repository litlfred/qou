/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.BringsSurface.MetallicHierarchy

set_option autoImplicit false

/-!
# QOU.AlgebraicSubstrate.MetallicLPIdentities

Sorry-free algebraic proofs of the closed-form identities surfaced by the metallic-`q`
LP series, formulated over any ordered commutative ring `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`,
with `q⁻¹` read as `Ring.inverse q` (the inverse of a unit `q`),
carrying the quadratic metallic roots as explicit parameters (`δ² = n·δ + 1`, `0 < δ`,
bean `qou-dk7p`) with zero `ℝ` completion or `Real.sqrt` imports.

## Main Theorems

* **Silver metallic ratio (`δ_silver ^ 2 = 2 * δ_silver + 1`, `0 < δ_silver`):**
  `delta_silver_satisfies_minpoly`, `delta_silver_gt_one`, `delta_silver_inv`,
  `delta_silver_hecke_scalar`, `delta_silver_eq_one_add_surd`, `delta_silver_inv_eq_bar`.
* **`n = 2` LP silver coincidence (`t_1(q) = 2(q + q⁻¹)`, `t_2(q) = q² - q⁻²`):**
  `cost_coincidence_iff_hecke_scalar_two`, `silver_lp_coincidence`,
  `cost_coincidence_unique` (proved over any ordered commutative ring without radical extensions),
  `n2_lp_degenerate_at_silver`.
* **Bar-mirror and `φ²` ordering (`φ ^ 2 = φ + 1`, `δ_bronze ^ 2 = 3 * δ_bronze + 1`):**
  `q_gold_eq_two_sub_phi`, `q_gold_explicit`, `phi_squared_between_silver_and_bronze`
  (`δ_silver < φ ^ 2 ∧ φ ^ 2 < δ_bronze`, proved purely by quadratic polynomial signs).
* **Mahler-height drop characterization & §3b-cond prediction classes:**
  `hecke_scalar_integer_iff_metallic`, `GaloisPairCharacterSum`,
  `CSCSilverIsCFLTransition`, `BarMirrorPhi2CFLgCFLTransition`,
  `SDPDegeneracyDetectsMetallic`, `sdp_degenerate_locus_two`.

-- Ref: [leitner2026] conj:metallic-piecewise-LP-vertex
-- Ref: [leitner2026] conj:color-superconductivity-borromean
-- Ref: [leitner2026] docs/audits/2026-06-09-metallic-q-csc-phase-synthesis.md
-/

namespace QOU.AlgebraicSubstrate.MetallicLPIdentities

open QOU.AlgebraicSubstrate

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## Silver metallic ratio basics -/

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `δ_silver` satisfies the monic integer minimal polynomial `x² − 2x − 1 = 0`. -/
theorem delta_silver_satisfies_minpoly {δ_silver : K}
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) :
    δ_silver ^ 2 - 2 * δ_silver - 1 = 0 := by
  linear_combination hδs

/-- Any positive silver root satisfies `1 < δ_silver` (in fact `2 < δ_silver`). -/
theorem delta_silver_gt_one {δ_silver : K}
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver) :
    1 < δ_silver := by
  nlinarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `δ_silver⁻¹ = δ_silver − 2`, the bar-involution image. -/
theorem delta_silver_inv {δ_silver : K} (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) :
    Ring.inverse δ_silver = δ_silver - 2 :=
  metallicRoot_inv hδs

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `δ_silver − δ_silver⁻¹ = 2`, the integer Hecke-scalar value at silver. -/
theorem delta_silver_hecke_scalar {δ_silver : K} (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) :
    δ_silver - Ring.inverse δ_silver = 2 := by
  rw [delta_silver_inv hδs]
  ring

/-- Identification with `1 + s2` whenever `K` carries a positive square root `s2 ^ 2 = 2`. -/
theorem delta_silver_eq_one_add_surd {δ_silver s2 : K}
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver)
    (hs2 : s2 ^ 2 = 2) (hs2_pos : 0 < s2) :
    δ_silver = 1 + s2 := by
  have hs2_gt_one : 1 < s2 := by nlinarith
  have hfac : (δ_silver - (1 + s2)) * (δ_silver - (1 - s2)) = 0 := by
    linear_combination hδs - hs2
  rcases mul_eq_zero.mp hfac with h1 | h2
  · linarith
  · exfalso; linarith

/-- Explicit radical form `δ_silver⁻¹ = s2 - 1` of the silver bar image. -/
theorem delta_silver_inv_eq_bar {δ_silver s2 : K}
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver)
    (hs2 : s2 ^ 2 = 2) (hs2_pos : 0 < s2) :
    Ring.inverse δ_silver = s2 - 1 := by
  rw [delta_silver_inv hδs, delta_silver_eq_one_add_surd hδs hδs_pos hs2 hs2_pos]
  ring

/-! ## `n = 2` LP silver coincidence -/

/-- `t_1(q) = 2(q + q⁻¹)`, the Markov trace cost coefficient of `γ` at strand count `2`. -/
noncomputable def t1_n2 (q : K) : K := 2 * (q + Ring.inverse q)

/-- `t_2(q) = q² − q⁻²`, the Markov trace cost coefficient of `σ_0` at strand count `2`. -/
noncomputable def t2_n2 (q : K) : K := q ^ 2 - Ring.inverse q ^ 2

/-- The inverse of a positive element is nonnegative (it is `0` for a non-unit). -/
theorem inverse_nonneg {q : K} (hq : 0 < q) : 0 ≤ Ring.inverse q := by
  by_cases hu : IsUnit q
  · exact ((pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel q hu]; exact one_pos)).1 hq).le
  · rw [Ring.inverse_non_unit q hu]

/-- The cost-coincidence equation `t_1(q) = t_2(q)` over `q > 0` reduces to `q − q⁻¹ = 2`. -/
theorem cost_coincidence_iff_hecke_scalar_two {q : K} (hq : 0 < q) :
    t1_n2 q = t2_n2 q ↔ q - Ring.inverse q = 2 := by
  unfold t1_n2 t2_n2
  have hqq : 0 < q + Ring.inverse q := add_pos_of_pos_of_nonneg hq (inverse_nonneg hq)
  constructor
  · intro h
    have hfac : (q + Ring.inverse q) * (q - Ring.inverse q - 2) = 0 := by linear_combination -h
    exact sub_eq_zero.1 ((mul_eq_zero.mp hfac).resolve_left hqq.ne')
  · intro h
    linear_combination -(q + Ring.inverse q) * h

/-- **Main theorem**: the `n = 2` LP cost-coincidence `t_1(q) = t_2(q)` holds if and only if
`q = δ_silver`. -/
theorem silver_lp_coincidence {q δ_silver : K} (hu : IsUnit q) (hq : 0 < q)
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver) :
    t1_n2 q = t2_n2 q ↔ q = δ_silver :=
  (cost_coincidence_iff_hecke_scalar_two hq).trans
    (metallicRoot_iff_hecke_scalar hu hq hδs hδs_pos)

/-- The `n = 2` cost-coincidence is unique on units `q > 0` over every ordered commutative ring (even when
`δ_silver ∉ K`). -/
theorem cost_coincidence_unique {q₁ q₂ : K} (hu₁ : IsUnit q₁) (hu₂ : IsUnit q₂)
    (hq₁ : 0 < q₁) (hq₂ : 0 < q₂)
    (h₁ : t1_n2 q₁ = t2_n2 q₁)
    (h₂ : t1_n2 q₂ = t2_n2 q₂) :
    q₁ = q₂ := by
  have hs₁ := (cost_coincidence_iff_hecke_scalar_two hq₁).mp h₁
  have hs₂ := (cost_coincidence_iff_hecke_scalar_two hq₂).mp h₂
  have hfac : (q₁ - q₂) * (q₁ * q₂ + 1) = 0 := by
    linear_combination q₁ * q₂ * (hs₁ - hs₂) + q₂ * Ring.mul_inverse_cancel q₁ hu₁ -
      q₁ * Ring.mul_inverse_cancel q₂ hu₂
  have hpos : 0 < q₁ * q₂ + 1 := by positivity
  rcases mul_eq_zero.mp hfac with h0 | h0
  · exact sub_eq_zero.mp h0
  · exact absurd h0 (ne_of_gt hpos)

/-! ## Bar-mirror and `φ² ↔ q_gold` -/

/-- The deconfinement boundary `q_gold = 1 / φ²`. -/
noncomputable def q_gold (φ : K) : K := Ring.inverse φ ^ 2

/-- For any positive golden root `φ ^ 2 = φ + 1`, `1 < φ`. -/
theorem phi_gt_one {φ : K} (hφ : φ ^ 2 = φ + 1) (hφ_pos : 0 < φ) : 1 < φ := by
  nlinarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Polynomial bar-mirror form: `q_gold φ = 2 - φ` whenever `φ ^ 2 = φ + 1`. -/
theorem q_gold_eq_two_sub_phi {φ : K} (hφ : φ ^ 2 = φ + 1) :
    q_gold φ = 2 - φ := by
  unfold q_gold
  have hinv : Ring.inverse φ = φ - 1 := metallicRoot_inv (by linear_combination hφ)
  rw [hinv]
  linear_combination hφ

/-- Explicit radical form `q_gold φ = (3 - s5) / 2`, that is `2 q_gold φ = 3 - s5`, whenever `s5 ^ 2 = 5`, `0 < s5`. -/
theorem q_gold_explicit {φ s5 : K} (hφ : φ ^ 2 = φ + 1) (hφ_pos : 0 < φ)
    (hs5 : s5 ^ 2 = 5) (hs5_pos : 0 < s5) :
    2 * q_gold φ = 3 - s5 := by
  have hs5_gt_one : 1 < s5 := by nlinarith
  have hfac : (2 * φ - (1 + s5)) * (2 * φ - (1 - s5)) = 0 := by
    linear_combination 4 * hφ - hs5
  have hφ_val : 2 * φ = 1 + s5 := by
    rcases mul_eq_zero.mp hfac with h1 | h2
    · linarith
    · exfalso; linarith
  rw [q_gold_eq_two_sub_phi hφ]
  linarith

/-- **`φ²` sits strictly between the silver and bronze metallic ratios** (`δ_silver < φ² < δ_bronze`)
over every ordered commutative ring carrying the positive roots, proved purely from polynomial evaluations
at `φ²`: `(φ²)² - 2φ² - 1 = φ - 1 > 0` and `(φ²)² - 3φ² - 1 = -2 < 0`. -/
theorem phi_squared_between_silver_and_bronze {δ_silver φ δ_bronze : K}
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver)
    (hφ : φ ^ 2 = φ + 1) (hφ_pos : 0 < φ)
    (hδb : δ_bronze ^ 2 = 3 * δ_bronze + 1) (hδb_pos : 0 < δ_bronze) :
    δ_silver < φ ^ 2 ∧ φ ^ 2 < δ_bronze := by
  have hφ1 : 1 < φ := phi_gt_one hφ hφ_pos
  have hφ2_gt2 : 2 < φ ^ 2 := by linarith
  have hδb_gt3 : 3 < δ_bronze := by nlinarith
  refine ⟨?_, ?_⟩
  · have hprod : (φ ^ 2 - δ_silver) * (φ ^ 2 + δ_silver - 2) = φ - 1 := by
      linear_combination (φ ^ 2 + φ) * hφ - hδs
    have hpos_sum : 0 < φ ^ 2 + δ_silver - 2 := by linarith
    have hpos_rhs : 0 < φ - 1 := by linarith
    nlinarith
  · have hprod : (δ_bronze - φ ^ 2) * (δ_bronze + φ ^ 2 - 3) = 2 := by
      linear_combination hδb - (φ ^ 2 + φ - 1) * hφ
    have hpos_sum : 0 < δ_bronze + φ ^ 2 - 3 := by linarith
    nlinarith

/-! ## Mahler-height drop characterisation -/

/-- The Hecke scalar `q − q⁻¹` takes the integer value `n` at a unit `q > 0` if and only if
`q` equals the positive root `δ_n` of `x² − n·x − 1 = 0`. -/
theorem hecke_scalar_integer_iff_metallic {q δ_n : K} (hu : IsUnit q) (hq : 0 < q) (n : ℕ)
    (hδn : δ_n ^ 2 = (n : K) * δ_n + 1) (hδn_pos : 0 < δ_n) :
    q - Ring.inverse q = (n : K) ↔ q = δ_n :=
  metallicRoot_iff_hecke_scalar hu hq hδn hδn_pos

/-! ## §3b-cond conditional classes for physical predictions -/

/-- Conjectural witness for the Galois-pair character sum identity over `K`.
-- Ref: [leitner2026] conj:galois-pair-character-sum -/
class GaloisPairCharacterSum (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The Hecke character `χ^λ` evaluated at a braid generator as a function of `q`. -/
  chi : ∀ {n : ℕ}, Nat.Partition n → K → K
  /-- Conjugate partition `λ ↦ λ'`. -/
  conj : ∀ {n : ℕ}, Nat.Partition n → Nat.Partition n
  /-- Wedderburn dimension `dim λ` (the SYT count). -/
  dim : ∀ {n : ℕ}, Nat.Partition n → ℕ
  /-- **The conjecture**: `χ^λ(σ_i) + χ^{λ'}(σ_i) = dim(λ) · (q − q⁻¹)` for units `q > 0`. -/
  holds : ∀ {n : ℕ} (lam : Nat.Partition n) (q : K), IsUnit q → 0 < q →
    chi lam q + chi (conj lam) q = (dim lam : K) * (q - Ring.inverse q)

/-- Conjectural witness: the `n = 2` LP active-set transition at `δ_silver` physically
identifies the Color-Flavor-Locked transition density `ρ_c`.
-- Ref: [leitner2026] conj:color-superconductivity-borromean -/
class CSCSilverIsCFLTransition (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (δ_silver : K) where
  /-- Positivity of `δ_silver`. -/
  silver_pos : 0 < δ_silver
  /-- Silver quadratic relation `δ_silver² = 2·δ_silver + 1`. -/
  silver_sq : δ_silver ^ 2 = 2 * δ_silver + 1
  /-- The substrate-density correspondence `q ↦ ρ`. -/
  rho : K → K
  /-- The CFL transition density `ρ_c`. -/
  rho_c : K
  /-- **The conjecture**: `q = δ_silver` maps to `ρ_c`. -/
  holds : rho δ_silver = rho_c

/-- Conjectural witness: the bar-image `φ²` of the deconfinement boundary `q_gold = 1/φ²`
predicts a `CFL → gCFL` phase boundary at `q = φ²`.
-- Ref: [leitner2026] conj:bar-mirror-cfl-gcfl-transition -/
class BarMirrorPhi2CFLgCFLTransition (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (φ : K) where
  /-- Positivity of `φ`. -/
  phi_pos : 0 < φ
  /-- Golden quadratic relation `φ² = φ + 1`. -/
  phi_sq : φ ^ 2 = φ + 1
  /-- The `CFL → gCFL` phase boundary as a value of the substrate modulus `q`. -/
  q_boundary : K
  /-- **The conjecture**: the boundary lies at `q = φ²`. -/
  holds : q_boundary = φ ^ 2

/-! ## SDP degeneracy at cost-coincidence points -/

/-- The `n = 2` LP objective is constant along the feasible simplex `x_1 + x_2 = n_target`
at `q = δ_silver`. -/
theorem n2_lp_degenerate_at_silver {δ_silver : K}
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver) (n_target : K) :
    let x_a : K × K := (n_target, 0)
    let x_b : K × K := (0, n_target)
    t1_n2 δ_silver * x_a.1 + t2_n2 δ_silver * x_a.2 =
    t1_n2 δ_silver * x_b.1 + t2_n2 δ_silver * x_b.2 := by
  show t1_n2 δ_silver * n_target + t2_n2 δ_silver * 0 =
       t1_n2 δ_silver * 0 + t2_n2 δ_silver * n_target
  rw [(cost_coincidence_iff_hecke_scalar_two hδs_pos).mpr (delta_silver_hecke_scalar hδs)]
  ring

/-- Conjectural witness: cost-coincidence points are the loci of SDP degeneracy on the
metallic ladder `δ_k` (`k ≤ n`).
-- Ref: [leitner2026] conj:sdp-degeneracy-metallic-locus -/
class SDPDegeneracyDetectsMetallic (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] where
  /-- `IsDegenerate n q` — the `n`-strand LP's optimal face has positive dimension at `q`. -/
  IsDegenerate : ℕ → K → Prop
  /-- **The bridge hypothesis**: at `n = 2`, degeneracy is cost coincidence. -/
  degenerate_two : ∀ q : K, 0 < q → (IsDegenerate 2 q ↔ t1_n2 q = t2_n2 q)
  /-- **The conjecture**: every degenerate locus is a metallic root `δ_k` (`k ≤ n`). -/
  holds : ∀ (n : ℕ) (q : K), 0 < q → IsDegenerate n q →
    ∃ k, k ≤ n ∧ q ^ 2 = (k : K) * q + 1

/-- **Derived `n = 2` SDP-degeneracy characterization** (`IsDegenerate 2 q ↔ q = δ_silver`),
proved from `degenerate_two` composed with `silver_lp_coincidence` without using `holds`. -/
theorem sdp_degenerate_locus_two [S : SDPDegeneracyDetectsMetallic K]
    {q δ_silver : K} (hu : IsUnit q) (hq : 0 < q)
    (hδs : δ_silver ^ 2 = 2 * δ_silver + 1) (hδs_pos : 0 < δ_silver) :
    S.IsDegenerate 2 q ↔ q = δ_silver :=
  (S.degenerate_two q hq).trans (silver_lp_coincidence hu hq hδs hδs_pos)

end QOU.AlgebraicSubstrate.MetallicLPIdentities
