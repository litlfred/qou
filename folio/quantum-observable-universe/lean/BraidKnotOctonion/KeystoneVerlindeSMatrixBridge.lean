/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.WLambdaMTCLocalizationObligation
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import MathlibExt.ListSorted

set_option autoImplicit false

/-!
# Keystone residual (i): the DG bridge — Beasley–Witten localization ⇒ Verlinde S-matrix measure

`WLambdaMTCLocalizationObligation.lean` carries the residual-(i) obligation as a single raw field
`loc_matches : loc λ = d_q(λ)²/D²`. This file factors `loc_matches` through the modular S-matrix of
the Beasley–Witten Chern–Simons localization on the Seifert manifold `S³/2I` (the Poincaré homology
sphere):

* **DG side (gauge output):** the localization measure is `μ(λ) = S_{0λ}²` — the squared vacuum
  S-matrix row.
* **Bridge (this file, sorry-free):** `μ(λ) = S_{0λ}² = (d_λ/D)² = d_λ²/D²` — so `μ` **is** the
  Hecke Plancherel measure, discharging `BeasleyWittenLocalization.loc_matches` (`toBeasleyWitten`).

**Base ring (§7c, bean `qou-dk7p`).** Generic `{R : Type*} [Field R]` for `VerlindeModularData` and
the Plancherel bridge; `heckeVerlindeData` and `BWVacuumRowIsHecke` carry the global-dimension root
`D` (`0 < D`, `D² = ∑ d_q²`) explicitly with zero `Real.sqrt` imports. Non-vacuity of
`VerlindeModularData` is realized over `ℚ` on `Fin 4` (`1² + 1² + 1² + 1² = 2²`).

-- Ref: [bakalovkirillov2001] Lectures on Tensor Categories and Modular Functors (S-matrix vacuum row).
-- Ref: [beasleywitten2005] https://doi.org/10.4310/jdg/1143593746 — non-abelian CS localization.
-/

namespace QOU.BraidKnot.Keystone

open scoped BigOperators

/-- **Modular data of the Beasley–Witten / RT localization category.**
Carries the Hecke blocks, the categorical quantum dimension `qDim`, the global dimension `D`
(`D² = Σ qDim²`, `D ≠ 0`), and the vacuum S-matrix row `S0` (`S_{0λ} = d_λ/D`).

-- Ref: [bakalovkirillov2001] Lectures on Tensor Categories and Modular Functors.
-- Ref: [beasleywitten2005] https://doi.org/10.4310/jdg/1143593746 -/
class VerlindeModularData (R : Type*) [Field R] where
  /-- Partition index for the Hecke block `λ ⊢ n`. -/
  Part : Type*
  /-- The finite set of Hecke partition blocks. -/
  parts : Finset Part
  /-- The transpose involution `λ ↦ λ′`. -/
  conj : Part → Part
  /-- Blocks closed under transpose. -/
  conj_mem : ∀ p ∈ parts, conj p ∈ parts
  /-- The categorical quantum dimension `d_q(λ)`. -/
  qDim : Part → R
  /-- `d_q(λ′) = d_q(λ)` (`KeystoneC2QDimTranspose.qDim_conj`). -/
  qDim_conj : ∀ p ∈ parts, qDim (conj p) = qDim p
  /-- The global quantum dimension `D` (total dimension of the modular category). -/
  D : R
  /-- `D² = Σ_λ d_q(λ)²` — the defining global-dimension relation. -/
  D_sq : D ^ 2 = ∑ p ∈ parts, qDim p ^ 2
  /-- `D ≠ 0`. -/
  D_ne : D ≠ 0
  /-- The **vacuum S-matrix row** `S_{0λ}` — the Beasley–Witten / Verlinde localization output. -/
  S0 : Part → R
  /-- **Published modular-data identity** `S_{0λ} = d_λ/D`. -/
  S0_eq : ∀ p ∈ parts, S0 p = qDim p / D

namespace VerlindeModularData

variable {R : Type*} [Field R]

/-- **The Verlinde measure** `μ(λ) = S_{0λ}²` — the squared vacuum S-matrix row. -/
def verlindeMeasure (h : VerlindeModularData R) (p : h.Part) : R := h.S0 p ^ 2

