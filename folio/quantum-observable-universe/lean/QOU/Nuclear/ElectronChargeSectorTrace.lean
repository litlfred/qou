import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# The electron's charge sector: `σ₀σ₁σ₀` acts by `q³` on the all-down vector

The two-strand `R`-operator of `def:mass-identity` on `V ⊗ V`, `V = R²` with basis `0` (up) and
`1` (down), acts by `Ř(0,0) = q`, `Ř(1,1) = q`, `Ř(01 ↔ 10) = 1`, `Ř(01,01) = q − q⁻¹`. On three
strands the generators are `g₀ = Ř ⊗ 1` and `g₁ = 1 ⊗ Ř`.

The `K = q⁻³` weight sector of `V^{⊗3}` is spanned by the single vector `e₁₁₁` (all down).
This file proves (`gen0_all_down`, `gen1_all_down`) that `e₁₁₁` is an eigenvector of both
generators with eigenvalue `q`, so every positive word of length `ℓ` acts on that sector by `q^ℓ`
and the electron word `σ₀σ₁σ₀` has sector trace `q³` (`electron_sector_trace`).

This discharges the electron-trace input of `QOU.Nuclear.ChargeSectorWeights.electron_weight_A`
and its siblings, which take `tr = q³` as stated. Generic commutative ring (§7c).
-/

namespace QOU.Nuclear.ElectronChargeSectorTrace

variable {R : Type*} [CommRing R]

/-- Index set of `V ⊗ V ⊗ V`. -/
abbrev I3 := Fin 2 × Fin 2 × Fin 2

/-- The two-strand `R`-operator kernel, indexed by `(a, b) → (a', b')`. -/
def rMat (q : Rˣ) (a b a' b' : Fin 2) : R :=
  if a = 0 ∧ b = 0 ∧ a' = 0 ∧ b' = 0 then (q : R)
  else if a = 1 ∧ b = 1 ∧ a' = 1 ∧ b' = 1 then (q : R)
  else if a = 0 ∧ b = 1 ∧ a' = 1 ∧ b' = 0 then 1
  else if a = 1 ∧ b = 0 ∧ a' = 0 ∧ b' = 1 then 1
  else if a = 0 ∧ b = 1 ∧ a' = 0 ∧ b' = 1 then (q : R) - ↑q⁻¹
  else 0

/-- `g₀ = Ř ⊗ 1` as a module endomorphism on three strands. -/
def gen0 (q : Rˣ) : Module.End R (I3 → R) where
  toFun v x := ∑ y : I3, (rMat q x.1 x.2.1 y.1 y.2.1 * if x.2.2 = y.2.2 then 1 else 0) * v y
  map_add' u v := by
    ext x
    simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    ext x
    simp [Finset.mul_sum, mul_left_comm]

/-- `g₁ = 1 ⊗ Ř` as a module endomorphism on three strands. -/
def gen1 (q : Rˣ) : Module.End R (I3 → R) where
  toFun v x := ∑ y : I3, ((if x.1 = y.1 then 1 else 0) * rMat q x.2.1 x.2.2 y.2.1 y.2.2) * v y
  map_add' u v := by
    ext x
    simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    ext x
    simp [Finset.mul_sum, mul_left_comm]

/-- The all-down basis vector, spanning the `K = q⁻³` sector. -/
def allDown : I3 → R := fun x => if x = (1, 1, 1) then 1 else 0

theorem gen0_all_down (q : Rˣ) : gen0 q allDown = (q : R) • allDown := by
  funext x
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [gen0, rMat, allDown, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem gen1_all_down (q : Rˣ) : gen1 q allDown = (q : R) • allDown := by
  funext x
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [gen1, rMat, allDown, Fintype.sum_prod_type, Fin.sum_univ_two]

/-- The electron word `σ₀σ₁σ₀` acts on the all-down sector by `q³`. -/
theorem electron_acts_by_q_cubed (q : Rˣ) :
    (gen0 q * gen1 q * gen0 q) allDown = (q : R) ^ 3 • allDown := by
  simp only [Module.End.mul_apply, gen0_all_down, map_smul, gen1_all_down, smul_smul]
  ring_nf

/-- Sector trace: the sector is one-dimensional, so its trace is the eigenvalue component at
`e₁₁₁`, which is `q³`. -/
theorem electron_sector_trace (q : Rˣ) :
    (gen0 q * gen1 q * gen0 q) allDown (1, 1, 1) = (q : R) ^ 3 := by
  have h := congrFun (electron_acts_by_q_cubed q) (1, 1, 1)
  simpa [allDown] using h

end QOU.Nuclear.ElectronChargeSectorTrace
