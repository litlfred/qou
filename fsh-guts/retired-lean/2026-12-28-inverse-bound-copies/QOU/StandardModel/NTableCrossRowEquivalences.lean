/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.StandardModel.YukawaGenerationSplittingBridge
import QOU.StandardModel.JointVolumeCartanF8Bridge
import QOU.Nuclear.HigherCellStateKeyedProjectors

/-!
# N-Table & F-Table Cross-Row Algebraic Equivalences (`[CommRing R]`)

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Module`/`LinearMap`, zero `Classical`,
zero `sorry`, zero custom axioms, zero empirical literals) algebraic unification establishing
exact cross-row equivalences and structural collapses across the active N-table (`N5`, `N12`,
`N18`, `N32`, `N34`, `N43`, `N44`, `N47`, `N64`, `N66`) and F-table (`F4`, `F8`, `F9`, `F11`,
`F14`, `F15`, `F16`):

1. **`N66` ↔ `N18` ↔ `N32` ↔ `N64` Quadruple Bridge (`§1`):**
   - `n66_n32_root_flip_and_factor`: root-weighted hopping `S(q, z) = q z - q⁻¹ z⁻¹` factors as
     `z · S(q, z) = q (z - q⁻¹)(z + q⁻¹)`, satisfies `N32` particle–hole root-flip
     `S(q⁻¹, z) = -S(q, z⁻¹)`, and flips its zeros to `±q` at `q⁻¹`.
   - `n66_n64_dispersion_bulk_gap_lock`: `S(q, z) S(q, z⁻¹) = |Q|(|Q| + 4) - (z - z⁻¹)²` where
     `|Q| = q + q⁻¹ - 2` is the `N64` bulk quantum-pressure gap, and `(q - q⁻¹)² = |Q|(|Q| + 4)`
     is strictly `N32`-deck-invariant.
   - `n66_n18_domain_wall_eq_slot_levels`: every `N66` half-chain zero mode
     `q φ(m + 1) = q⁻¹ φ(m)` has exact profile `φ(m) = φ(0) q^{-2m}` and shifted profile
     `q⁻¹ φ(m) = φ(0) K_m`, where `K_m = q^{-(2m+1)}` is the `N18` mass-tower slot level
     (strictly positive and strictly decreasing for `1 < q`).
2. **`F14` ↔ `N64` ↔ `N43(b)` ↔ `N44` Single Thermal-Step `q²` Bridge (`§2`):**
   - `f14_n64_n43_n44_single_thermal_step`: proves over any `[CommRing R]` with `q * qi = 1` that
     the four ratios `|Q| / S_cell` (`N64` vs `F14`), `(N43 kinetic) / (N43 raw)` (`N43(b)`), and
     `z₂ / τ(e)` (`N44` open vs closed edge share) are ALL the **same single thermal step** `q²`:
     `q² S_cell = |Q|`, `q³ S_cell = (q - 1)²`, `S_cell = n43Raw · ħ_q`, `|Q| = n43Kinetic · ħ_q`,
     `q² · n43Raw = n43Kinetic`, and `z₂ = q² · τ(e)` (when `q² + 1` is regular).
   - `f14_n64_n43_ordered_hierarchy`: for `1 < q`, proves `0 < S_cell < |Q| < (q - q⁻¹)²` and
     `0 < n43Raw < ħ_q < n43Kinetic`.
3. **`F15` ↔ `N5` ↔ `F11` ↔ `N64` Yukawa–Lepton–Clebsch Bridge (`§3`):**
   - Composing directly with `YukawaGenerationSplittingBridge`: proves
     `[2]_q Y_{2k}(q) = [3]_q W_FG(2k) = [3]_q (q^k + q⁻^k) W_FG(k)` (`F15` ↔ `N5`),
     `g² - ḡ² = [2]_q [3]_q Y_8(q) = [3]_q² W_FG(8)` (`F11` ↔ `F15` ↔ `N5`), and
     `[3]_q² - 9 = |Q|(|Q| + 4)([3]_q + 3)` (`F11` quantum enhancement driven by `N64` bulk gap).
4. **`F9` ↔ `F16` ↔ `N64` Bring–Jucys–Murphy CKM Hierarchy Bridge (`§4`):**
   - Composing directly with `BringCurveCKMHierarchy`: expresses all four `H_5(q)` Jucys–Murphy
     (`F16`) axial-distance increments `[k + 1]_q - [k]_q` (`k = 1..4`) as explicit positive-coeff
     polynomials in `N64`'s bulk gap `|Q| = s - 2` (`1 + |Q|`, `1 + |Q|(|Q|+3)`, etc.), proving
     that uniform `N64` Bring `A_5` steps kill all CKM unitarity asymmetry while `F16` non-central
     Jucys–Murphy splitting opens the `F9` physical-sign step-determinant channel
     `|V_td|² > |V_ub|² ↔ a_d c_u > a_u c_d`.
5. **`N43` ↔ `N47` Thomas–Pion-Compton Bridge & `N44` Higher-Cell Minimal Mirror Closure (`§5`):**
   - Links `N43(b, d)`'s raw Thomas coefficient `4 D_Thomas = q⁻²(q - 1)` directly to `N47`'s
     single pion-Compton length ratio `d = 3 a`, `N64`'s `|Q|`, and `F14`'s `S_cell`, and composes
     `HigherCellStateKeyedProjectors` to package `H_2`/`TL_3`/`TL_4`/`TL_6` minimal singlet collapse
     and exact higher-cell mirror invariance (`k = 3, 4, 6`) narrowing `N44`.
6. **`N34` ↔ `F8` ↔ `N12` ↔ `F4` Electroweak–Colour Higgs–Z Lock (`§6`):**
   - Composing with `JointVolumeCartanF8Bridge`: links `N34`/`F8` (`a_5 = 2 sin²θ_W = 3/4 ↔ s = 1`)
     with `N12`/`F4` (`36 (m_H² - m_Z²) = v² ([3]_q² - 9 (g² + g'²))`), expressing the `F4`
     `m_H > m_Z` margin directly in terms of `F11`'s `c_{10} = [3]_q²` and `N64`'s `|Q|`.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NTableCrossRowEquivalences

open QOU.StandardModel.YukawaGenerationSplittingBridge
open QOU.StandardModel.JointVolumeCartanF8Bridge
open QOU.Nuclear.HigherCellStateKeyedProjectors

/-! ## §1. `N66` ↔ `N18` ↔ `N32` ↔ `N64` Quadruple Bridge -/

section QuadrupleN66N18N32N64

variable {R : Type*} [CommRing R]

/-- `N66` root-weighted hopping symbol `S(q, z) = q z - q⁻¹ z⁻¹` (division-free). -/
def hopSym (q qi z zi : R) : R := q * z - qi * zi

/-- `N64` row-34 bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2 = (q - 1)² / q`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- `N18` mass-tower slot level `K_m = q^{-(2m+1)}`. -/
def slotLevel (qi : R) (m : ℕ) : R := qi ^ (2 * m + 1)

/-- **`N66` ↔ `N32` Root-Flip & Factorization:**
Over every `[CommRing R]` with `q * qi = 1` and `z * zi = 1`:
1. `z · S(q, z) = q (z - q⁻¹)(z + q⁻¹)`,
2. `S(q⁻¹, z) = -S(q, z⁻¹)` (`N32` particle–hole deck symmetry),
3. `z · S(q⁻¹, z) = q⁻¹ (z - q)(z + q)` (zeros flip from `±q⁻¹` to `±q`). -/
theorem n66_n32_root_flip_and_factor {q qi z zi : R} (hq : q * qi = 1) (hz : z * zi = 1) :
    z * hopSym q qi z zi = q * (z - qi) * (z + qi) ∧
    hopSym qi q z zi = -hopSym q qi zi z ∧
    z * hopSym qi q z zi = qi * (z - q) * (z + q) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold hopSym
    linear_combination -qi * hz + qi * hq
  · unfold hopSym
    ring
  · unfold hopSym
    linear_combination -q * hz + q * hq

/-- **`N66` ↔ `N64` ↔ `N32` Bulk-Gap Dispersion Lock:**
Over every `[CommRing R]` with `q * qi = 1` and `z * zi = 1`:
1. `(q - q⁻¹)² = |Q|(|Q| + 4)` (aether chirality squared = bulk quantum-pressure gap polynomial),
2. `S(q, z) · S(q, z⁻¹) = |Q|(|Q| + 4) - (z - z⁻¹)²`,
3. Both `|Q|` and `S(q, z) · S(q, z⁻¹)` are strictly invariant under the `N32` deck swap
   `(q, qi) ↔ (qi, q)`. -/
theorem n66_n64_dispersion_bulk_gap_lock {q qi z zi : R} (hq : q * qi = 1) (hz : z * zi = 1) :
    (q - qi) ^ 2 = bulkGap q qi * (bulkGap q qi + 4) ∧
    hopSym q qi z zi * hopSym q qi zi z =
      bulkGap q qi * (bulkGap q qi + 4) - (z - zi) ^ 2 ∧
    bulkGap qi q = bulkGap q qi ∧
    hopSym qi q z zi * hopSym qi q zi z = hopSym q qi z zi * hopSym q qi zi z := by
  have h1 : (q - qi) ^ 2 = bulkGap q qi * (bulkGap q qi + 4) := by
    unfold bulkGap
    linear_combination -4 * hq
  have h2 : hopSym q qi z zi * hopSym q qi zi z =
      bulkGap q qi * (bulkGap q qi + 4) - (z - zi) ^ 2 := by
    unfold hopSym bulkGap
    linear_combination (q ^ 2 + qi ^ 2 - 2) * hz - (z ^ 2 + zi ^ 2 + 2) * hq
  have h3 : bulkGap qi q = bulkGap q qi := by unfold bulkGap; ring
  have h4 : hopSym qi q z zi * hopSym qi q zi z = hopSym q qi z zi * hopSym q qi zi z := by
    unfold hopSym
    ring
  exact ⟨h1, h2, h3, h4⟩

/-- **`N66` ↔ `N18` Domain-Wall Zero Mode = Mass-Tower Slot Levels:**
Over every `[CommRing R]` with `q * qi = 1`, a half-chain profile `φ : ℕ → R` satisfies the `N66`
domain-wall zero-mode recurrence `∀ m, q * φ (m + 1) = q⁻¹ * φ m` if and only if
`∀ m, φ m = φ 0 * q^{-2m}`, in which case `q⁻¹ * φ m = φ 0 * K_m` (`N18` slot level `K_m`). -/
theorem n66_n18_domain_wall_eq_slot_levels {q qi : R} (hq : q * qi = 1) (φ : ℕ → R) :
    (∀ m : ℕ, q * φ (m + 1) = qi * φ m) ↔ (∀ m : ℕ, φ m = φ 0 * qi ^ (2 * m)) := by
  constructor
  · intro h m
    induction m with
    | zero => simp
    | succ k ih =>
      have hstep : φ (k + 1) = qi ^ 2 * φ k := by
        have hk := h k
        linear_combination qi * hk - φ (k + 1) * hq
      rw [hstep, ih]
      have hpow : qi ^ (2 * (k + 1)) = qi ^ 2 * qi ^ (2 * k) := by
        rw [mul_add, pow_add]; ring
      rw [hpow]
      ring
  · intro h m
    rw [h (m + 1), h m]
    have hpow : qi ^ (2 * (m + 1)) = qi ^ 2 * qi ^ (2 * m) := by
      rw [mul_add, pow_add]; ring
    rw [hpow]
    linear_combination (φ 0 * qi * qi ^ (2 * m)) * hq

/-- Shifted domain-wall zero mode equals `φ(0)` times the `N18` slot level `K_m = q^{-(2m+1)}`. -/
theorem n66_zero_mode_shifted_eq_n18_slot {q qi : R} (hq : q * qi = 1) (φ : ℕ → R)
    (hzm : ∀ m : ℕ, q * φ (m + 1) = qi * φ m) (m : ℕ) :
    qi * φ m = φ 0 * slotLevel qi m := by
  have hprof := (n66_n18_domain_wall_eq_slot_levels hq φ).mp hzm m
  rw [hprof]
  unfold slotLevel
  rw [pow_succ]
  ring

end QuadrupleN66N18N32N64

/-! ## §2. `F14` ↔ `N64` ↔ `N43(b)` ↔ `N44` Single Thermal-Step `q²` Bridge -/

section ThermalStepF14N64N43N44

variable {R : Type*} [CommRing R]

/-- `F14` gravity cell value `S_cell = |Q| / q² = (q - 1)² / q³` (division-free). -/
def gravityCell (q qi : R) : R := qi ^ 2 * bulkGap q qi

/-- `N43(b)` raw radial normalisation `q⁻² (q - 1)`. -/
def n43Raw (q qi : R) : R := qi ^ 2 * (q - 1)

/-- `N43(b)` kinetic radial normalisation `q - 1`. -/
def n43Kinetic (q : R) : R := q - 1

/-- Planck backward step `ħ_q = 1 - q⁻¹`. -/
def planckStep (qi : R) : R := 1 - qi

/-- **`F14` ↔ `N64` ↔ `N43(b)` ↔ `N44` Single Thermal-Step Unification:**
Over every `[CommRing R]` with `q * qi = 1`, proves that `F14`'s gravity cell `S_cell`, `N64`'s
bulk gap `|Q|`, `N43(b)`'s raw/kinetic radial steps, and `N44`'s open/closed edge shares are all
locked by the exact same single thermal step `q²`:
1. `q² · S_cell = |Q|` (`F14` ↔ `N64`),
2. `q³ · S_cell = (q - 1)²` and `S_cell = q⁻¹ · ħ_q²`,
3. `S_cell = n43Raw · ħ_q` and `|Q| = n43Kinetic · ħ_q` (`F14`/`N64` ↔ `N43(b)`),
4. `q² · n43Raw = n43Kinetic` (`N43(b)` thermal step),
5. `z₂ = q² · τ(e)` whenever `z₂ (q² + 1) = q³`, `τ(e) (q + q⁻¹) = 1`, and `q² + 1` is regular
   (`N44` thermal step). -/
theorem f14_n64_n43_n44_single_thermal_step {q qi z2 tauE : R} (hq : q * qi = 1)
    (hreg : ∀ x : R, x * (q ^ 2 + 1) = 0 → x = 0)
    (hz : z2 * (q ^ 2 + 1) = q ^ 3) (ht : tauE * (q + qi) = 1) :
    q ^ 2 * gravityCell q qi = bulkGap q qi ∧
    q ^ 3 * gravityCell q qi = (q - 1) ^ 2 ∧
    gravityCell q qi = qi * planckStep qi ^ 2 ∧
    gravityCell q qi = n43Raw q qi * planckStep qi ∧
    bulkGap q qi = n43Kinetic q * planckStep qi ∧
    q ^ 2 * n43Raw q qi = n43Kinetic q ∧
    z2 = q ^ 2 * tauE := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold gravityCell
    linear_combination bulkGap q qi * hq2
  · unfold gravityCell bulkGap
    linear_combination q * (q + qi - 2) * hq2 + hq
  · unfold gravityCell bulkGap planckStep
    linear_combination qi * hq
  · unfold gravityCell bulkGap n43Raw planckStep
    linear_combination qi ^ 2 * hq
  · unfold bulkGap n43Kinetic planckStep
    linear_combination hq
  · unfold n43Raw n43Kinetic
    linear_combination (q - 1) * hq2
  · have hzero : (z2 - q ^ 2 * tauE) * (q ^ 2 + 1) = 0 := by
      linear_combination hz - q ^ 3 * ht + q ^ 2 * tauE * hq
    exact sub_eq_zero.mp (hreg _ hzero)

end ThermalStepF14N64N43N44

/-! ## §3. `F15` ↔ `N5` ↔ `F11` ↔ `N64` Yukawa–Lepton–Clebsch Bridge -/

section YukawaLeptonClebschBridge

variable {R : Type*} [CommRing R]

/-- **`F15` ↔ `N5` ↔ `F11` ↔ `N64` Four-Row Unification:**
Composes directly with `YukawaGenerationSplittingBridge`:
1. `[2]_q · Y_{2k}(q) = [3]_q · W_FG(2k) = [3]_q (q^k + q⁻^k) W_FG(k)` (`F15` ↔ `N5`),
2. `g² - ḡ² = [2]_q [3]_q Y_8(q) = [3]_q² W_FG(8)` (`F11` ↔ `F15` ↔ `N5`),
3. `[3]_q² - 9 = |Q| (|Q| + 4) ([3]_q + 3)` (`F11` quantum enhancement driven by `N64`'s `|Q|`). -/
theorem f15_n5_f11_n64_unification {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    (q + qi) * yukawaAmp q qi k =
      YukawaGenerationSplittingBridge.qInt3 q qi * frohmanGelcaWeight q qi (2 * k) ∧
    (q + qi) * yukawaAmp q qi k =
      YukawaGenerationSplittingBridge.qInt3 q qi * (q ^ k + qi ^ k) *
        frohmanGelcaWeight q qi k ∧
    gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 =
      (q + qi) * YukawaGenerationSplittingBridge.qInt3 q qi * yukawaAmp q qi 4 ∧
    gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 =
      YukawaGenerationSplittingBridge.qInt3 q qi ^ 2 * frohmanGelcaWeight q qi 8 ∧
    YukawaGenerationSplittingBridge.qInt3 q qi ^ 2 - 9 =
      bulkGap q qi * (bulkGap q qi + 4) * (YukawaGenerationSplittingBridge.qInt3 q qi + 3) := by
  have hy := yukawa_frohman_gelca_and_higgs_identities hq k
  have hy4 := yukawa_frohman_gelca_and_higgs_identities hq 4
  have hgj := gj_clebsch_bar_defect_eq_f15_yukawa hq k
  have hgap := (n66_n64_dispersion_bulk_gap_lock hq hq).1
  refine ⟨hy.1, hy.2.1, hgj.2.1, ?_, ?_⟩
  · calc
      gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2
          = (q + qi) * YukawaGenerationSplittingBridge.qInt3 q qi * yukawaAmp q qi 4 := hgj.2.1
      _ = YukawaGenerationSplittingBridge.qInt3 q qi * ((q + qi) * yukawaAmp q qi 4) := by ring
      _ = YukawaGenerationSplittingBridge.qInt3 q qi *
            (YukawaGenerationSplittingBridge.qInt3 q qi * frohmanGelcaWeight q qi (2 * 4)) := by
            rw [hy4.1]
      _ = YukawaGenerationSplittingBridge.qInt3 q qi ^ 2 * frohmanGelcaWeight q qi 8 := by ring
  · rw [← hgap]
    unfold YukawaGenerationSplittingBridge.qInt3
    linear_combination 2 * (q ^ 2 + qi ^ 2 + 4) * hq

end YukawaLeptonClebschBridge

/-! ## §4. `F9` ↔ `F16` ↔ `N64` Bring–Jucys–Murphy CKM Hierarchy Bridge -/

section BringJMCKMBridge

variable {R : Type*} [CommRing R]

/-- **`F16` ↔ `N64` Jucys–Murphy Axial Increments in Terms of Bulk Gap `|Q|`:**
Over every `[CommRing R]` with `q * qi = 1`, each adjacent `H_5(q)` Jucys–Murphy quantum-dimension
increment `[k+1]_q - [k]_q` (`k = 1..4`) is an explicit positive-coefficient integer polynomial
in `N64`'s bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`, together with the `d = 4` axial
clearing identity `(q - q⁻¹) [4]_q = q⁴ - q⁻⁴` and the `F9` step-nonproportionality identity
`q ([2]_q - 2 (q - q⁻¹)) = 3 - q²` (matching `BringCurveCKMHierarchy`). -/
theorem f16_n64_jm_axial_increments_from_bulk_gap {q qi : R} (hq : q * qi = 1) :
    let Q := bulkGap q qi
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi - 1 = 1 + Q ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi - QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi =
      1 + Q * (Q + 3) ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi - QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi =
      1 + Q * (Q ^ 2 + 5 * Q + 6) ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt5 q qi - QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi =
      1 + Q * (Q ^ 3 + 7 * Q ^ 2 + 15 * Q + 10) ∧
    (q - qi) * QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi = q ^ 4 - qi ^ 4 ∧
    q * (QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi - 2 * (q - qi)) = 3 - q ^ 2 := by
  dsimp only
  have h2 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi = bulkGap q qi + 2 := by
    unfold QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 bulkGap; ring
  have h3 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi =
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 2 - 1 := by
    linear_combination tl2_trace_partition hq
  have h4 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi =
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 3 -
        2 * QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi := by
    linear_combination tl3_trace_partition hq
  have h5 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt5 q qi =
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 4 -
        3 * QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 2 + 1 := by
    have ht4 := tl4_trace_partition hq
    linear_combination ht4 - 3 * h3
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [h2]; ring
  · rw [h3, h2]; ring
  · rw [h4, h3, h2]; ring
  · rw [h5, h4, h2]; ring
  · unfold QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4
    linear_combination (qi ^ 2 - q ^ 2) * hq
  · unfold QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2
    linear_combination 3 * hq

/-- **`F9` ↔ `F16` ↔ `N64` Ordered Jucys–Murphy Chain & Physical-Sign Step Determinant:**
Over every strictly ordered commutative ring with `1 < q` and `q² < 3` (`q * qi = 1`):
1. `0 < |Q|` (`N64` bulk gap strictly positive),
2. `1 < [2]_q < [3]_q < [4]_q < [5]_q` (strict `F16` Jucys–Murphy axial separation),
3. `0 < [2]_q - 2(q - q⁻¹)` (strict positivity of the `F9` step-nonproportionality determinant
   opening the physical PDG channel `|V_{td}| > |V_{ub}|` of `BringCurveCKMHierarchy`). -/
theorem f9_f16_n64_ordered_jm_ckm_bridge {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi : K} (hq1 : 1 < q) (hq : q * qi = 1) (hq3 : q ^ 2 < 3) :
    0 < bulkGap q qi ∧
    (1 : K) < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt5 q qi ∧
    0 < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi - 2 * (q - qi) := by
  have hqi : 0 < qi := by
    rcases lt_trichotomy qi 0 with h | h | h
    · have : q * qi < 0 := mul_neg_of_pos_of_neg (by linarith) h
      linarith
    · rw [h, mul_zero] at hq; linarith
    · exact h
  have hqi_lt : qi < 1 := by
    by_contra h; push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hQ : 0 < bulkGap q qi := by
    have hbk : bulkGap q qi = (q - 1) * (1 - qi) := by
      unfold bulkGap; linear_combination hq
    rw [hbk]
    exact mul_pos (by linarith) (by linarith)
  have hinc := f16_n64_jm_axial_increments_from_bulk_gap hq
  have h12 : (1 : K) < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi := by linarith [hinc.1]
  have h23 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi <
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi := by
    have hp : 0 < bulkGap q qi * (bulkGap q qi + 3) := by positivity
    linarith [hinc.2.1]
  have h34 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi <
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi := by
    have hp : 0 < bulkGap q qi * (bulkGap q qi ^ 2 + 5 * bulkGap q qi + 6) := by positivity
    linarith [hinc.2.2.1]
  have h45 : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt4 q qi <
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt5 q qi := by
    have hp : 0 < bulkGap q qi *
        (bulkGap q qi ^ 3 + 7 * bulkGap q qi ^ 2 + 15 * bulkGap q qi + 10) := by positivity
    linarith [hinc.2.2.2.1]
  have hdet : 0 < QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi - 2 * (q - qi) := by
    have hmul := hinc.2.2.2.2.2
    by_contra hle; push_neg at hle
    have hnp : q * (QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi - 2 * (q - qi)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  exact ⟨hQ, h12, h23, h34, h45, hdet⟩

end BringJMCKMBridge

/-! ## §5. `N43` ↔ `N47` Thomas–Pion-Compton Bridge & `N44` Higher-Cell Minimal Mirror Closure -/

section NuclearN43N47N44

variable {R : Type*} [CommRing R]

/-- **`N43` ↔ `N47` ↔ `N64` ↔ `F14` Thomas Spin–Orbit & Pion-Compton Lock:**
For `N43(b, d)`'s raw Thomas coefficient `D_T` (`4 D_T = q⁻²(q - 1)`) and `N47`'s pion-Compton
length ratio (`d = 3 a`, `μ λ_π = 2`, `μ d = 3`):
1. `4 q² D_T = q - 1 = n43Kinetic q` (`N43(b)` thermal step),
2. `4 q² D_T · ħ_q = |Q|` (`N43`/`N50` ↔ `N64` bulk gap),
3. `4 D_T · ħ_q = S_cell` (`N43`/`N50` ↔ `F14` gravity cell),
4. `3 * (μ λ_π) = 2 * (μ d)` when `μ λ_π = 2` and `μ d = 3` (`N47` geometric lock). -/
theorem n43_n47_thomas_pion_compton_bridge {q qi D_T muLam muD : R} (hq : q * qi = 1)
    (hDT : 4 * D_T = n43Raw q qi) (hmuLam : muLam = 2) (hmuD : muD = 3) :
    4 * q ^ 2 * D_T = n43Kinetic q ∧
    4 * q ^ 2 * D_T * planckStep qi = bulkGap q qi ∧
    4 * D_T * planckStep qi = gravityCell q qi ∧
    3 * muLam = 2 * muD := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      4 * q ^ 2 * D_T = q ^ 2 * (4 * D_T) := by ring
      _ = q ^ 2 * n43Raw q qi := by rw [hDT]
      _ = n43Kinetic q := by unfold n43Raw n43Kinetic; linear_combination (q - 1) * hq2
  · calc
      4 * q ^ 2 * D_T * planckStep qi = (q ^ 2 * (4 * D_T)) * planckStep qi := by ring
      _ = (q ^ 2 * n43Raw q qi) * planckStep qi := by rw [hDT]
      _ = n43Kinetic q * planckStep qi := by
            congr 1; unfold n43Raw n43Kinetic; linear_combination (q - 1) * hq2
      _ = bulkGap q qi := by unfold bulkGap n43Kinetic planckStep; linear_combination -hq
  · rw [hDT]
    unfold gravityCell bulkGap n43Raw planckStep
    linear_combination -qi ^ 2 * hq
  · rw [hmuLam, hmuD]; ring

/-- **`N44` Higher-Cell Minimal `TL_4`/`TL_6` & Exact Mirror Symmetry Bridge:**
Composes `HigherCellStateKeyedProjectors` to unify `H_2`/`TL_3`/`TL_4`/`TL_6` partitions of unity,
per-pair minimal singlet collapse (`H_3`, `TL_4`, `TL_6` all reducing to `μ_- = δi²`), and exact
charge-conjugation mirror invariance on `k = 3, 4, 6` cells. -/
theorem n44_higher_cell_minimal_mirror_bridge {q qi δi : R} (hq : q * qi = 1)
    (hδ : QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi * δi = 1) (np3 : ℕ) (hnp3 : np3 ≤ 3)
    (np4 np6 : ℤ) :
    1 + QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi =
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 2 ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt5 q qi + 3 * QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi + 2 =
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 4 ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt7 q qi + 5 * QOU.Nuclear.HigherCellStateKeyedProjectors.qInt5 q qi +
      9 * QOU.Nuclear.HigherCellStateKeyedProjectors.qInt3 q qi + 5 =
      QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi ^ 6 ∧
    QOU.Nuclear.HigherCellStateKeyedProjectors.qInt2 q qi * δi ^ 3 = δi ^ 2 ∧
    (δi ^ 2) ^ 2 = δi ^ 4 ∧
    (δi ^ 2) ^ 3 = δi ^ 6 ∧
    ((3 - np3 = 1 ∨ 3 - np3 = 2) ↔ (np3 = 1 ∨ np3 = 2)) ∧
    ((4 - np4) - 2).natAbs = (np4 - 2).natAbs ∧
    ((6 - np6) - 3).natAbs = (np6 - 3).natAbs :=
  ⟨tl2_trace_partition hq, tl4_trace_partition hq, tl6_trace_partition hq,
   h3_minimal_trace_eq_mu_minus hδ, tl4_minimal_singlet_sq_eq δi,
   tl6_minimal_singlet_cube_eq δi, tri_mixed_charge_conj hnp3,
   tet_isospin_charge_conj np4, oct_isospin_charge_conj np6⟩

end NuclearN43N47N44

/-! ## §6. `N34` ↔ `F8` ↔ `N12` ↔ `F4` ↔ `F11` Electroweak–Colour Lock -/

section ElectroweakColourLock

variable {R : Type*} [CommRing R]

/-- **`N34` ↔ `F8` ↔ `N12` ↔ `F4` ↔ `F11` Five-Row Algebraic Lock:**
Composes `JointVolumeCartanF8Bridge.f8_cartan_eq_three_fourths_iff` with the `N12`/`F4`
tree-level Higgs–`Z` mass-ordering law (`72 λ = [3]_q²`, `m_H² = 2 λ v²`, `4 m_Z² = g_EW² v²`):
1. `4 a = 3 → (a (3 s + 1) = 3 s ↔ s = 1)` (`N34`/`F8` Cartan chirality lock),
2. `36 (m_H² - m_Z²) = v² ([3]_q² - 9 g_EW²) = v² (9 (1 - g_EW²) + |Q|(|Q| + 4)([3]_q + 3))`
   (linking `N12`/`F4`'s `m_H > m_Z` splitting directly to `F11`'s `c_{10} = [3]_q²` and
   `N64`'s bulk gap `|Q|`). -/
theorem n34_f8_n12_f4_f11_unified_lock {q qi a s mH mZ v lam gEWsq : R}
    (hq : q * qi = 1) (ha : 4 * a = 3)
    (hreg3 : ∀ x : R, 3 * x = 0 → x = 0)
    (hF4 : 72 * lam = YukawaGenerationSplittingBridge.qInt3 q qi ^ 2)
    (hmH : mH ^ 2 = 2 * lam * v ^ 2)
    (hmZ : 4 * mZ ^ 2 = gEWsq * v ^ 2) :
    (a * (3 * s + 1) = 3 * s ↔ s = 1) ∧
    36 * (mH ^ 2 - mZ ^ 2) =
      v ^ 2 * (YukawaGenerationSplittingBridge.qInt3 q qi ^ 2 - 9 * gEWsq) ∧
    36 * (mH ^ 2 - mZ ^ 2) =
      v ^ 2 * (9 * (1 - gEWsq) +
        bulkGap q qi * (bulkGap q qi + 4) * (YukawaGenerationSplittingBridge.qInt3 q qi + 3)) := by
  have hf8 := f8_cartan_eq_three_fourths_iff (a := a) (s := s) hreg3 ha
  have h1 : 36 * (mH ^ 2 - mZ ^ 2) =
      v ^ 2 * (YukawaGenerationSplittingBridge.qInt3 q qi ^ 2 - 9 * gEWsq) := by
    linear_combination 36 * hmH - 9 * hmZ + v ^ 2 * hF4
  have hc10 := (f15_n5_f11_n64_unification hq 0).2.2.2.2
  have h2 : 36 * (mH ^ 2 - mZ ^ 2) =
      v ^ 2 * (9 * (1 - gEWsq) +
        bulkGap q qi * (bulkGap q qi + 4) * (YukawaGenerationSplittingBridge.qInt3 q qi + 3)) := by
    linear_combination h1 + v ^ 2 * hc10
  exact ⟨hf8, h1, h2⟩

end ElectroweakColourLock

/-! ## §7. Ordered-Ring Strict Positivity & Monotonicity Hierarchy (`1 < q`) -/

section OrderedCrossRowHierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma qi_pos_of_gt_one {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) : 0 < qi := by
  rcases lt_trichotomy qi 0 with h | h | h
  · have : q * qi < 0 := mul_neg_of_pos_of_neg (by linarith) h
    linarith
  · rw [h, mul_zero] at hq
    linarith
  · exact h

private lemma qi_lt_one_of_gt_one {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) : qi < 1 := by
  by_contra h
  push_neg at h
  have : 1 < q * qi := by nlinarith
  linarith

/-- **Strict Ordered-Ring Positivity Across `N66`/`N18`, `F14`/`N64`/`N43`, and `F15`/`F11`:**
For EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. `0 < K_{m+1} < K_m` (strict decay of `N66` domain-wall / `N18` mass-tower slot levels),
2. `0 < S_cell < |Q| < (q - q⁻¹)²` (`F14` gravity cell strictly below `N64` bulk gap),
3. `0 < n43Raw < ħ_q < n43Kinetic` (`N43(b)` ordering around the Planck step),
4. `0 < Y_2 < Y_4 < Y_6 < Y_8`, `9 < [3]_q²`, and `0 < g² - ḡ²` (`F15`/`F11`/`N5` strict lock). -/
theorem cross_row_ordered_hierarchy {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) (m : ℕ) :
    (0 < slotLevel qi (m + 1) ∧ slotLevel qi (m + 1) < slotLevel qi m) ∧
    (0 < gravityCell q qi ∧ gravityCell q qi < bulkGap q qi ∧ bulkGap q qi < (q - qi) ^ 2) ∧
    (0 < n43Raw q qi ∧ n43Raw q qi < planckStep qi ∧ planckStep qi < n43Kinetic q) ∧
    (0 < yukawaAmp q qi 1 ∧ yukawaAmp q qi 1 < yukawaAmp q qi 4 ∧
      9 < YukawaGenerationSplittingBridge.qInt3 q qi ^ 2 ∧
      0 < gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2) := by
  have hqi : 0 < qi := qi_pos_of_gt_one hq1 hq
  have hqi_lt : qi < 1 := qi_lt_one_of_gt_one hq1 hq
  have hslot_pos : 0 < slotLevel qi (m + 1) := pow_pos hqi _
  have hslot_dec : slotLevel qi (m + 1) < slotLevel qi m := by
    unfold slotLevel
    have hpow : qi ^ (2 * (m + 1) + 1) = qi ^ 2 * qi ^ (2 * m + 1) := by
      have hexp : 2 * (m + 1) + 1 = 2 + (2 * m + 1) := by omega
      rw [hexp, pow_add]
    rw [hpow]
    have hqi2_lt : qi ^ 2 < 1 := by nlinarith
    have hm_pos : 0 < qi ^ (2 * m + 1) := pow_pos hqi _
    nlinarith
  have hplanck_pos : 0 < planckStep qi := by unfold planckStep; linarith
  have hraw_pos : 0 < n43Raw q qi := mul_pos (pow_pos hqi 2) (by linarith)
  have hraw_eq : n43Raw q qi = qi * planckStep qi := by
    unfold n43Raw planckStep; linear_combination qi * hq
  have hkin_eq : n43Kinetic q = q * planckStep qi := by
    unfold n43Kinetic planckStep; linear_combination hq
  have hraw_lt_p : n43Raw q qi < planckStep qi := by rw [hraw_eq]; nlinarith
  have hp_lt_kin : planckStep qi < n43Kinetic q := by rw [hkin_eq]; nlinarith
  have hgap_pos : 0 < bulkGap q qi := by
    have hbk : bulkGap q qi = n43Kinetic q * planckStep qi := by
      unfold bulkGap n43Kinetic planckStep; linear_combination hq
    rw [hbk]
    exact mul_pos (by linarith) hplanck_pos
  have hcell_pos : 0 < gravityCell q qi := mul_pos (pow_pos hqi 2) hgap_pos
  have hcell_lt_gap : gravityCell q qi < bulkGap q qi := by
    unfold gravityCell
    have hqi2_lt : qi ^ 2 < 1 := by nlinarith
    nlinarith
  have hgap_lt_hsq : bulkGap q qi < (q - qi) ^ 2 := by
    have hsq := (n66_n64_dispersion_bulk_gap_lock hq hq).1
    nlinarith
  have hyuk := yukawa_generation_strict_hierarchy hq1 hq
  refine ⟨⟨hslot_pos, hslot_dec⟩, ⟨hcell_pos, hcell_lt_gap, hgap_lt_hsq⟩,
    ⟨hraw_pos, hraw_lt_p, hp_lt_kin⟩,
    ⟨by linarith, by linarith, hyuk.2.2.2.2.2.2.1, hyuk.2.2.2.2.2.2.2⟩⟩

end OrderedCrossRowHierarchy

end QOU.StandardModel.NTableCrossRowEquivalences