/-- **The DG bridge (sorry-free): the localization measure IS the Hecke Plancherel measure.**
`μ(λ) = S_{0λ}² = (d_λ/D)² = d_λ²/D²`. -/
theorem verlindeMeasure_eq_plancherel (h : VerlindeModularData R) (p : h.Part) (hp : p ∈ h.parts) :
    h.verlindeMeasure p = h.qDim p ^ 2 / (∑ m ∈ h.parts, h.qDim m ^ 2) := by
  rw [verlindeMeasure, h.S0_eq p hp, div_pow, h.D_sq]

/-- `Σ qDim² ≠ 0` — from `D² = Σ qDim²` and `D ≠ 0`. -/
theorem sum_qDimSq_ne (h : VerlindeModularData R) : (∑ m ∈ h.parts, h.qDim m ^ 2) ≠ 0 := by
  rw [← h.D_sq]; exact pow_ne_zero 2 h.D_ne

/-- **The bridge discharges the residual-(i) obligation.** -/
def toBeasleyWitten (h : VerlindeModularData R) : BeasleyWittenLocalization R where
  Part := h.Part
  parts := h.parts
  conj := h.conj
  conj_mem := h.conj_mem
  qDim := h.qDim
  qDim_conj := h.qDim_conj
  globalDim_ne := h.sum_qDimSq_ne
  loc := h.verlindeMeasure
  loc_matches := h.verlindeMeasure_eq_plancherel

end VerlindeModularData

/-! ## Non-vacuity: the bridge is realized over `ℚ` (not conditional-on-`False`) -/

/-- **Non-vacuity model — the `4`-block pointed modular category over `ℚ`.**
Four simple objects `Fin 4` of quantum dimension `1`, non-trivial transpose involution
`i ↦ 3 - i`, rational global dimension `D = 2` (`D² = 4 = 1² + 1² + 1² + 1²`), vacuum row
`S_{0i} = 1/2`. Confirms `VerlindeModularData` is inhabited with zero `ℝ` completion. -/
instance verlindeData_four : VerlindeModularData ℚ where
  Part := Fin 4
  parts := Finset.univ
  conj := fun i => ⟨3 - i.1, by omega⟩
  conj_mem := fun _ _ => Finset.mem_univ _
  qDim := fun _ => 1
  qDim_conj := fun _ _ => rfl
  D := 2
  D_sq := by simp; norm_num
  D_ne := by norm_num
  S0 := fun _ => 1 / 2
  S0_eq := fun _ _ => by norm_num

/-! ## The Hecke side realizes the bridge (once the category identification is granted) -/

open QOU.MathlibExt.QPartitionCombinatorics QOU.BraidKnot.IdentityI

/-- **The Hecke q-dimensions realize `VerlindeModularData`** for `q > 1` on any conjugate-closed,
nonempty block set `P` given the global-dimension root `D` (`0 < D`, `D² = Σ d_q²`): take
`qDim := d_q`, `S0 := d_q / D`. -/
noncomputable def heckeVerlindeData
    (q : ℝ) (_hq : 1 < q) (P : Finset (List ℕ))
    (hsorted : ∀ l ∈ P, l.Sorted (· ≥ ·))
    (hconj : ∀ l ∈ P, Partition.conjugate l ∈ P)
    (_hP : P.Nonempty) (D : ℝ) (hD : 0 < D) (hDsq : D ^ 2 = ∑ m ∈ P, qDim q m ^ 2) :
    VerlindeModularData ℝ where
  Part := List ℕ
  parts := P
  conj := Partition.conjugate
  conj_mem := hconj
  qDim := qDim q
  qDim_conj := fun p hp => qDim_conj q p (hsorted p hp)
  D := D
  D_sq := hDsq
  D_ne := ne_of_gt hD
  S0 := fun p => qDim q p / D
  S0_eq := fun _ _ => rfl

/-- **The Hecke Verlinde data reproduces the residual-(i) localization with the S-matrix explicit.** -/
theorem heckeVerlindeData_loc
    (q : ℝ) (hq : 1 < q) (P : Finset (List ℕ))
    (hsorted : ∀ l ∈ P, l.Sorted (· ≥ ·))
    (hconj : ∀ l ∈ P, Partition.conjugate l ∈ P)
    (hP : P.Nonempty) (D : ℝ) (hD : 0 < D) (hDsq : D ^ 2 = ∑ m ∈ P, qDim q m ^ 2)
    (p : List ℕ) (hp : p ∈ P) :
    ((heckeVerlindeData q hq P hsorted hconj hP D hD hDsq).toBeasleyWitten).loc p
      = qDim q p ^ 2 / (∑ m ∈ P, qDim q m ^ 2) :=
  (heckeVerlindeData q hq P hsorted hconj hP D hD hDsq).verlindeMeasure_eq_plancherel p hp

