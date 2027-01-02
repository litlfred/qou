import QOU.MassTheory.MTower.HeckeH4Model

/-!
# The integral Jones–Wenzl element `Y₄ = [2][3][4] P₄` over the ground ring

Front F8m. This closes the `k ≥ 4` gap of `JonesWenzlIntegral` (#10605) at `k = 4`, in the
`H₄` model `QOU.Machinery.H4`. The ring is any commutative ring with `q · qi = 1`; neither `[2]`,
`[3]` nor `[4]` is inverted. Per-coordinate `linear_combination` coefficients and the table `BT` come
from `computations/probes/mtower/f8m_gen_h4_results.py`. They are exact, and every one is
re-checked here by Lean.

`Y₄ = q⁻⁶ Σ_w q^{ℓ(w)} T_w` has coefficients `qi^{6 − ℓ(w)}`, so it is integral. It satisfies:
* `Y4_right`: `Y₄ σᵢ = q Y₄`.
* `Y4_left`: `σᵢ Y₄ = q Y₄`, as model products (`wordMulNF (σᵢ) Y₄`, via `wordMulNF_ms_e0`).
* **`Y4_sq`**: `Y₄² = [2][3][4] Y₄`, with
  `[2][3][4] = (q + qi)(q² + 1 + qi²)(q³ + q + qi + qi³)`. So `Y₄ / ([2][3][4]) = P₄` wherever that
  product is a unit.
* **`bar_Y4`**: `barNF Y₄ = Y₄`. Here `barNF` is the `θ`-semilinear extension of
  `T_w ↦ β T_w = T_1 (σ_{a₁} − h)⋯(σ_{a_k} − h)` along the reduced word, for any ring endomorphism
  `θ` with `θ qi = q`. `barBasis_eq` proves the table `BT` of all 24 images.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false
-- Generated per-coordinate proofs: some `simp` arguments or trailing `ring` calls are unused in some
-- coordinates.
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unreachableTactic false

namespace QOU.MTower.H4Integral

open QOU.Machinery.H4

variable {R : Type*} [CommRing R] (q qi : R)

/-- `Y₄ = Σ_w qi^{6 − ℓ(w)} T_w`. -/
def Y4 : Fin 24 → R := fun j => qi ^ (6 - len j)

/-- Right action by `β σᵢ = σᵢ − h`. -/
def barAct (v : Fin 24 → R) : List (Fin 3) → Fin 24 → R
  | [] => v
  | i :: l => barAct (ms (q - qi) i v - (q - qi) • v) l

/-- `β T_w` for each basis element. -/
def barBasis (j : Fin 24) : Fin 24 → R := barAct q qi e0 (word j)

/-- The bar on the model: `θ`-semilinear extension of `T_w ↦ β T_w`. -/
def barNF (θ : R →+* R) (v : Fin 24 → R) : Fin 24 → R := ∑ j, θ (v j) • barBasis q qi j

/-- `β T_w` for basis element 0 (word []). -/
def BT0 : Fin 24 → R := ![1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 1 (word [0]). -/
def BT1 : Fin 24 → R := ![-(q - qi), 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 2 (word [1]). -/
def BT2 : Fin 24 → R := ![-(q - qi), 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 3 (word [2]). -/
def BT3 : Fin 24 → R := ![-(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 4 (word [0, 1]). -/
def BT4 : Fin 24 → R := ![(q - qi) ^ 2, -(q - qi), -(q - qi), 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 5 (word [0, 2]). -/
def BT5 : Fin 24 → R := ![(q - qi) ^ 2, -(q - qi), 0, -(q - qi), 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 6 (word [1, 0]). -/
def BT6 : Fin 24 → R := ![(q - qi) ^ 2, -(q - qi), -(q - qi), 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 7 (word [1, 2]). -/
def BT7 : Fin 24 → R := ![(q - qi) ^ 2, 0, -(q - qi), -(q - qi), 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 8 (word [2, 1]). -/
def BT8 : Fin 24 → R := ![(q - qi) ^ 2, 0, -(q - qi), -(q - qi), 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 9 (word [0, 1, 0]). -/
def BT9 : Fin 24 → R := ![-(q - qi) ^ 3 - (q - qi), (q - qi) ^ 2, (q - qi) ^ 2, 0, -(q - qi), 0, -(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 10 (word [0, 1, 2]). -/
def BT10 : Fin 24 → R := ![-(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, -(q - qi), -(q - qi), 0, -(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 11 (word [0, 2, 1]). -/
def BT11 : Fin 24 → R := ![-(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, -(q - qi), -(q - qi), 0, 0, -(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 12 (word [1, 0, 2]). -/
def BT12 : Fin 24 → R := ![-(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, -(q - qi), -(q - qi), -(q - qi), 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 13 (word [1, 2, 1]). -/
def BT13 : Fin 24 → R := ![-(q - qi) ^ 3 - (q - qi), 0, (q - qi) ^ 2, (q - qi) ^ 2, 0, 0, 0, -(q - qi), -(q - qi), 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 14 (word [2, 1, 0]). -/
def BT14 : Fin 24 → R := ![-(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, -(q - qi), -(q - qi), 0, -(q - qi), 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 15 (word [0, 1, 0, 2]). -/
def BT15 : Fin 24 → R := ![(q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, -(q - qi), -(q - qi), 0, -(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 16 (word [0, 1, 2, 1]). -/
def BT16 : Fin 24 → R := ![(q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 3, -(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, 0, (q - qi) ^ 2, (q - qi) ^ 2, 0, -(q - qi), -(q - qi), 0, -(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 17 (word [0, 2, 1, 0]). -/
def BT17 : Fin 24 → R := ![(q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, (q - qi) ^ 2, -(q - qi), 0, -(q - qi), 0, 0, -(q - qi), 0, 0, 1, 0, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 18 (word [1, 0, 2, 1]). -/
def BT18 : Fin 24 → R := ![(q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, -(q - qi), 0, -(q - qi), -(q - qi), -(q - qi), 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
/-- `β T_w` for basis element 19 (word [1, 2, 1, 0]). -/
def BT19 : Fin 24 → R := ![(q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 3, -(q - qi) ^ 3, 0, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, 0, 0, -(q - qi), -(q - qi), -(q - qi), 0, 0, 0, 0, 1, 0, 0, 0, 0]
/-- `β T_w` for basis element 20 (word [0, 1, 0, 2, 1]). -/
def BT20 : Fin 24 → R := ![-(q - qi) ^ 5 - 2*(q - qi) ^ 3, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, -(q - qi), -(q - qi), 0, -(q - qi), 0, 1, 0, 0, 0]
/-- `β T_w` for basis element 21 (word [0, 1, 2, 1, 0]). -/
def BT21 : Fin 24 → R := ![-(q - qi) ^ 5 - 2*(q - qi) ^ 3 - (q - qi), (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4, (q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, -(q - qi), -(q - qi), -(q - qi), 0, -(q - qi), 0, 1, 0, 0]
/-- `β T_w` for basis element 22 (word [1, 0, 2, 1, 0]). -/
def BT22 : Fin 24 → R := ![-(q - qi) ^ 5 - 2*(q - qi) ^ 3, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 3, (q - qi) ^ 2, 0, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, 0, 0, -(q - qi), -(q - qi), -(q - qi), 0, 0, 1, 0]
/-- `β T_w` for basis element 23 (word [0, 1, 0, 2, 1, 0]). -/
def BT23 : Fin 24 → R := ![(q - qi) ^ 6 + 3*(q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 5 - 2*(q - qi) ^ 3, -(q - qi) ^ 5 - 2*(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 5 - 2*(q - qi) ^ 3, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, (q - qi) ^ 4 + (q - qi) ^ 2, -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3, -(q - qi) ^ 3 - (q - qi), (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, (q - qi) ^ 2, -(q - qi), -(q - qi), -(q - qi), 1]

/-- The table of the 24 images `β T_w`. -/
def BT : Fin 24 → Fin 24 → R :=
  ![BT0, BT1 q qi, BT2 q qi, BT3 q qi, BT4 q qi, BT5 q qi, BT6 q qi, BT7 q qi, BT8 q qi, BT9 q qi, BT10 q qi, BT11 q qi, BT12 q qi, BT13 q qi, BT14 q qi, BT15 q qi, BT16 q qi, BT17 q qi, BT18 q qi, BT19 q qi, BT20 q qi, BT21 q qi, BT22 q qi, BT23 q qi]

theorem barBasis_0 : barBasis q qi 0 = BT0 := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT0, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_1 : barBasis q qi 1 = BT1 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT1, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_2 : barBasis q qi 2 = BT2 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT2, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_3 : barBasis q qi 3 = BT3 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT3, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_4 : barBasis q qi 4 = BT4 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT4, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_5 : barBasis q qi 5 = BT5 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT5, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_6 : barBasis q qi 6 = BT6 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT6, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_7 : barBasis q qi 7 = BT7 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT7, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_8 : barBasis q qi 8 = BT8 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT8, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_9 : barBasis q qi 9 = BT9 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT9, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_10 : barBasis q qi 10 = BT10 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT10, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_11 : barBasis q qi 11 = BT11 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT11, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_12 : barBasis q qi 12 = BT12 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT12, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_13 : barBasis q qi 13 = BT13 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT13, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_14 : barBasis q qi 14 = BT14 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT14, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_15 : barBasis q qi 15 = BT15 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT15, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_16 : barBasis q qi 16 = BT16 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT16, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_17 : barBasis q qi 17 = BT17 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT17, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_18 : barBasis q qi 18 = BT18 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT18, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_19 : barBasis q qi 19 = BT19 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT19, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_20 : barBasis q qi 20 = BT20 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT20, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_21 : barBasis q qi 21 = BT21 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT21, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_22 : barBasis q qi 22 = BT22 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT22, ms, ms0, ms1, ms2, e0, word] <;> ring

set_option maxHeartbeats 2000000 in
theorem barBasis_23 : barBasis q qi 23 = BT23 q qi := by
  funext k; fin_cases k <;>
    simp [barBasis, barAct, BT23, ms, ms0, ms1, ms2, e0, word] <;> ring

theorem barBasis_eq : barBasis q qi = BT q qi := by
  funext j; fin_cases j
  · exact barBasis_0 q qi
  · exact barBasis_1 q qi
  · exact barBasis_2 q qi
  · exact barBasis_3 q qi
  · exact barBasis_4 q qi
  · exact barBasis_5 q qi
  · exact barBasis_6 q qi
  · exact barBasis_7 q qi
  · exact barBasis_8 q qi
  · exact barBasis_9 q qi
  · exact barBasis_10 q qi
  · exact barBasis_11 q qi
  · exact barBasis_12 q qi
  · exact barBasis_13 q qi
  · exact barBasis_14 q qi
  · exact barBasis_15 q qi
  · exact barBasis_16 q qi
  · exact barBasis_17 q qi
  · exact barBasis_18 q qi
  · exact barBasis_19 q qi
  · exact barBasis_20 q qi
  · exact barBasis_21 q qi
  · exact barBasis_22 q qi
  · exact barBasis_23 q qi

variable (hqi : q * qi = 1)
include hqi

theorem Y4_right0 : ms (q - qi) 0 (Y4 qi) = q • Y4 qi := by
  funext k; fin_cases k
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 5) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-1) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi

theorem Y4_right1 : ms (q - qi) 1 (Y4 qi) = q • Y4 qi := by
  funext k; fin_cases k
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 5) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-1) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi

theorem Y4_right2 : ms (q - qi) 2 (Y4 qi) = q • Y4 qi := by
  funext k; fin_cases k
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 5) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (-1) * hqi
  · simp [Y4, ms, ms0, ms1, ms2, len] <;> linear_combination (0) * hqi

/-- `Y₄ σᵢ = q Y₄` for every generator. -/
theorem Y4_right (i : Fin 3) : ms (q - qi) i (Y4 qi) = q • Y4 qi := by
  fin_cases i
  · exact Y4_right0 q qi hqi
  · exact Y4_right1 q qi hqi
  · exact Y4_right2 q qi hqi

theorem Y4_ml0 : ml (q - qi) 0 (Y4 qi) = q • Y4 qi := by
  funext k; fin_cases k
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 5) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-1) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi

theorem Y4_ml1 : ml (q - qi) 1 (Y4 qi) = q • Y4 qi := by
  funext k; fin_cases k
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 5) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-1) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi

theorem Y4_ml2 : ml (q - qi) 2 (Y4 qi) = q • Y4 qi := by
  funext k; fin_cases k
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 5) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 4) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 3) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi ^ 2) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-qi) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (-1) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi
  · simp [Y4, ml, ml0, ml1, ml2, len] <;> linear_combination (0) * hqi

/-- **`σᵢ Y₄ = q Y₄`** as a model product. -/
theorem Y4_left (i : Fin 3) : wordMulNF (q - qi) (ms (q - qi) i e0) (Y4 qi) = q • Y4 qi := by
  rw [wordMulNF_ms_e0]
  fin_cases i
  · exact Y4_ml0 q qi hqi
  · exact Y4_ml1 q qi hqi
  · exact Y4_ml2 q qi hqi

/-- **`Y₄² = [2][3][4] Y₄`** over the ground ring. -/
theorem Y4_sq : wordMulNF (q - qi) (Y4 qi) (Y4 qi) =
    ((q + qi) * (q ^ 2 + 1 + qi ^ 2) * (q ^ 3 + q + qi + qi ^ 3)) • Y4 qi := by
  rw [wordMulNF_eigen (q - qi) q _ _ (Y4_right q qi hqi)]
  congr 1
  simp [Y4, len, Fin.sum_univ_succ]
  linear_combination (2*q ^ 4 + 4*q ^ 3*qi + 4*q ^ 2*qi ^ 2 + q ^ 2 + 4*q*qi ^ 3 + 2*q*qi + 2*qi ^ 4 + qi ^ 2) * hqi

set_option maxHeartbeats 8000000 in
/-- **`barNF Y₄ = Y₄` over the ground ring** (no `[2]`, `[3]`, `[4]` inverted). -/
theorem bar_Y4 (θ : R →+* R) (hθ : θ qi = q) : barNF q qi θ (Y4 qi) = Y4 qi := by
  funext k
  simp only [barNF, barBasis_eq, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  fin_cases k
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (2*q ^ 3*qi - 4*q ^ 2*qi ^ 2 + 5*q*qi ^ 3 + q*qi - 3*qi ^ 4 - qi ^ 2) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q ^ 3 - 2*q ^ 2*qi + 3*q*qi ^ 2 - 2*qi ^ 3) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (-q ^ 2*qi + 3*q*qi ^ 2 + q - 2*qi ^ 3 - qi) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q ^ 3 - 2*q ^ 2*qi + 3*q*qi ^ 2 - 2*qi ^ 3) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q*qi - qi ^ 2) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (-q ^ 2 + 2*q*qi - qi ^ 2) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q*qi - qi ^ 2) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q*qi - qi ^ 2) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q*qi - qi ^ 2) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q - qi) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (q - qi) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi
  · simp [BT, BT0, BT1, BT2, BT3, BT4, BT5, BT6, BT7, BT8, BT9, BT10, BT11, BT12, BT13, BT14, BT15, BT16, BT17, BT18, BT19, BT20, BT21, BT22, BT23, Y4, len, Fin.sum_univ_succ, map_pow, hθ] <;> linear_combination (0) * hqi

end QOU.MTower.H4Integral
