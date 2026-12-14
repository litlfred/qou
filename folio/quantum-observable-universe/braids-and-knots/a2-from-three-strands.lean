import QOU.MassTheory.BorromeanNormalForm
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace QOU.Eightfold.A2

open QOU.BorromeanNF

universe u

/-- **Item 1: the Hecke and braid relations of `H₃(q)` have a model.** For a unit `q`
    the 6×6 left regular matrices satisfy the quadratic relation in factored form
    `(T - q)(T + q⁻¹) = 0` and the braid relation; at `c = 0` (`q = q⁻¹`, e.g.
    `q = 1`) both are involutions, so they satisfy the Coxeter relations of
    `W(A₂) ≅ S₃`. -/
theorem hecke_braid_model {R : Type u} [CommRing R] (q : Rˣ) :
    let c : R := (q : R) - ↑q⁻¹
    (L1 c - (q : R) • 1) * (L1 c + (↑q⁻¹ : R) • 1) = 0 ∧
    (L2 c - (q : R) • 1) * (L2 c + (↑q⁻¹ : R) • 1) = 0 ∧
    L1 c * L2 c * L1 c = L2 c * L1 c * L2 c ∧
    L1 (0 : R) * L1 0 = 1 ∧ L2 (0 : R) * L2 0 = 1 := by
  intro c
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have fac : ∀ T : Matrix (Fin 6) (Fin 6) R, T * T = c • T + 1 →
      (T - (q : R) • 1) * (T + (↑q⁻¹ : R) • 1) = 0 := by
    intro T hT
    have e : (T - (q : R) • 1) * (T + (↑q⁻¹ : R) • 1)
        = T * T - c • T - ((q : R) * ↑q⁻¹) • 1 := by
      simp only [sub_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one,
        smul_smul, c, sub_smul]
      rw [mul_comm (↑q⁻¹ : R) (q : R)]
      abel
    rw [e, hT, hq, one_smul]; abel
  refine ⟨fac _ (L1_hecke c), fac _ (L2_hecke c), L_braid c, ?_, ?_⟩
  · simpa using L1_hecke (0 : R)
  · simpa using L2_hecke (0 : R)

/-- The Cartan matrix of `A₂`. -/
def cartan : Matrix (Fin 2) (Fin 2) ℤ := !![2, -1; -1, 2]

/-- **Item 3: the roots of `A₂`.** The integer vectors of Cartan norm `2`,
    `vᵀ A v = 2`, are exactly the six roots `±α₁, ±α₂, ±(α₁ + α₂)`. -/
theorem roots_A2 (x y : ℤ) :
    2 * x * x - 2 * x * y + 2 * y * y = 2 ↔
      (x, y) ∈ ({(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)} : Set (ℤ × ℤ)) := by
  constructor
  · intro h
    have hy : y ^ 2 ≤ 1 := by nlinarith [sq_nonneg (2 * x - y)]
    have hx : x ^ 2 ≤ 1 := by nlinarith [sq_nonneg (2 * y - x)]
    have hy' : -1 ≤ y ∧ y ≤ 1 := ⟨by nlinarith, by nlinarith⟩
    have hx' : -1 ≤ x ∧ x ≤ 1 := ⟨by nlinarith, by nlinarith⟩
    obtain ⟨hx1, hx2⟩ := hx'; obtain ⟨hy1, hy2⟩ := hy'
    interval_cases x <;> interval_cases y <;> simp_all
  · intro h
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      norm_num

/-- **Item 4: the quantum Killing form.** With `[n]_q (q - q⁻¹) = qⁿ - q⁻ⁿ`, the
    entries `[2]_q = q + q⁻¹` and `[-1]_q = -1` solve the defining identities, and at
    `q = 1` they return the Cartan entries `2` and `-1`. -/
theorem quantum_killing_A2 {R : Type u} [CommRing R] (q : Rˣ) :
    ((q : R) + ↑q⁻¹) * ((q : R) - ↑q⁻¹) = (q : R) ^ 2 - (↑q⁻¹ : R) ^ 2 ∧
    (-1 : R) * ((q : R) - ↑q⁻¹) = (↑q⁻¹ : R) - (q : R) ∧
    ((1 : Rˣ) : R) + ↑(1 : Rˣ)⁻¹ = 2 := by
  refine ⟨by ring, by ring, ?_⟩
  simp; norm_num

/-- **`A₂` from three strands, items 1, 3 and 4 bundled.** The Hecke and braid
    relations have the 6×6 model (with involutions at `c = 0`); the Cartan matrix
    has diagonal `2` and off-diagonal `-1`; its norm-`2` integer vectors are the six
    roots; and the quantum Killing entries `[2]_q`, `[-1]_q` return `2`, `-1` at
    `q = 1`. Readings of angles through `cos(π/m)` are not formalised. -/
theorem a2_from_three_strands {R : Type u} [CommRing R] (q : Rˣ) :
    ((L1 ((q : R) - ↑q⁻¹) - (q : R) • 1) * (L1 ((q : R) - ↑q⁻¹) + (↑q⁻¹ : R) • 1) = 0 ∧
      (L2 ((q : R) - ↑q⁻¹) - (q : R) • 1) * (L2 ((q : R) - ↑q⁻¹) + (↑q⁻¹ : R) • 1) = 0 ∧
      L1 ((q : R) - ↑q⁻¹) * L2 ((q : R) - ↑q⁻¹) * L1 ((q : R) - ↑q⁻¹)
        = L2 ((q : R) - ↑q⁻¹) * L1 ((q : R) - ↑q⁻¹) * L2 ((q : R) - ↑q⁻¹) ∧
      L1 (0 : R) * L1 0 = 1 ∧ L2 (0 : R) * L2 0 = 1) ∧
    (cartan 0 0 = 2 ∧ cartan 1 1 = 2 ∧ cartan 0 1 = -1 ∧ cartan 1 0 = -1) ∧
    (∀ x y : ℤ, 2 * x * x - 2 * x * y + 2 * y * y = 2 ↔
      (x, y) ∈ ({(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)} : Set (ℤ × ℤ))) ∧
    (((q : R) + ↑q⁻¹) * ((q : R) - ↑q⁻¹) = (q : R) ^ 2 - (↑q⁻¹ : R) ^ 2 ∧
      (-1 : R) * ((q : R) - ↑q⁻¹) = (↑q⁻¹ : R) - (q : R) ∧
      ((1 : Rˣ) : R) + ↑(1 : Rˣ)⁻¹ = 2) :=
  ⟨hecke_braid_model q, by decide, roots_A2, quantum_killing_A2 q⟩

end QOU.Eightfold.A2
