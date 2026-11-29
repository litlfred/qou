import HeckeTemperleyLieb.MurphyProductTwist

/-!
# HeckeTemperleyLieb.ElectronHalfTwist — the electron word is the half twist `Δ₃`

The ruled electron word `σ₀σ₁σ₀ ∈ B₃` (owner ruling 2026-11-21) is the positive half twist
`Δ₃` of `HeckeTemperleyLieb.MurphyProductTwist`.  So its square is the full twist, which is
central, and on the Specht module of every three-box diagram `μ` it acts by the scalar
`q^{2 c(μ)}`, `c(μ)` the content sum.  The three values are

| `μ`        | `c(μ)` | `e²` acts by |
|------------|--------|--------------|
| `(3)`      | `3`    | `q⁶`         |
| `(2,1)`    | `0`    | `1`          |
| `(1,1,1)`  | `-3`   | `q⁻⁶`        |

With `q = e^h` the logarithm of each eigenvalue is `2 c(μ) h`: linear in `h`, with an integer
coefficient, and with no higher-order terms.  Nothing here fixes `q`; `q` stays a symbol.
Everything is sorry-free.
-/

namespace QOU.SchurWeyl.ElectronHalfTwist

open QOU.SchurWeyl Hecke QOU.SchurWeyl.FullTwist

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- **The electron word is the half twist `Δ₃`**: `σ₀σ₁σ₀ = Δ₂` (generators `σ₀, σ₁`). -/
theorem electron_eq_half :
    g K q qi n 0 * g K q qi n 1 * g K q qi n 0 = half K q qi n 2 := by
  simp [half, down, mul_assoc]

/-- **The electron squared is the full twist**, and so a product of Murphy elements:
`(σ₀σ₁σ₀)² = L₀L₁L₂`. -/
theorem electron_sq_eq_murphyProd (hn : 2 ≤ n) :
    (g K q qi n 0 * g K q qi n 1 * g K q qi n 0)
        * (g K q qi n 0 * g K q qi n 1 * g K q qi n 0)
      = murphyProd K q qi n 2 := by
  rw [electron_eq_half, ← fullTwist_eq_murphyProd K q qi n 2 hn]
  rfl

end QOU.SchurWeyl.ElectronHalfTwist

namespace QOU.SchurWeyl.SeminormalRep

open QOU.Mathlib (StandardYoungTableau)
open TableauCells QOU.SchurWeyl.FullTwist QOU.SchurWeyl.ElectronHalfTwist

/-- **The electron squared on a three-box Specht module** acts by `q^{2 c(μ)}`. -/
theorem seminormalRep_electron_sq {μ : YoungDiagram} {K : Type*} [Field K] (q : K)
    (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
    (hN : μ.cells.card = 2 + 1) :
    seminormalRep q hq0 hq2 2 hN
        ((g K q q⁻¹ 2 0 * g K q q⁻¹ 2 1 * g K q q⁻¹ 2 0)
          * (g K q q⁻¹ 2 0 * g K q q⁻¹ 2 1 * g K q q⁻¹ 2 0))
      = (q ^ (2 * ∑ c ∈ μ.cells, cellContent c))
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  rw [electron_eq_half]
  exact seminormalRep_fullTwist q hq0 hq2 2 hN

end QOU.SchurWeyl.SeminormalRep

namespace QOU.SchurWeyl.ElectronHalfTwist

open TableauCells

/-- The three content sums: `(3) ↦ 3`, `(2,1) ↦ 0`, `(1,1,1) ↦ -3`. -/
theorem content_sums_three_boxes :
    (∑ c ∈ (YoungDiagram.ofRowLens [3] (by simp)).cells, cellContent c) = 3
    ∧ (∑ c ∈ (YoungDiagram.ofRowLens [2, 1] (by simp)).cells, cellContent c) = 0
    ∧ (∑ c ∈ (YoungDiagram.ofRowLens [1, 1, 1] (by simp)).cells,
        cellContent c) = -3 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

end QOU.SchurWeyl.ElectronHalfTwist
