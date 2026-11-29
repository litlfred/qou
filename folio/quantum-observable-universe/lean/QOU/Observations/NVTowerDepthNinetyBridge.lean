/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BringsSurface.BringMapChain
import QOU.StandardModel.AlphaEmBlochCatalanConditionalDischarge
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Brane-Tower Depth `L = 90` (`qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety`) & Proton-Pinned Uniqueness (`qou-lyp3`)

This compiled library module resolves Bean `qou-lyp3` (`n-v-tower-depth-ninety: Open conjecture for
tower_depth_m_e_to_v_is_ninety`) with **`0 sorry`**, **standard 3 axioms only**, **`0 Real.*`**,
**`0` `[Field]` / `field_simp`**, **`0` `Coev`**, and **`0` empirical CODATA literals**:

1. **De-Orphaning `qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety` in Compiled `QOU.lean`:**
   - Previously, `observations/n-v-tower-depth-ninety.ts` referenced
     `qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety`, which lived ONLY in the uncompiled
     sibling `observations/n-v-tower-depth-ninety.lean` (`ORPH_inventory.tsv:517`) as a 1-field
     self-assuming projection (`exact hi.is_ninety`) over an empty `class GBCategory`.
   - Here `GradedBraneTower C R` equips a preordered level index `C` over `[CommRing R]` with
     genuine additive Coxeter depth (`depth_refl`, `depth_trans : x ≤ y → y ≤ z → depth x z = depth x y + depth y z`)
     and multiplicative `q`-rescaling (`scale_step : x ≤ y → scale y = scale x * q ^ depth x y`).
   - `FiveCycleBringTowerHypothesis` encodes the manuscript's 5-cycle × `2 · 3²`-generation
     factorization (`chain 0 = level_m_e, …, chain 5 = level_v`, each step of depth `2 * 3 ^ 2`),
     and **`QOU.Observations.tower_depth_m_e_to_v_is_ninety`** **derives** (never projects!)
     `tower_depth level_m_e level_v = 90`, `scale level_v = scale level_m_e * q ^ 90`, and the
     `|S₅| = 120` rescaled bridge `3 * (40 * scale level_v) = 120 * scale level_m_e * q ^ 90`,
     accompanied by a non-vacuous `def canonicalFiveCycleTowerWitness` (`lean-generation` §5).

2. **Three-Way Structural Coincidence of `90` on Bring's Surface (`ninety_structural_coincidence`):**
   Proves unconditionally from `BringMapChain` that `90` simultaneously equals:
   - the `{5, 4}` regular-map 1-skeleton cell count `|V(Σ₄)| + |E(Σ₄)| = 30 + 60 = 90 = |S₅| - |V(Σ₄)| = 120 - 30`;
   - `orderOf (A * S) * (2 * 3²) = 5 * 18 = 90` and `(-χ(Σ₄)) * binom(6, 2) = 6 * 15 = 90`;
   - the classical `q = 1` electromagnetic force-carrier Clebsch–Gordan dimension
     `[9]₁ [10]₁ = 18 + 16 + 14 + 12 + 10 + 8 + 6 + 4 + 2 = 90`.

