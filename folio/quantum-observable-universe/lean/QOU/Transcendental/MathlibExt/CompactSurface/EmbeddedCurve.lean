import QOU.Transcendental.MathlibExt.CompactSurface.Lift

/-!
# Coordinates that separate points and tangents give a projective curve

`isCurve_of_embeds`: if the functions `z₀, …, zₙ` on `X` separate points and tangents, satisfy the
homogeneous equations `I`, and take every solution of `I` in `ℙⁿ` as a value, then `X` is the
smooth projective curve with the equations `I`.

Archimedean step: T3 isCurve_of_embeds
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

/-- Derivatives of vector-valued maps in the chart. -/
theorem mfderiv_vector {f : X.X → Fin (n + 1) → ℂ} {x : X.X}
    (h : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) f x) :
    (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) f x : ℂ →L[ℂ] Fin (n + 1) → ℂ) (1 : ℂ) =
      deriv (fun w => f ((chartAt ℂ x).symm w)) (chartAt ℂ x x) := by
  refine (congrArg (fun L : ℂ →L[ℂ] Fin (n + 1) → ℂ => L (1 : ℂ))
    (MDifferentiableAt.mfderiv h)).trans ?_
  simp only [writtenInExtChartAt, extChartAt, mfld_simps, fderivWithin_univ]
  rfl

/-- Differentiability of vector-valued maps in the chart. -/
theorem mdifferentiableAt_vector {f : X.X → Fin (n + 1) → ℂ} {x : X.X}
    (h : ∀ i, DifferentiableAt ℂ (fun w => f ((chartAt ℂ x).symm w) i) (chartAt ℂ x x)) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) f x := by
  have hx := mem_chart_source ℂ x
  have h0 : DifferentiableAt ℂ (fun w => f ((chartAt ℂ x).symm w)) (chartAt ℂ x x) :=
    differentiableAt_pi.2 h
  have h1 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ)
      (fun y => f ((chartAt ℂ x).symm (chartAt ℂ x y))) x :=
    (mdifferentiableAt_iff_differentiableAt.2 h0).comp x
      ((mdifferentiable_chart x).mdifferentiableAt hx)
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [(chartAt ℂ x).open_source.eventually_mem hx] with y hy
  rw [(chartAt ℂ x).left_inv hy]

variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

theorem regular_differentiable {F : Mero X.X} {x : X.X} (h : 0 ≤ ord x F) :
    DifferentiableAt ℂ (fun w => regular F ((chartAt ℂ x).symm w)) (chartAt ℂ x x) :=
  ((regular_spec F (mk_rep F) x).2 h).differentiableAt

theorem lift_mdifferentiableAt {x₀ x : X.X} (h : ∀ i, 0 ≤ ord x (z i / z (j x₀))) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (lift z j x₀) x :=
  mdifferentiableAt_vector fun i => regular_differentiable (h i)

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
  exact (smul_eq_zero.1 hst).resolve_right (lift_ne_zero hj x)

