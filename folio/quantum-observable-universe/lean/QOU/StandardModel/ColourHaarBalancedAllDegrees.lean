import HeckeTemperleyLieb.QIntPolyBasic
import QOU.StandardModel.ColourHaarDegreeThree

set_option autoImplicit false

/-!
# The balanced tie `qdim_balanced` in every degree (S6, epic `qou-f2xg`)

`QuantumHaarGluing.qdim_balanced` asks that the quantum dimension of an SU(3) channel be the
balanced trace weight `qi^{2|λ|} · trW λ` of **every** partition `λ` with that channel. Partitions
with the same channel differ by columns of three boxes. So the tie is consistent in every degree
exactly when the balanced weight is unchanged by adding a column.

Here the raw weight of block `λ = (l₁, l₂, l₃)` is taken in Weyl's closed form, the principal
specialisation `s_λ(1, t, t²)` with `t = q²`, written without division:

  `[2]_t · W(λ) = t^{l₂ + 2 l₃} · G(l₁ − l₂ + 1) · G(l₂ − l₃ + 1) · G(l₁ − l₃ + 2)`,

where `G(n) = 1 + t + ⋯ + t^{n-1}`. `weylNum` is the right-hand side.

* `weylNum_column`: adding a column multiplies `weylNum` by `t³`.
* `balanced_column`: with `t · ti = 1`, the balanced weight `ti^{|λ|} · weylNum` is unchanged by a
  column. **So `qdim_balanced` is consistent in every degree.** The raw weight is not, and the
  factor `t³ = q⁶` is the one `raw_trace_inconsistent` found.
* **Check against the paper's trace in degree three, all three blocks:** `deg3_sym`, `deg3_hook`
  and `deg3_alt` show `[2]_t · τ(block) = (Hecke normalisation) · weylNum(block)` for the library's
  Jimbo–Markov trace (`Sl3ThreeBoxWeights`). The closed form is therefore the paper's trace in
  degree three. In higher degree it is the Jimbo–Wenzl theorem (cited in
  `docs/audits/2026-12-25-confinement-remaining-gaps.md`); proving it from the library's trace
  tower is open.
-/

namespace QOU.StandardModel.ColourHaarBalancedAllDegrees

open QOU.Mass.QHookDimensionBalanced (qIntPoly)

open Finset
open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower
  HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.Sl3ThreeBoxWeights

variable {R : Type*} [CommRing R]

/-- Weyl numerator of the principal specialisation `s_λ(1, t, t²)`, times `[2]_t`. -/
def weylNum (t : R) (l₁ l₂ l₃ : ℕ) : R :=
  t ^ (l₂ + 2 * l₃) * qIntPoly t (l₁ - l₂ + 1) * qIntPoly t (l₂ - l₃ + 1) * qIntPoly t (l₁ - l₃ + 2)

/-- **A column multiplies the raw weight by `t³`.** -/
theorem weylNum_column (t : R) (l₁ l₂ l₃ : ℕ) :
    weylNum t (l₁ + 1) (l₂ + 1) (l₃ + 1) = t ^ 3 * weylNum t l₁ l₂ l₃ := by
  simp only [weylNum, Nat.add_sub_add_right]
  ring

/-- **The balanced weight is unchanged by a column**, so it depends only on the channel. -/
theorem balanced_column {t ti : R} (hti : t * ti = 1) (l₁ l₂ l₃ : ℕ) :
    ti ^ ((l₁ + 1) + (l₂ + 1) + (l₃ + 1)) * weylNum t (l₁ + 1) (l₂ + 1) (l₃ + 1) =
      ti ^ (l₁ + l₂ + l₃) * weylNum t l₁ l₂ l₃ := by
  rw [weylNum_column, show (l₁ + 1) + (l₂ + 1) + (l₃ + 1) = (l₁ + l₂ + l₃) + 3 by ring, pow_add]
  have : ti ^ 3 * t ^ 3 = 1 := by rw [← mul_pow, mul_comm, hti, one_pow]
  linear_combination (ti ^ (l₁ + l₂ + l₃) * weylNum t l₁ l₂ l₃) * this

/-- **The raw weight is not:** a column changes it unless `t³ = 1`. -/
theorem raw_column_ne {t : R} (l₁ l₂ l₃ : ℕ)
    (h : weylNum t (l₁ + 1) (l₂ + 1) (l₃ + 1) = weylNum t l₁ l₂ l₃) :
    (t ^ 3 - 1) * weylNum t l₁ l₂ l₃ = 0 := by
  rw [weylNum_column] at h; linear_combination h

/-! ### Degree three: the closed form is the paper's trace -/

variable {q qi : R} (hqi : q * qi = 1)

include hqi in
/-- `S³` block: `[2]_t · τ(Sym₃) = P · weylNum(3,0,0)`. -/
theorem deg3_sym :
    (1 + q ^ 2) * jTrace R hqi 2 3 (sym3 R q qi) =
      (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) * weylNum (q ^ 2) 3 0 0 := by
  rw [jTrace_sym3 hqi]
  simp [weylNum, qIntPoly, Finset.sum_range_succ]
  ring

include hqi in
/-- `Λ³` block: `[2]_t · τ(Alt₃) = Q · weylNum(1,1,1)`. -/
theorem deg3_alt :
    (1 + q ^ 2) * jTrace R hqi 2 3 (alt3 R q qi) =
      (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6) * weylNum (q ^ 2) 1 1 1 := by
  rw [jTrace_alt3 hqi]
  simp [weylNum, qIntPoly, Finset.sum_range_succ]
  ring

include hqi in
/-- `(2,1)` block (two copies of the Specht module): `[2]_t · τ(PQ − Q Sym₃ − P Alt₃) =
2 P Q · weylNum(2,1,0)`. -/
theorem deg3_hook :
    let P := 1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6
    let Q := 1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6
    (1 + q ^ 2) * jTrace R hqi 2 3 ((P * Q) • 1 - Q • sym3 R q qi - P • alt3 R q qi) =
      2 * P * Q * weylNum (q ^ 2) 2 1 0 := by
  intro P Q
  rw [jTrace_hook3 hqi]
  simp [weylNum, qIntPoly, Finset.sum_range_succ]
  ring

end QOU.StandardModel.ColourHaarBalancedAllDegrees