/-! ## Residual (i), reduced to ONE precisely-stated open piece -/

/-- **The single open content of residual (i), precisely stated — the category identification.**
Carries the Beasley–Witten localization's vacuum S-matrix row `bwS0` as an abstract gauge datum
alongside the global-dimension root `D` (`0 < D`, `D² = Σ d_q²`), and states the open conjecture
`bwS0_eq_hecke : bwS0 l = qDim q l / D`. -/
class BWVacuumRowIsHecke (q : ℝ) (P : Finset (List ℕ)) where
  /-- Substrate regime `q > 1` (positivity of the Hecke q-dimensions). -/
  hq : 1 < q
  /-- The blocks are weakly-decreasing partitions. -/
  hsorted : ∀ l ∈ P, l.Sorted (· ≥ ·)
  /-- The blocks are closed under transpose. -/
  hconj : ∀ l ∈ P, Partition.conjugate l ∈ P
  /-- The block set is nonempty. -/
  hP : P.Nonempty
  /-- Positive global quantum dimension `D` (`D² = Σ d_q²`). -/
  D : ℝ
  /-- Positivity of `D`. -/
  D_pos : 0 < D
  /-- Global-dimension square relation `D² = Σ_{m ∈ P} d_q(m)²`. -/
  D_sq : D ^ 2 = ∑ m ∈ P, qDim q m ^ 2
  /-- **The gauge datum** — the BW localization's vacuum S-matrix row on the blocks. -/
  bwS0 : List ℕ → ℝ
  /-- **THE single open conjecture:** the gauge-defined vacuum S-matrix row equals `d_q(λ)/D`. -/
  bwS0_eq_hecke : ∀ l ∈ P, bwS0 l = qDim q l / D

namespace BWVacuumRowIsHecke

variable {q : ℝ} {P : Finset (List ℕ)}

/-- The modular tensor category built from the (conjectured) BW vacuum-row identification. -/
noncomputable def toVerlindeModularData (h : BWVacuumRowIsHecke q P) : VerlindeModularData ℝ where
  Part := List ℕ
  parts := P
  conj := Partition.conjugate
  conj_mem := h.hconj
  qDim := qDim q
  qDim_conj := fun p hp => qDim_conj q p (h.hsorted p hp)
  D := h.D
  D_sq := h.D_sq
  D_ne := ne_of_gt h.D_pos
  S0 := h.bwS0
  S0_eq := h.bwS0_eq_hecke

/-- **Residual (i) holds given the identification.** -/
noncomputable def bwLocalization (h : BWVacuumRowIsHecke q P) : BeasleyWittenLocalization ℝ :=
  h.toVerlindeModularData.toBeasleyWitten

/-- The BW localization measure equals the Hecke Plancherel measure `d_q²/D²`. -/
theorem bwLocalization_loc (h : BWVacuumRowIsHecke q P) (l : List ℕ) (hl : l ∈ P) :
    h.bwLocalization.loc l = qDim q l ^ 2 / (∑ m ∈ P, qDim q m ^ 2) :=
  h.toVerlindeModularData.verlindeMeasure_eq_plancherel l hl

end BWVacuumRowIsHecke

/-- **Non-vacuity — `BWVacuumRowIsHecke` is inhabitable** on `{[]}` (`qDim (3/2) [] = 1`, `D = 1`,
zero `Real.sqrt`). -/
noncomputable example : BWVacuumRowIsHecke (3 / 2) {[]} where
  hq := by norm_num
  hsorted := fun l hl => by
    rw [Finset.mem_singleton] at hl; subst hl; exact List.sorted_nil
  hconj := fun l hl => by
    rw [Finset.mem_singleton] at hl; subst hl
    change [] ∈ ({[]} : Finset (List ℕ))
    exact Finset.mem_singleton_self []
  hP := ⟨[], Finset.mem_singleton_self []⟩
  D := 1
  D_pos := by norm_num
  D_sq := by simp
  bwS0 := fun l => qDim (3 / 2) l / 1
  bwS0_eq_hecke := fun _ _ => rfl

end QOU.BraidKnot.Keystone