/-- **The lift separates points.** -/
theorem lift_injective (hj : ∀ x, IsMin z x (j x)) (hE : Embeds ℂ z) {x y : X.X}
    (h : ∃ c : ℂ, lift z j x x = c • lift z j y y) : x = y := by
  obtain ⟨c, hc⟩ := h
  by_contra hne
  obtain ⟨a, h0, ⟨i, hi, h1⟩, h2⟩ := hE.sep (ord x) (ord_mem x) (ord y) (ord_mem y)
    fun e => hne (ord_injective e)
  have hx : ∑ i, a i * lift z j x x i = 0 := by
    refine (val_comb hj x a).unique (.inr ?_)
    rw [map_zero, sub_zero, ord_div x h0 (hj x).1]
    have := (hj x).2 i hi
    omega
  have hy : ∑ i, a i * lift z j y y i ≠ 0 := fun hy => by
    have h3 := val_comb hj y a
    rw [hy] at h3
    have h4 : (∑ i, a i • z i) / z (j y) - algebraMap ℂ _ 0 ≠ 0 := by
      rw [map_zero, sub_zero]; exact div_ne_zero h0 (hj y).1
    have h5 := h3.resolve_left h4
    rw [map_zero, sub_zero, ord_div y h0 (hj y).1] at h5
    have := h2 _ (hj y).1
    omega
  have h6 : ∑ i, a i * lift z j x x i = c * ∑ i, a i * lift z j y y i := by
    rw [hc, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by
      rw [Pi.smul_apply, smul_eq_mul]; ring
  rw [hx] at h6
  have hc0 : c = 0 := (mul_eq_zero.1 h6.symm).resolve_right hy
  rw [hc0, zero_smul] at hc
  exact lift_ne_zero hj x hc

open MvPolynomial in
/-- Values of polynomials. -/
theorem Val.aeval {x : X.X} {F : Fin (n + 1) → Mero X.X} {v : Fin (n + 1) → ℂ}
    (h : ∀ i, Val x (F i) (v i)) (p : MvPolynomial (Fin (n + 1)) ℂ) :
    Val x (MvPolynomial.aeval F p) (eval v p) := by
  induction p using MvPolynomial.induction_on with
  | C a => rw [MvPolynomial.aeval_C, eval_C]; exact Val.const x a
  | add p q hp hq => rw [map_add, map_add]; exact hp.add hq
  | mul_X p i hp => rw [map_mul, map_mul, MvPolynomial.aeval_X, eval_X]; exact hp.mul (h i)

open MvPolynomial in
/-- **A projective curve from its function field.** -/
theorem isCurve_of_embeds {I : Set (MvPolynomial (Fin (n + 1)) ℂ)} (hz : z ≠ 0)
    (hE : Embeds ℂ z)
    (hhom : ∀ p ∈ I, ∃ d : ℕ, ∀ (c : ℂ) (v : Fin (n + 1) → ℂ), eval (c • v) p = c ^ d * eval v p)
    (heq : ∀ p ∈ I, ∀ i, z i ≠ 0 → MvPolynomial.aeval (fun l => z l / z i) p = 0)
    (hsurj : ∀ v : Fin (n + 1) → ℂ, v ≠ 0 → (∀ p ∈ I, eval v p = 0) →
      ∃ ν ∈ curvePoints ℂ (Mero X.X), HasRatios ℂ ν z v) : IsCurve X I := by
  choose j hj using fun x : X.X => exists_isMin hz x
  refine ⟨lift z j, fun x₀ => ?_, lift_independent hj hE, fun x y => lift_injective hj hE,
    fun v hv => ⟨fun h => ?_, ?_⟩⟩
  · filter_upwards [lift_change hj x₀] with x hx
    exact ⟨lift_mdifferentiableAt hx.1, hx.2⟩
  · obtain ⟨ν, hν, i, hvi, hzi, h1⟩ := hsurj v hv h
    obtain ⟨x, rfl⟩ := mem_curvePoints_iff_ord.1 hν
    have h2 : ∀ l, v l / v i = lift z j x x l * (v (j x) / v i) := fun l => by
      have h3 := (val_lift hj x l).mul (h1 (j x) : Val x _ _)
      rw [div_mul_div_cancel₀ (hj x).1] at h3
      exact Val.unique (h1 l) h3
    have h4 : v (j x) ≠ 0 := fun h0 => by
      have := h2 i
      rw [h0, zero_div, mul_zero, div_self hvi] at this
      exact one_ne_zero this
    refine ⟨x, v (j x), h4, funext fun l => ?_⟩
    have := h2 l
    rw [← mul_div_assoc, div_left_inj' hvi] at this
    rw [this, Pi.smul_apply, smul_eq_mul, mul_comm]
  · rintro ⟨x, c, -, rfl⟩ p hp
    obtain ⟨d, hd⟩ := hhom p hp
    rw [hd]
    have h1 := Val.aeval (val_lift hj x) p
    rw [heq p hp _ (hj x).1] at h1
    have h2 : eval (lift z j x x) p = 0 := h1.unique (by
      have := Val.const x 0
      rwa [map_zero] at this)
    rw [h2, mul_zero]

end CompactSurface
