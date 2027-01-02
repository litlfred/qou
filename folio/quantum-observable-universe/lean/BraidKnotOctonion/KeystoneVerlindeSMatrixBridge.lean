/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.WLambdaMTCLocalizationObligation
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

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

**Base ring (§7c, bean `qou-dk7p`).** Generic `{R : Type*} [CommRing R]` for `VerlindeModularData`
and the Plancherel bridge (owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM4xDJbaK6LpYSEf6ijmgE7u,
"Restate over a ring"): `D` is a unit (`D_unit`) and `S_{0λ} = d_λ · D⁻¹` with `Ring.inverse`
(`S0_eq_mul_inverse`). Over a field this is the original division form:
`VerlindeModularData.ofField` builds the class from `D ≠ 0` and `S_{0λ} = d_λ/D`, and
`VerlindeModularData.D_ne` / `.S0_eq` give those back; `heckeVerlindeData` and `BWVacuumRowIsHecke` carry the global-dimension root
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
class VerlindeModularData (R : Type*) [CommRing R] where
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
  /-- `D` is a unit (`D ≠ 0`, over a field). -/
  D_unit : IsUnit D
  /-- The **vacuum S-matrix row** `S_{0λ}` — the Beasley–Witten / Verlinde localization output. -/
  S0 : Part → R
  /-- **Published modular-data identity** `S_{0λ} = d_λ/D`, written `d_λ · Ring.inverse D`. -/
  S0_eq_mul_inverse : ∀ p ∈ parts, S0 p = qDim p * Ring.inverse D

namespace VerlindeModularData

section Ring

variable {R : Type*} [CommRing R]

/-- **The Verlinde measure** `μ(λ) = S_{0λ}²` — the squared vacuum S-matrix row. -/
def verlindeMeasure (h : VerlindeModularData R) (p : h.Part) : R := h.S0 p ^ 2

/-- **The DG bridge over a ring: the localization measure IS the Hecke Plancherel measure.**
`μ(λ) = S_{0λ}² = (d_λ · D⁻¹)² = d_λ² · (D²)⁻¹ = d_λ² · (Σ d_q²)⁻¹`. -/
theorem verlindeMeasure_eq_plancherel_mul_inverse (h : VerlindeModularData R) (p : h.Part)
    (hp : p ∈ h.parts) :
    h.verlindeMeasure p = h.qDim p ^ 2 * Ring.inverse (∑ m ∈ h.parts, h.qDim m ^ 2) := by
  rw [verlindeMeasure, h.S0_eq_mul_inverse p hp, mul_pow, Ring.inverse_pow, h.D_sq]

/-- `Σ qDim²` is a unit — from `D² = Σ qDim²` and `IsUnit D`. -/
theorem sum_qDimSq_unit (h : VerlindeModularData R) : IsUnit (∑ m ∈ h.parts, h.qDim m ^ 2) := by
  rw [← h.D_sq]; exact h.D_unit.pow 2

/-- **The bridge discharges the residual-(i) obligation.** -/
def toBeasleyWitten (h : VerlindeModularData R) : BeasleyWittenLocalization R where
  Part := h.Part
  parts := h.parts
  conj := h.conj
  conj_mem := h.conj_mem
  qDim := h.qDim
  qDim_conj := h.qDim_conj
  globalDim_unit := h.sum_qDimSq_unit
  loc := h.verlindeMeasure
  loc_matches_mul_inverse := h.verlindeMeasure_eq_plancherel_mul_inverse

end Ring

section DivisionForm

/-! ### Division form: over any commutative ring with division matching `Ring.inverse` -/

variable {R : Type*} [CommRing R]

