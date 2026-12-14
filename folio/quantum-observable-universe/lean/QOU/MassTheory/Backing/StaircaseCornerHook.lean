import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Ring

/-!
# Backing for `lem:staircase-corner-hook`

The staircase Young diagram `ρ_k = (k, k − 1, …, 1)` is the set of cells
`(i, j)` (row `i`, column `j`) with `i + j < k`: row `i` has `k − i` cells.
The arm of the corner cell `(0, 0)` is the number of cells of `ρ_k` strictly to
its right in row `0`, the leg the number strictly below it in column `0`, and
the corner hook is `arm + leg + 1`. For `k ≥ 1` the corner hook is `2k − 1`.
-/

namespace QOU.MassTheory.Backing.StaircaseCornerHook

/-- The cells of the staircase diagram `ρ_k`: `(i, j)` with `i + j < k`. -/
def staircase (k : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range k ×ˢ Finset.range k).filter fun c => c.1 + c.2 < k

/-- Row `i` of `ρ_k` has `k − i` cells, so `ρ_k = (k, k − 1, …, 1)`. -/
theorem row_card (k i : ℕ) :
    ((staircase k).filter fun c => c.1 = i).card = k - i := by
  have : (staircase k).filter (fun c => c.1 = i)
      = (Finset.range (k - i)).map ⟨fun j => (i, j), fun a b h => by simpa using h⟩ := by
    ext ⟨a, b⟩
    simp only [staircase, Finset.mem_filter, Finset.mem_product, Finset.mem_range,
      Finset.mem_map, Function.Embedding.coeFn_mk, Prod.mk.injEq]
    constructor
    · rintro ⟨⟨⟨_, _⟩, _⟩, rfl⟩; exact ⟨b, by omega, rfl, rfl⟩
    · rintro ⟨j, hj, rfl, rfl⟩; omega
  rw [this, Finset.card_map, Finset.card_range]

/-- Arm of the corner: cells of `ρ_k` in row `0`, strictly right of `(0,0)`. -/
def cornerArm (k : ℕ) : ℕ :=
  ((staircase k).filter fun c => c.1 = 0 ∧ 0 < c.2).card

/-- Leg of the corner: cells of `ρ_k` in column `0`, strictly below `(0,0)`. -/
def cornerLeg (k : ℕ) : ℕ :=
  ((staircase k).filter fun c => c.2 = 0 ∧ 0 < c.1).card

/-- The corner hook `arm(0,0) + leg(0,0) + 1`. -/
def cornerHook (k : ℕ) : ℕ := cornerArm k + cornerLeg k + 1

theorem cornerArm_eq (k : ℕ) : cornerArm k = k - 1 := by
  have : (staircase k).filter (fun c => c.1 = 0 ∧ 0 < c.2)
      = (Finset.Ioo 0 k).map ⟨fun j => (0, j), fun a b h => by simpa using h⟩ := by
    ext ⟨a, b⟩
    simp only [staircase, Finset.mem_filter, Finset.mem_product, Finset.mem_range,
      Finset.mem_map, Finset.mem_Ioo, Function.Embedding.coeFn_mk, Prod.mk.injEq]
    constructor
    · rintro ⟨⟨⟨_, _⟩, _⟩, rfl, _⟩; exact ⟨b, by omega, rfl, rfl⟩
    · rintro ⟨j, hj, rfl, rfl⟩; omega
  rw [cornerArm, this, Finset.card_map, Nat.card_Ioo, Nat.sub_zero]

theorem cornerLeg_eq (k : ℕ) : cornerLeg k = k - 1 := by
  have : (staircase k).filter (fun c => c.2 = 0 ∧ 0 < c.1)
      = (Finset.Ioo 0 k).map ⟨fun i => (i, 0), fun a b h => by simpa using h⟩ := by
    ext ⟨a, b⟩
    simp only [staircase, Finset.mem_filter, Finset.mem_product, Finset.mem_range,
      Finset.mem_map, Finset.mem_Ioo, Function.Embedding.coeFn_mk, Prod.mk.injEq]
    constructor
    · rintro ⟨⟨⟨_, _⟩, _⟩, rfl, _⟩; exact ⟨a, by omega, rfl, rfl⟩
    · rintro ⟨j, hj, rfl, rfl⟩; omega
  rw [cornerLeg, this, Finset.card_map, Nat.card_Ioo, Nat.sub_zero]

/-- **`lem:staircase-corner-hook`.** For `k ≥ 1` the corner cell of `ρ_k` has
arm `k − 1`, leg `k − 1`, and hook length `2k − 1`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/staircase-corner-hook.md
theorem staircase_corner_hook (k : ℕ) (hk : 1 ≤ k) :
    cornerArm k = k - 1 ∧ cornerLeg k = k - 1 ∧ cornerHook k = 2 * k - 1 := by
  refine ⟨cornerArm_eq k, cornerLeg_eq k, ?_⟩
  rw [cornerHook, cornerArm_eq, cornerLeg_eq]
  omega

end QOU.MassTheory.Backing.StaircaseCornerHook
