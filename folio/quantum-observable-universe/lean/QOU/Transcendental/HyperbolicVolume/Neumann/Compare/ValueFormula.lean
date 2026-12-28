import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.EdgeLogTangent
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueFormula.SumValue

/-!
# The sum of Rogers dilogarithms in Neumann's form

Archimedean step: T3 LabelData.value
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The value** in Neumann's form. -/
theorem LabelData.value (E : LabelData h Γ z) (hz : ∀ i, 0 < (z i).im) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * (Real.pi * I)) {c' c'' : Fin n → ℂ}
    (hc : IsSolution h l m c' c'') {lam : ι → ℂ}
    (hf : ∀ j, IsFilling ((m j).eval (linkCochain (logParam z))) ((l j).eval (linkCochain (logParam z))) (lam j)) {N : Fin n × Fin 3 → ℤ}
    (hN : ∀ x, E.L.edgeLog x = logParam z x + N x * (Real.pi * I)) {X : ℂ} {C : ℤ}
    (hX : cls X = ∑ i, E.L.R i (.v 0) (.v 1) (.v 2) (.v 3) - ∑ p ∈ faceRep G, E.L.defect p + C • cls (Real.pi ^ 2 / 3)) :
    ∃ j : ℤ, X + simplicialSum c' c'' z = n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi * I / 2 * ∑ j, lam j +
      Real.pi ^ 2 / 2 * (∑ i, (N (i, 1) * c' i + N (i, 0) * c'' i) + E.L.total N) + j * Real.pi ^ 2 := by
  obtain ⟨j, hj⟩ := E.sum_value hz hN hX c' c''
  have h48 : IsLeftRegular (48 : ℂ) := IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (by norm_num)
  have hy : IsTangent G fun k => logParam z k - (Real.pi * I) * logTriple 1 c' c'' k := hc.isTangent he
  have hT : IsTangent G fun k => E.L.edgeLog k - 1 * (logParam z k - (Real.pi * I) * logTriple 1 c' c'' k) := by
    refine ⟨fun i => ?_, fun φ hφ => ?_⟩
    · rw [sum_sub_distrib, E.isTangent.tet, ← mul_sum, hy.tet]; ring
    · rw [edgeSum_sub_mul, E.isTangent.edge φ hφ, hy.edge φ hφ]; ring
  have key := hT.symplectic h48 h hB hy
  simp only [eval_sub_mul, hc.l, hc.m, mul_zero, sub_zero] at key
  have hcr : ∀ j, (l j).crossing (m j) ≠ 0 := fun j => by rw [hB.self]; decide
  choose t ht using fun j => E.cusp_period (hcr j) (hf j)
  have k1 : 2 * omega (fun k => E.L.edgeLog k - 1 * (logParam z k - (Real.pi * I) * logTriple 1 c' c'' k))
      (fun k => logParam z k - (Real.pi * I) * logTriple 1 c' c'' k) = -(2 * (Real.pi * I)) * (∑ j, lam j + 2 * (Real.pi * I) * (∑ j, t j : ℤ)) := by
    rw [key]
    push_cast
    rw [mul_sum, ← sum_add_distrib, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [← ht j]; ring
  have k2 : omega (fun k => E.L.edgeLog k - 1 * (logParam z k - (Real.pi * I) * logTriple 1 c' c'' k))
      (fun k => logParam z k - (Real.pi * I) * logTriple 1 c' c'' k) = (Real.pi * I) * ∑ i, ((N (i, 1) - c'' i) * log (z i) +
        (N (i, 0) + c' i) * log (1 - z i)) + Real.pi ^ 2 * ∑ i, (N (i, 1) * c' i + N (i, 0) * c'' i) := by
    rw [omega, mul_sum, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [hN, hN]
    show (-log (1 - z i) + N (i, 1) * (Real.pi * I) - 1 * (-log (1 - z i) - Real.pi * I * -c'' i)) * (log (z i) - Real.pi * I * c' i) -
      (log (z i) + N (i, 0) * (Real.pi * I) - 1 * (log (z i) - Real.pi * I * c' i)) * (-log (1 - z i) - Real.pi * I * -c'' i) = _
    linear_combination (-(Real.pi : ℂ) ^ 2 * (N (i, 1) * c' i + N (i, 0) * c'' i)) * I_sq
  refine ⟨j - ∑ j, t j, ?_⟩
  rw [hj]
  rw [k2] at k1
  push_cast at k1 ⊢
  linear_combination (-1 / 4 : ℂ) * k1 + (Real.pi : ℂ) ^ 2 * (∑ j, (t j : ℂ)) * I_sq

end QOU.HyperbolicVolume.Neumann