/-- Build the class from division-form data (`IsUnit D`, `S_{0λ} = d_λ/D`). -/
def ofField [Div R] (hdiv : ∀ a b : R, a / b = a * Ring.inverse b)
    {Part : Type*} (parts : Finset Part) (conj : Part → Part)
    (conj_mem : ∀ p ∈ parts, conj p ∈ parts) (qDim : Part → R)
    (qDim_conj : ∀ p ∈ parts, qDim (conj p) = qDim p) (D : R)
    (D_sq : D ^ 2 = ∑ p ∈ parts, qDim p ^ 2) (D_unit : IsUnit D) (S0 : Part → R)
    (S0_eq : ∀ p ∈ parts, S0 p = qDim p / D) : VerlindeModularData R where
  Part := Part
  parts := parts
  conj := conj
  conj_mem := conj_mem
  qDim := qDim
  qDim_conj := qDim_conj
  D := D
  D_sq := D_sq
  D_unit := D_unit
  S0 := S0
  S0_eq_mul_inverse := fun p hp => by rw [S0_eq p hp, hdiv]

/-- Nonzero form of `D_unit`: `D ≠ 0`. -/
theorem D_ne [Nontrivial R] (h : VerlindeModularData R) : h.D ≠ 0 := h.D_unit.ne_zero

/-- Division form of the vacuum-row identity: `S_{0λ} = d_λ/D`. -/
theorem S0_eq [Div R] (hdiv : ∀ a b : R, a / b = a * Ring.inverse b)
    (h : VerlindeModularData R) : ∀ p ∈ h.parts, h.S0 p = h.qDim p / h.D :=
  fun p hp => by rw [h.S0_eq_mul_inverse p hp, hdiv]

/-- **The DG bridge (sorry-free): the localization measure IS the Hecke Plancherel measure.**
`μ(λ) = S_{0λ}² = (d_λ/D)² = d_λ²/D²`. -/
theorem verlindeMeasure_eq_plancherel [Div R] (hdiv : ∀ a b : R, a / b = a * Ring.inverse b)
    (h : VerlindeModularData R) (p : h.Part) (hp : p ∈ h.parts) :
    h.verlindeMeasure p = h.qDim p ^ 2 / (∑ m ∈ h.parts, h.qDim m ^ 2) := by
  rw [h.verlindeMeasure_eq_plancherel_mul_inverse p hp, hdiv]

/-- `Σ qDim² ≠ 0` — from `D² = Σ qDim²` and `IsUnit D`. -/
theorem sum_qDimSq_ne [Nontrivial R] (h : VerlindeModularData R) :
    (∑ m ∈ h.parts, h.qDim m ^ 2) ≠ 0 :=
  h.sum_qDimSq_unit.ne_zero

end DivisionForm

end VerlindeModularData

/-! ## Non-vacuity: the bridge is realized over `ℚ` (not conditional-on-`False`) -/

