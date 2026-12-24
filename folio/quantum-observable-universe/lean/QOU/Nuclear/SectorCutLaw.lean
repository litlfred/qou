import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# `QOU.Nuclear.SectorCutLaw` — the cut law and the isospin sectors (gap G5)

Preregistration: `computations/probes/g5_sector_cut_law/PREREGISTRATION.md`; exact probe
`probe.py`, output `probe.out`.  Audit: `docs/audits/2026-12-07-g5-sector-cut-law.md`.

`chain_tr` (`AtomWordCutTrace.lean`) makes `ln tr` additive over the pieces of a chain word for the
Markov trace.  Gap G5 asks whether that additivity survives once the trace is resolved into isospin
sectors.  This file proves both halves of the answer.

* **First order is additive** (`firstOrder_prod`, `firstOrder_trace`).  Over a coefficient ring with
  `ε² = 0`, `∏ₑ (1 + ε Xₑ) = 1 + ε Σₑ Xₑ`.  So for any linear functional `φ` that takes one value on all
  bond letters (any class function, in particular every sector character, by `sum_conj_trace`),
  `φ(∏ₑ (1 + ε Xₑ)) = φ(1) + ε |E| φ(X)`.  The tangent of `ln φ` reads only the bond count.
* **The full sector trace is not multiplicative across a cut** (`sector_cut_defect`,
  `sector_cut_ne`).  On the two-dimensional representation `ρ` of `H₄(q)` below
  (`T₁ = T₃`; the relations are `rho1_quadratic`, `rho2_quadratic`, `rho_braid`), the defect
  `2 tr(T₁T₃) − tr(T₁) tr(T₃)` equals `(q + q⁻¹)²`, which is `[2]_q² ≠ 0`.  The probe identifies `ρ`
  with the `T = 0` block of `(C²)^{⊗4}` under the Jimbo R-matrix (test P2: same character on
  `T₁, T₃, T₁T₃, T₁T₂`); that identification is checked there, not in Lean.

So a sector character restricts across a cut by the Clebsch–Gordan sum, not by a product, and only the
Markov weighting over all sectors restores the product.  Scope (b): no-go for full-order additivity in
a fixed sector, derived first-order additivity in every sector.

Base ring (section 7c): commutative ring, `q` and `qi` as data with `q * qi = 1`.  No order, no `Real`,
no division, no measured value.
-/

namespace QOU.Nuclear.SectorCutLaw

/-! ## 1. First order is additive over bonds -/

section FirstOrder

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- With `ε² = 0`, a product of first-order bond factors is one plus `ε` times the bond sum. -/
theorem firstOrder_prod (ε : R) (hε : ε * ε = 0) (l : List A) :
    (l.map fun x => (1 : A) + ε • x).prod = 1 + ε • l.sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
      rw [List.map_cons, List.prod_cons, ih, List.sum_cons, smul_add]
      have hz : (ε • x) * (ε • l.sum) = 0 := by
        rw [smul_mul_smul_comm, hε, zero_smul]
      rw [add_mul, one_mul, mul_add, mul_one, hz, add_zero]
      abel

/-- **First-order bond reading.**  A linear functional that takes the same value `φ x` on every bond
letter sends the product of first-order bond factors to `φ 1 + ε · |E| · φ x`. -/
theorem firstOrder_trace (ε : R) (hε : ε * ε = 0) (φ : A →ₗ[R] R) (x : A) (l : List A)
    (hl : ∀ y ∈ l, φ y = φ x) :
    φ ((l.map fun y => (1 : A) + ε • y).prod) = φ 1 + ε * ((l.length : R) * φ x) := by
  rw [firstOrder_prod ε hε, map_add, map_smul, smul_eq_mul]
  congr 2
  induction l with
  | nil => simp
  | cons y l ih =>
      rw [List.sum_cons, map_add, hl y (by simp), ih (fun z hz => hl z (by simp [hz]))]
      simp [List.length_cons]; ring

end FirstOrder

/-! ## 2. A sector trace is not multiplicative across a cut -/

section Sector

variable {R : Type*} [CommRing R] (q qi : R)

/-- `T₁ = T₃` on the two-dimensional representation. -/
def rho1 : Matrix (Fin 2) (Fin 2) R := !![-qi, q; 0, q]

/-- `T₂` on the two-dimensional representation. -/
def rho2 : Matrix (Fin 2) (Fin 2) R := !![q, 0; qi, -qi]

variable {q qi}

theorem rho1_quadratic (h : q * qi = 1) :
    rho1 q qi * rho1 q qi = (q - qi) • rho1 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [rho1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination (-1 : R) * h | linear_combination h

theorem rho2_quadratic (h : q * qi = 1) :
    rho2 q qi * rho2 q qi = (q - qi) • rho2 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [rho2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination (-1 : R) * h | linear_combination h

/-- The braid relation `T₁T₂T₁ = T₂T₁T₂`; since `T₃ = T₁` it also gives `T₂T₃T₂ = T₃T₂T₃`, and
`T₁T₃ = T₃T₁` is trivial, so `ρ` is a representation of `H₄(q)`. -/
theorem rho_braid :
    rho1 q qi * rho2 q qi * rho1 q qi = rho2 q qi * rho1 q qi * rho2 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [rho1, rho2, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem trace_rho1 : (rho1 q qi).trace = q - qi := by
  simp [rho1, Matrix.trace_fin_two]; ring

/-- **The cut defect.**  With `f = 2` the dimension, `f · tr(T₁T₃) − tr(T₁) tr(T₃) = (q + q⁻¹)²`. -/
theorem sector_cut_defect (h : q * qi = 1) :
    2 * (rho1 q qi * rho1 q qi).trace - (rho1 q qi).trace * (rho1 q qi).trace = (q + qi) ^ 2 := by
  rw [rho1_quadratic h, Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one, trace_rho1]
  simp only [Fintype.card_fin, smul_eq_mul, Nat.cast_ofNat]
  linear_combination (-4 : R) * h

/-- **No-go.**  Whenever `[2]_q = q + q⁻¹` is not zero (every `q` that is not a primitive fourth root
of unity, in a domain), the normalised sector trace `tr/2` is not multiplicative across the `2 | 2` cut. -/
theorem sector_cut_ne [IsDomain R] (h : q * qi = 1) (h2 : q + qi ≠ 0) :
    2 * (rho1 q qi * rho1 q qi).trace ≠ (rho1 q qi).trace * (rho1 q qi).trace := by
  intro he
  have := sector_cut_defect h
  rw [he, sub_self] at this
  exact h2 ((pow_eq_zero_iff two_ne_zero).mp this.symm)

end Sector

end QOU.Nuclear.SectorCutLaw
