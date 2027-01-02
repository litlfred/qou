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
and its siblings, which take `tr = q³` as stated. Generic commutative ring (§7c, Stage `T2`, zero
`Module`/`LinearMap` wrappers).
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

/-- `g₀ = Ř ⊗ 1` as an `R`-linear action on three-strand state functions `I3 → R`. -/
def gen0 (q : Rˣ) (v : I3 → R) (x : I3) : R :=
  ∑ y : I3, (rMat q x.1 x.2.1 y.1 y.2.1 * if x.2.2 = y.2.2 then 1 else 0) * v y

/-- `g₁ = 1 ⊗ Ř` as an `R`-linear action on three-strand state functions `I3 → R`. -/
def gen1 (q : Rˣ) (v : I3 → R) (x : I3) : R :=
  ∑ y : I3, ((if x.1 = y.1 then 1 else 0) * rMat q x.2.1 x.2.2 y.2.1 y.2.2) * v y

theorem gen0_add (q : Rˣ) (u v : I3 → R) :
    gen0 q (fun x => u x + v x) = fun x => gen0 q u x + gen0 q v x := by
  funext x
  simp [gen0, mul_add, Finset.sum_add_distrib]

theorem gen0_smul (q : Rˣ) (c : R) (v : I3 → R) :
    gen0 q (c • v) = c • gen0 q v := by
  funext x
  simp [gen0, Finset.mul_sum, mul_left_comm]

theorem gen1_add (q : Rˣ) (u v : I3 → R) :
    gen1 q (fun x => u x + v x) = fun x => gen1 q u x + gen1 q v x := by
  funext x
  simp [gen1, mul_add, Finset.sum_add_distrib]

theorem gen1_smul (q : Rˣ) (c : R) (v : I3 → R) :
    gen1 q (c • v) = c • gen1 q v := by
  funext x
  simp [gen1, Finset.mul_sum, mul_left_comm]

/-- The all-down basis vector, spanning the `K = q⁻³` sector. -/
def allDown : I3 → R := fun x => if x = (1, 1, 1) then 1 else 0

theorem gen0_all_down (q : Rˣ) : gen0 q allDown = (q : R) • allDown := by
  funext x
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [gen0, rMat, allDown]

theorem gen1_all_down (q : Rˣ) : gen1 q allDown = (q : R) • allDown := by
  funext x
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [gen1, rMat, allDown]

/-- The electron word `σ₀σ₁σ₀` acts on the all-down sector by `q³`. -/
theorem electron_acts_by_q_cubed (q : Rˣ) :
    gen0 q (gen1 q (gen0 q allDown)) = (q : R) ^ 3 • allDown := by
  rw [gen0_all_down, gen1_smul, gen1_all_down, gen0_smul, gen0_smul, gen0_all_down,
    smul_smul, smul_smul]
  ring_nf

/-- Sector trace: the sector is one-dimensional, so its trace is the eigenvalue component at
`e₁₁₁`, which is `q³`. -/
theorem electron_sector_trace (q : Rˣ) :
    gen0 q (gen1 q (gen0 q allDown)) (1, 1, 1) = (q : R) ^ 3 := by
  have h := congrFun (electron_acts_by_q_cubed q) (1, 1, 1)
  simpa [allDown] using h

end QOU.Nuclear.ElectronChargeSectorTrace