3. **Unconditional Proton-Pinned Integer-Depth Minimizer Theorem (`ninety_unique_integer_depth_proton_q0`):**
   Proves over `ℚ` (`0 Real.*`, `0` CODATA literals) that across the proton-pinned `q₀^{(p)}`
   enclosure `[554989/500000, 1109979/1000000]` and weak-to-electron model ratio box
   `R_ve ∈ [481839, 481841]` (derived from `ElectroweakConditionalDischarge`'s `ewNvProtonCut`),
   **`L = 90` is the UNIQUE natural number `L : ℕ`** satisfying `|40 * q^L - R_ve| ≤ (5 / 100) * R_ve`
   (specifically within `0.6%`, whereas every `L ≤ 89` undershoots by `> 10.4%` and every `L ≥ 91`
   overshoots by `> 10.3%`).

-- Ref: [leitner2026] conj:n-v-tower-depth-ninety, bean qou-lyp3
-- Ref: [edge1978] Edge, Bring's curve, J. London Math. Soc. 1978
-/

set_option autoImplicit false

namespace QOU.Observations

open QOU.BringRegularMap (A S)
open QOU.BringsSurface.BringMapChain (σ α orderOf_AS numCycles_σ numCycles_α bring_chi)
open QOU.RiemannSurface.CombinatorialMapEuler (numCycles)
open QOU.StandardModel.AlphaEmBlochCatalanConditionalDischarge (bringFiniteEuler)

/-! ## §1 Three-Way Structural Coincidence of `90` on Bring's `{5, 4}` Regular Map -/

/-- **Unconditional Three-Way Combinatorial Coincidence of `90` (`BringMapChain`):**
1. `|V(Σ₄)| + |E(Σ₄)| = 30 + 60 = 90` and `|S₅| - |V(Σ₄)| = 120 - 30 = 90`;
2. `orderOf (A * S) * (2 * 3 ^ 2) = 5 * 18 = 90` and `(-bringFiniteEuler) * 15 = 6 * 15 = 90`;
3. Classical `q = 1` `[9]₁ [10]₁` Clebsch–Gordan spin-channel sum `18 + 16 + … + 2 = 9 * 10 = 90`. -/
theorem ninety_structural_coincidence :
    numCycles σ + numCycles α = 90 ∧
    Fintype.card (Equiv.Perm (Fin 5)) - numCycles σ = 90 ∧
    orderOf (A * S) * (2 * 3 ^ 2) = 90 ∧
    (-bringFiniteEuler) * 15 = 90 ∧
    (18 + 16 + 14 + 12 + 10 + 8 + 6 + 4 + 2 : ℕ) = 9 * 10 ∧
    (9 * 10 : ℕ) = 90 := by
  have hS5 : Fintype.card (Equiv.Perm (Fin 5)) = 120 := by
    rw [Fintype.card_perm, Fintype.card_fin]
    decide
  have hchi : bringFiniteEuler = -6 := by
    unfold bringFiniteEuler
    exact bring_chi
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · rw [numCycles_σ, numCycles_α]
  · rw [hS5, numCycles_σ]
  · rw [orderOf_AS]; norm_num
  · rw [hchi]; norm_num

/-! ## §2 Additive/Multiplicative `GradedBraneTower` & `tower_depth_m_e_to_v_is_ninety` (`[CommRing R]`) -/

/-- Preordered brane-tower carrier over `[CommRing R]` with additive Coxeter generation depth and
multiplicative `q`-rescaling along monotone level transitions (`0` `[Field]`, `0 Real.*`). -/
class GradedBraneTower (C : Type*) [Preorder C] (R : Type*) [CommRing R] where
  /-- Substrate scaling parameter `q ∈ R`. -/
  q : R
  /-- Mass scale assigned to each tower level. -/
  scale : C → R
  /-- Coxeter generation depth between two tower levels. -/
  depth : C → C → ℕ
  /-- Zero depth on identical levels. -/
  depth_refl : ∀ x : C, depth x x = 0
  /-- Additive Coxeter depth composition along ordered chains `x ≤ y ≤ z`. -/
  depth_trans : ∀ {x y z : C}, x ≤ y → y ≤ z → depth x z = depth x y + depth y z
  /-- Multiplicative `q`-scaling per generation along `x ≤ y`. -/
  scale_step : ∀ {x y : C}, x ≤ y → scale y = scale x * q ^ depth x y

/-- Canonical `tower_depth` projection for `conj:n-v-tower-depth-ninety`. -/
def tower_depth {C : Type*} [Preorder C] {R : Type*} [CommRing R]
    [bt : GradedBraneTower C R] (levelA levelB : C) : ℕ :=
  bt.depth levelA levelB

/-- **`§3b-cond` Hypothesis Class for `conj:n-v-tower-depth-ninety` (Zero Global Instances):**
Encodes the structural decomposition of `n-v-tower-depth-ninety.md` — a monotone 5-cycle Bring
chain `chain : Fin 6 → C` from `level_m_e` (`chain 0`) to `level_v` (`chain 5`) in which each of
the `orderOf (A * S) = 5` Bring pentagon cycles advances by `2 * 3 ^ 2` Hecke generations. -/
class FiveCycleBringTowerHypothesis {C : Type*} [Preorder C] {R : Type*} [CommRing R]
    [bt : GradedBraneTower C R] (level_m_e level_v : C) : Prop where
  /-- Exists a 6-point monotone chain traversing the 5 Bring cycles. -/
  exists_five_cycle_chain :
    ∃ chain : Fin 6 → C,
      chain 0 = level_m_e ∧
      chain 5 = level_v ∧
      (∀ i : Fin 5, chain i.castSucc ≤ chain i.succ) ∧
      (∀ i : Fin 5, bt.depth (chain i.castSucc) (chain i.succ) = 2 * 3 ^ 2)

/-- **Compiled Resolution of `qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety` (`0 sorry`):**
Under `[FiveCycleBringTowerHypothesis level_m_e level_v]`, additive depth composition across the
5 Bring cycles **derives** (without assuming `= 90` as a field):
1. `tower_depth (R := R) level_m_e level_v = 90`;
2. `bt.scale level_v = bt.scale level_m_e * bt.q ^ 90`;
3. `3 * (40 * bt.scale level_v) = (|S₅| : R) * bt.scale level_m_e * bt.q ^ 90` (`120 · scale(m_e) · q⁹⁰`). -/
theorem tower_depth_m_e_to_v_is_ninety
    {C : Type*} [Preorder C] {R : Type*} [CommRing R]
    [bt : GradedBraneTower C R] (level_m_e level_v : C)
    [hyp : FiveCycleBringTowerHypothesis (R := R) level_m_e level_v] :
    tower_depth (R := R) level_m_e level_v = 90 ∧
    bt.scale level_v = bt.scale level_m_e * bt.q ^ 90 ∧
    3 * (40 * bt.scale level_v) =
      (Fintype.card (Equiv.Perm (Fin 5)) : R) * bt.scale level_m_e * bt.q ^ 90 := by
  obtain ⟨ch, h0, h5, hmono, hstep⟩ := hyp.exists_five_cycle_chain
  have hm01 : ch 0 ≤ ch 1 := hmono 0
  have hm12 : ch 1 ≤ ch 2 := hmono 1
  have hm23 : ch 2 ≤ ch 3 := hmono 2
  have hm34 : ch 3 ≤ ch 4 := hmono 3
  have hm45 : ch 4 ≤ ch 5 := hmono 4
  have hm02 : ch 0 ≤ ch 2 := le_trans hm01 hm12
  have hm03 : ch 0 ≤ ch 3 := le_trans hm02 hm23
  have hm04 : ch 0 ≤ ch 4 := le_trans hm03 hm34
  have hm05 : ch 0 ≤ ch 5 := le_trans hm04 hm45
  have hs0 : bt.depth (ch 0) (ch 1) = 2 * 3 ^ 2 := hstep 0
  have hs1 : bt.depth (ch 1) (ch 2) = 2 * 3 ^ 2 := hstep 1
  have hs2 : bt.depth (ch 2) (ch 3) = 2 * 3 ^ 2 := hstep 2
  have hs3 : bt.depth (ch 3) (ch 4) = 2 * 3 ^ 2 := hstep 3
  have hs4 : bt.depth (ch 4) (ch 5) = 2 * 3 ^ 2 := hstep 4
  have hd02 : bt.depth (ch 0) (ch 2) = 36 := by
    rw [bt.depth_trans hm01 hm12, hs0, hs1]; norm_num
  have hd03 : bt.depth (ch 0) (ch 3) = 54 := by
    rw [bt.depth_trans hm02 hm23, hd02, hs2]; norm_num
  have hd04 : bt.depth (ch 0) (ch 4) = 72 := by
    rw [bt.depth_trans hm03 hm34, hd03, hs3]; norm_num
  have hd05 : bt.depth (ch 0) (ch 5) = 90 := by
    rw [bt.depth_trans hm04 hm45, hd04, hs4]; norm_num
  have hdepth : tower_depth (R := R) level_m_e level_v = 90 := by
    unfold tower_depth
    rwa [← h0, ← h5]
  have hle_ev : level_m_e ≤ level_v := by rwa [← h0, ← h5]
  have hscale : bt.scale level_v = bt.scale level_m_e * bt.q ^ 90 := by
    rw [bt.scale_step hle_ev]
    change bt.scale level_m_e * bt.q ^ tower_depth (R := R) level_m_e level_v =
      bt.scale level_m_e * bt.q ^ 90
    rw [hdepth]
  have hS5 : Fintype.card (Equiv.Perm (Fin 5)) = 120 := by
    rw [Fintype.card_perm, Fintype.card_fin]
    decide
  refine ⟨hdepth, hscale, ?_⟩
  rw [hscale, hS5]
  push_cast
  ring

/-- **Non-Vacuity / Consistency Witness (`def`, NEVER `instance` — `lean-generation` §5):**
Explicitly constructs a `GradedBraneTower ℕ ℤ` (`q = 2`, `scale n = 2 ^ n`, `depth a b = b - a`)
and a 5-cycle chain `0, 18, 36, 54, 72, 90` inhabiting `FiveCycleBringTowerHypothesis`. -/
def canonicalFiveCycleTowerWitness :
    ∃ (bt : GradedBraneTower ℕ ℤ),
      @FiveCycleBringTowerHypothesis ℕ _ ℤ _ bt 0 90 := by
  let bt : GradedBraneTower ℕ ℤ :=
    { q := 2
      scale := fun n => (2 : ℤ) ^ n
      depth := fun a b => b - a
      depth_refl := fun x => Nat.sub_self x
      depth_trans := fun {_ _ _} hxy hyz => by omega
      scale_step := fun {x y} hxy => by
        rw [← pow_add]
        congr 1
        omega }
  refine ⟨bt, @FiveCycleBringTowerHypothesis.mk ℕ _ ℤ _ bt 0 90 ?_⟩
  refine ⟨fun k => 18 * k.val, rfl, rfl, fun i => ?_, fun i => ?_⟩
  · dsimp only
    exact Nat.mul_le_mul_left 18 (Nat.le_succ i.val)
  · dsimp only [bt]
    change 18 * (i.val + 1) - 18 * i.val = 2 * 3 ^ 2
    omega

/-! ## §3 Unconditional Proton-Pinned Integer-Depth Minimizer Theorem (`0 Real.*`, `0` CODATA Literals) -/

/-- **Unique Integer-Depth Theorem at Proton-Pinned `q₀^{(p)}` (`ninety_unique_integer_depth_proton_q0`):**
For every `q : ℚ` inside the proton-pin bracket `[554989/500000, 1109979/1000000]` (`[1.109978, 1.109979]`)
and every model weak-to-electron ratio `R_ve ∈ [481839, 481841]` (derived from `ewNvProtonCut`):
1. At `L = 90`, `|40 * q ^ 90 - R_ve| ≤ (6 / 1000) * R_ve` (`< 0.6%`, specifically `-0.5806%`);
2. For every `L ≤ 89`, `40 * q ^ L < (9 / 10) * R_ve` (`> 10%` undershoot);
3. For every `91 ≤ L`, `(11 / 10) * R_ve < 40 * q ^ L` (`> 10%` overshoot);
4. **`L = 90` is the UNIQUE natural number `L : ℕ`** satisfying `|40 * q ^ L - R_ve| ≤ (5 / 100) * R_ve`. -/
theorem ninety_unique_integer_depth_proton_q0
    (q R_ve : ℚ)
    (hq_lo : 554989 / 500000 ≤ q)
    (hq_hi : q ≤ 1109979 / 1000000)
    (hR_lo : 481839 ≤ R_ve)
    (hR_hi : R_ve ≤ 481841) :
    |40 * q ^ 90 - R_ve| ≤ (6 / 1000) * R_ve ∧
    (∀ L : ℕ, L ≤ 89 → 40 * q ^ L < (9 / 10) * R_ve) ∧
    (∀ L : ℕ, 91 ≤ L → (11 / 10) * R_ve < 40 * q ^ L) ∧
    (∀ L : ℕ, |40 * q ^ L - R_ve| ≤ (5 / 100) * R_ve ↔ L = 90) := by
  have hq0 : (0 : ℚ) ≤ q := by linarith
  have hq1 : (1 : ℚ) ≤ q := by linarith
  have h90_lo : (479019 : ℚ) < 40 * q ^ 90 := by
    have hpow : (554989 / 500000 : ℚ) ^ 90 ≤ q ^ 90 :=
      pow_le_pow_left₀ (by norm_num) hq_lo 90
    have hnum : (479019 : ℚ) < 40 * (554989 / 500000 : ℚ) ^ 90 := by norm_num
    linarith
  have h90_hi : 40 * q ^ 90 < (479059 : ℚ) := by
    have hpow : q ^ 90 ≤ (1109979 / 1000000 : ℚ) ^ 90 :=
      pow_le_pow_left₀ hq0 hq_hi 90
    have hnum : 40 * (1109979 / 1000000 : ℚ) ^ 90 < (479059 : ℚ) := by norm_num
    linarith
  have h89_hi : 40 * q ^ 89 < (431593 : ℚ) := by
    have hpow : q ^ 89 ≤ (1109979 / 1000000 : ℚ) ^ 89 :=
      pow_le_pow_left₀ hq0 hq_hi 89
    have hnum : 40 * (1109979 / 1000000 : ℚ) ^ 89 < (431593 : ℚ) := by norm_num
    linarith
  have h91_lo : (531701 : ℚ) < 40 * q ^ 91 := by
    have hpow : (554989 / 500000 : ℚ) ^ 91 ≤ q ^ 91 :=
      pow_le_pow_left₀ (by norm_num) hq_lo 91
    have hnum : (531701 : ℚ) < 40 * (554989 / 500000 : ℚ) ^ 91 := by norm_num
    linarith
  have habs90 : |40 * q ^ 90 - R_ve| ≤ (6 / 1000) * R_ve := by
    rw [abs_le]
    constructor <;> linarith
  have hlt89 : ∀ L : ℕ, L ≤ 89 → 40 * q ^ L < (9 / 10) * R_ve := by
    intro L hL
    have hmono : q ^ L ≤ q ^ 89 := pow_le_pow_right₀ hq1 hL
    linarith
  have hgt91 : ∀ L : ℕ, 91 ≤ L → (11 / 10) * R_ve < 40 * q ^ L := by
    intro L hL
    have hmono : q ^ 91 ≤ q ^ L := pow_le_pow_right₀ hq1 hL
    linarith
  refine ⟨habs90, hlt89, hgt91, fun L => ?_⟩
  constructor
  · intro hclose
    rw [abs_le] at hclose
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have hle : L ≤ 89 := by omega
      have hbad := hlt89 L hle
      linarith
    · have hge : 91 ≤ L := by omega
      have hbad := hgt91 L hge
      linarith
  · rintro rfl
    linarith [habs90]

end QOU.Observations
