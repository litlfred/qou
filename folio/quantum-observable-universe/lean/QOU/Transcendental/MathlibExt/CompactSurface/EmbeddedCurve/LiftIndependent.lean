import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.LiftMdifferentiableAt

/-!
# Coordinates that separate points and tangents give a projective curve: `lift_independent`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 lift_independent
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}
variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The lift is an immersion.** -/
theorem lift_independent (hj : ∀ x, IsMin z x (j x)) (hE : Embeds ℂ z) (x : X.X) :
    LinearIndependent ℂ ![lift z j x x,
      (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x) x (1 : ℂ) : Fin (n + 1) → ℂ)] := by
  obtain ⟨a, i₀, h0, hi₀, h1, h2⟩ := hE.tan (ord x) (ord_mem x)
  have hzj := (hj x).1
  have hoi : ord x (z i₀) = ord x (z (j x)) := le_antisymm (h1 _ hzj) ((hj x).2 _ hi₀)
  set f := ∑ i, a i • z i with hf
  have hG0 : f / z (j x) ≠ 0 := div_ne_zero h0 hzj
  have hG1 : ord x (f / z (j x)) = 1 := by rw [ord_div x h0 hzj, h2, hoi]; ring
  have hd := deriv_regular_ne_zero hG0 hG1
  -- the combination of the coordinates is the regular representative of `f / zⱼ`
  have hev : ∀ᶠ y in 𝓝 x, ∑ i, a i * lift z j x y i = regular (f / z (j x)) y := by
    filter_upwards [lift_change hj x, eventually_ord_nonneg (F := f / z (j x)) (x := x)
      (by rw [hG1]; exact zero_le_one)] with y hy hy'
    refine Val.unique (x := y) (F := f / z (j x)) ?_ (val_regular hy')
    have h3 : f / z (j x) = ∑ i, algebraMap ℂ _ (a i) * (z i / z (j x)) := by
      rw [hf, Finset.sum_div]
      exact Finset.sum_congr rfl fun i _ => by rw [Algebra.smul_def, mul_div_assoc]
    rw [h3]
    exact Val.sum _ fun i => (Val.const y (a i)).mul (val_regular (hy.1 i))
  have hL0 : ∑ i, a i * lift z j x x i = 0 := by
    rw [hev.self_of_nhds]
    refine (val_regular (by rw [hG1]; exact zero_le_one)).unique ?_
    refine .inr ?_
    rw [map_zero, sub_zero, hG1]
  have hx := mem_chart_source ℂ x
  have hdi : ∀ i, DifferentiableAt ℂ (fun w => lift z j x ((chartAt ℂ x).symm w) i)
      (chartAt ℂ x x) := fun i => regular_differentiable ((hj x).nonneg i)
  have hL1 : ∑ i, a i * (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x) x (1 : ℂ) :
      Fin (n + 1) → ℂ) i ≠ 0 := by
    have e1 := mfderiv_vector (lift_mdifferentiableAt (z := z) (j := j) (hj x).nonneg)
    have e2 : ∀ i, (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x) x (1 : ℂ) :
        Fin (n + 1) → ℂ) i = deriv (fun w => lift z j x ((chartAt ℂ x).symm w) i)
          (chartAt ℂ x x) := fun i => by
      refine (congrFun e1 i).trans ?_
      rw [deriv_pi hdi]
    simp only [e2]
    have e3 : HasDerivAt (fun w => ∑ i, a i * lift z j x ((chartAt ℂ x).symm w) i)
        (∑ i, a i * deriv (fun w => lift z j x ((chartAt ℂ x).symm w) i) (chartAt ℂ x x))
        (chartAt ℂ x x) :=
      HasDerivAt.fun_sum fun i _ => (hdi i).hasDerivAt.const_mul (a i)
    rw [← e3.deriv]
    have e4 : (fun w => ∑ i, a i * lift z j x ((chartAt ℂ x).symm w) i) =ᶠ[𝓝 (chartAt ℂ x x)]
        fun w => regular (f / z (j x)) ((chartAt ℂ x).symm w) := by
      have := ((chartAt ℂ x).continuousAt_symm ((chartAt ℂ x).map_source hx)).tendsto
      rw [(chartAt ℂ x).left_inv hx] at this
      exact this.eventually hev
    rw [e4.deriv_eq]
    exact hd
  rw [LinearIndependent.pair_iff]
  intro s t hst
  have h5 : s * ∑ i, a i * lift z j x x i + t * ∑ i, a i *
      (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x) x (1 : ℂ) : Fin (n + 1) → ℂ) i = 0 := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun i _ => ?_
    have h6 : s * lift z j x x i + t *
      (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x) x (1 : ℂ) : Fin (n + 1) → ℂ) i = 0 :=
      congrFun hst i
    linear_combination a i * h6
  rw [hL0, mul_zero, zero_add] at h5
  have ht : t = 0 := (mul_eq_zero.1 h5).resolve_right hL1
  refine ⟨?_, ht⟩
  rw [ht, zero_smul, add_zero] at hst
  exact (eq_zero_or_eq_zero_of_smul_eq_zero hst).resolve_right (lift_ne_zero hj x)

end CompactSurface
