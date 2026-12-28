import QOU.Core.AngledGluingAlternating
import QOU.Core.AngledGluingDual
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod.FilledCusp
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ParityOfBranches

/-!
# The class of a surgery in the extended Bloch group, step 7 of 9: `LabelData.sum_edgeLog_form`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 LabelData.sum_edgeLog_form
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The Dehn invariant of the logarithms of the labels vanishes.** At every cusp, complete or filled, the logarithms of the two curves are integral
multiples of one number, so an alternating form is `0` on them. -/
theorem LabelData.sum_edgeLog_form (E : LabelData h Γ z) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis ℤ l m)
    {lam : ι → ℂ} (hf : ∀ j, IsFilling ((m j).eval (linkCochain (logParam z))) ((l j).eval (linkCochain (logParam z))) (lam j)) {A : Type*}
    [AddCommGroup A] (B : ℂ →+ ℂ →+ A) (hB0 : ∀ v, B v v = 0) : ∑ i, B (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 0 := by
  have hdep : ∀ j, ∃ (ω : ℂ) (a b : ℤ), (l j).eval (linkCochain E.L.edgeLog) = a * ω ∧ (m j).eval (linkCochain E.L.edgeLog) = b * ω := fun j => by
    have hzero : ∀ C : (linkSides h).Curve, C.eval (linkCochain (logParam z)) = 0 →
        ∃ a : ℤ, C.eval (linkCochain E.L.edgeLog) = a * (2 * Real.pi * I) := fun C hC => by
      obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 (E.exp_eval C)
      exact ⟨k, by rw [hk, hC, zero_add]⟩
    have h0 : (m j).eval (linkCochain (logParam z)) = 0 → (l j).eval (linkCochain (logParam z)) = 0 →
        ∃ (ω : ℂ) (a b : ℤ), (l j).eval (linkCochain E.L.edgeLog) = a * ω ∧ (m j).eval (linkCochain E.L.edgeLog) = b * ω := fun hm hl => by
      obtain ⟨a, ha⟩ := hzero _ hl
      obtain ⟨b, hb⟩ := hzero _ hm
      exact ⟨_, a, b, ha, hb⟩
    obtain ⟨h1 | ⟨p, q, r, s, hdet, hpq, hrs⟩, h2 | h2⟩ := hf j
    · exact h0 h1.1 h1.2.1
    · exact h0 h1.1 h1.2.1
    · exact h0 h2.1 h2.2.1
    obtain ⟨h4, -⟩ := E.filled_cusp (by rw [hB.self]; decide) hpq hrs h2
    have hd : (p * s - q * r : ℂ) = 1 := by exact_mod_cast hdet
    refine ⟨s * (l j).eval (linkCochain E.L.edgeLog) + r * (m j).eval (linkCochain E.L.edgeLog), p, -q, ?_, ?_⟩
    · linear_combination -(l j).eval (linkCochain E.L.edgeLog) * hd - r * h4
    · push_cast
      linear_combination -(m j).eval (linkCochain E.L.edgeLog) * hd + s * h4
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