/-- **Non-vacuity model — the `4`-block pointed modular category over `ℚ`.**
Four simple objects `Fin 4` of quantum dimension `1`, non-trivial transpose involution
`i ↦ 3 - i`, rational global dimension `D = 2` (`D² = 4 = 1² + 1² + 1² + 1²`), vacuum row
`S_{0i} = 1/2`. Confirms `VerlindeModularData` is inhabited with zero `ℝ` completion. -/
instance verlindeData_four : VerlindeModularData ℚ :=
  VerlindeModularData.ofField (fun a b => by rw [div_eq_mul_inv, Ring.inverse_eq_inv'])
    (Part := Fin 4) Finset.univ (fun i => ⟨3 - i.1, by omega⟩)
    (fun _ _ => Finset.mem_univ _) (fun _ => 1) (fun _ _ => rfl) 2 (by simp; norm_num)
    ((by norm_num : (2 : ℚ) ≠ 0).isUnit) (fun _ => 1 / 2) (fun _ _ => by norm_num)

/-! ## The Hecke side realizes the bridge (once the category identification is granted) -/

open QOU.MathlibExt.QPartitionCombinatorics QOU.BraidKnot.IdentityI

/-- **The Hecke q-dimensions realize `VerlindeModularData`** for `q > 1` on any conjugate-closed,
nonempty block set `P` given the global-dimension root `D` (`0 < D`, `D² = Σ d_q²`): take
`qDim := d_q`, `S0 := d_q / D`. -/
noncomputable def heckeVerlindeData
    (q : ℝ) (_hq : 1 < q) (P : Finset (List ℕ))
    (hsorted : ∀ l ∈ P, l.Pairwise (· ≥ ·))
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
  D_unit := (ne_of_gt hD).isUnit
  S0 := fun p => qDim q p / D
  S0_eq_mul_inverse := fun _ _ => by rw [Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **The Hecke Verlinde data reproduces the residual-(i) localization with the S-matrix explicit.** -/
theorem heckeVerlindeData_loc
    (q : ℝ) (hq : 1 < q) (P : Finset (List ℕ))
    (hsorted : ∀ l ∈ P, l.Pairwise (· ≥ ·))
    (hconj : ∀ l ∈ P, Partition.conjugate l ∈ P)
    (hP : P.Nonempty) (D : ℝ) (hD : 0 < D) (hDsq : D ^ 2 = ∑ m ∈ P, qDim q m ^ 2)
    (p : List ℕ) (hp : p ∈ P) :
    ((heckeVerlindeData q hq P hsorted hconj hP D hD hDsq).toBeasleyWitten).loc p
      = qDim q p ^ 2 / (∑ m ∈ P, qDim q m ^ 2) :=
  (heckeVerlindeData q hq P hsorted hconj hP D hD hDsq).verlindeMeasure_eq_plancherel
    (fun a b => by rw [div_eq_mul_inv, Ring.inverse_eq_inv']) p hp

/-! ## Residual (i), reduced to ONE precisely-stated open piece -/

/-- **The single open content of residual (i), precisely stated — the category identification.**
Carries the Beasley–Witten localization's vacuum S-matrix row `bwS0` as an abstract gauge datum
alongside the global-dimension root `D` (`0 < D`, `D² = Σ d_q²`), and states the open conjecture
`bwS0_eq_hecke : bwS0 l = qDim q l / D`. -/
class BWVacuumRowIsHecke (q : ℝ) (P : Finset (List ℕ)) where
  /-- Substrate regime `q > 1` (positivity of the Hecke q-dimensions). -/
  hq : 1 < q
  /-- The blocks are weakly-decreasing partitions. -/
  hsorted : ∀ l ∈ P, l.Pairwise (· ≥ ·)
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
  D_unit := (ne_of_gt h.D_pos).isUnit
  S0 := h.bwS0
  S0_eq_mul_inverse := fun l hl => by
    rw [h.bwS0_eq_hecke l hl, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Residual (i) holds given the identification.** -/
noncomputable def bwLocalization (h : BWVacuumRowIsHecke q P) : BeasleyWittenLocalization ℝ :=
  h.toVerlindeModularData.toBeasleyWitten

/-- The BW localization measure equals the Hecke Plancherel measure `d_q²/D²`. -/
theorem bwLocalization_loc (h : BWVacuumRowIsHecke q P) (l : List ℕ) (hl : l ∈ P) :
    h.bwLocalization.loc l = qDim q l ^ 2 / (∑ m ∈ P, qDim q m ^ 2) :=
  h.toVerlindeModularData.verlindeMeasure_eq_plancherel
    (fun a b => by rw [div_eq_mul_inv, Ring.inverse_eq_inv']) l hl

end BWVacuumRowIsHecke

/-- **Non-vacuity — `BWVacuumRowIsHecke` is inhabitable** on `{[]}` (`qDim (3/2) [] = 1`, `D = 1`,
zero `Real.sqrt`). -/
noncomputable example : BWVacuumRowIsHecke (3 / 2) {[]} where
  hq := by norm_num
  hsorted := fun l hl => by
    rw [Finset.mem_singleton] at hl; subst hl; exact List.Pairwise.nil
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
