import QOU.Core.AngledGluingAlternating
import QOU.Core.AngledGluingDual
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.EdgeLogTangent

/-!
# The Dehn invariant of the logarithms of the labels

Archimedean step: T3 LabelData.sum_edgeLog_form_of_dep
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The Dehn invariant of the logarithms of the labels vanishes** if the logarithms of the two curves at every cusp are integral multiples of one
number `ω`. -/
theorem LabelData.sum_edgeLog_form_of_dep (E : LabelData h Γ z) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis ℤ l m)
    (hdep : ∀ j, ∃ (ω : ℂ) (a b : ℤ), (l j).eval (linkCochain E.L.edgeLog) = a * ω ∧ (m j).eval (linkCochain E.L.edgeLog) = b * ω) {A : Type*}
    [AddCommGroup A] (B : ℂ →+ ℂ →+ A) (hB0 : ∀ v, B v v = 0) : ∑ i, B (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 0 := by
  -- half of the logarithms
  let y : Fin n × Fin 3 → ℂ := fun k => 1 / 2 * E.L.edgeLog k
  have hy : IsTangent G y := by
    have e : y = fun k => (0 : Fin n × Fin 3 → ℂ) k - -(1 / 2) * E.L.edgeLog k := by
      funext k
      simp [y]
    refine ⟨fun i => by simp only [y, ← mul_sum, E.isTangent.tet, mul_zero], fun φ hφ => ?_⟩
    rw [e, edgeSum_sub_mul, E.isTangent.edge φ hφ, edgeSum_eq_count]
    simp
  have hev : ∀ C : (linkSides h).Curve, C.eval (linkCochain y) = 1 / 2 * C.eval (linkCochain E.L.edgeLog) := fun C => C.eval_mul _ _
  haveI : IsAddTorsionFree ℂ := IsAddTorsionFree.of_noZeroSMulDivisors_int inferInstance
  have key := two_nsmul_sum_alternating h hB B hB0 hy
  rw [sum_eq_zero (s := univ) (f := fun j => B ((l j).eval (linkCochain y)) ((m j).eval (linkCochain y))) fun j _ => ?_] at key
  · have e : ∀ k, E.L.edgeLog k = y k + y k := fun k => by simp only [y]; ring
    have e2 : ∑ i, B (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 2 • (2 • ∑ i, B (y (i, 0)) (y (i, 1))) := by
      simp only [smul_sum, two_nsmul]
      refine sum_congr rfl fun i _ => ?_
      rw [e (i, 0), e (i, 1)]
      simp only [map_add, AddMonoidHom.add_apply]
    rw [e2, key, smul_zero]
  · obtain ⟨ω, a, b, ha, hb⟩ := hdep j
    have e1 : ∀ c : ℤ, 1 / 2 * (c * ω) = c • (1 / 2 * ω) := fun c => by rw [zsmul_eq_mul]; ring
    show B ((l j).eval (linkCochain y)) ((m j).eval (linkCochain y)) = 0
    rw [hev, hev, ha, hb, e1, e1, map_zsmul, map_zsmul, AddMonoidHom.zsmul_apply, hB0, smul_zero, smul_zero]

end QOU.HyperbolicVolume.Neumann
