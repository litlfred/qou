import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound
import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The flat angle has the weak derivative of a potential

The flat angle of the circle map of a closed curve `η` in `ℝ³` differs from the angle by a bounded
function `defect η`. Off `η` its derivative is a multiple of Gauss's field `gfield η`
(`hasFDerivAt_defect`). Almost every line parallel to an axis misses `η`, so partial integration
against a function of class `C¹` with compact support holds (`integral_defect_parts`).

Archimedean step: T2 Fubini's theorem and partial integration on lines
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Gauss's field of the curve `η`, at `x`, in the direction `v`. -/
def gfield (η : ℝ → R3) (x v : R3) : ℝ := ∫ t in Ioc (0 : ℝ) 1, gauss x (η t) v (deriv η t)

/-- `flatDens` on the circle. -/
def cdens (z : Circle) : ℝ := 4 * max 0 (-(z : ℂ).re) ^ 2

lemma cdens_exp (θ : ℝ) : cdens (Circle.exp θ) = flatDens θ := by
  rw [cdens, flatDens, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]

lemma continuous_cdens : Continuous cdens := by unfold cdens; fun_prop

lemma cdens_mem (z : Circle) : 0 ≤ cdens z ∧ cdens z ≤ 4 := by
  obtain ⟨θ, rfl⟩ := exp_surj z
  rw [cdens_exp]; exact flatDens_mem θ

/-- The flat angle minus the angle, as a function on the circle. -/
def cper (z : Circle) : ℝ := (flat (Complex.arg z) - Complex.arg z) / (2 * Real.pi)

lemma cper_exp (θ : ℝ) : cper (Circle.exp θ) = (flat θ - θ) / (2 * Real.pi) := by
  have h1 : Circle.exp (Complex.arg (Circle.exp θ)) = Circle.exp θ := Circle.exp_arg _
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 h1
  have h2 := flat_period θ n
  rw [cper, hn]
  congr 1; linarith

lemma abs_cper_le (z : Circle) : |cper z| ≤ 5 := by
  have hp := Real.pi_pos
  have h1 := Complex.abs_arg_le_pi z
  have h2 := abs_flat_sub_le 0 (Complex.arg z)
  have h3 : flat 0 = 0 := intervalIntegral.integral_same
  rw [h3, sub_zero, sub_zero] at h2
  rw [cper, abs_div, abs_of_pos (by positivity : 0 < 2 * Real.pi), div_le_iff₀ (by positivity)]
  have h4 := abs_sub (flat (Complex.arg z)) (Complex.arg z)
  linarith

/-- The defect of the curve `η`. -/
def defect (η : ℝ → R3) (x : R3) : ℝ := cper (phase 1 η x)

variable {η : ℝ → R3}

/-- **The angle near a point off the curve**, and its derivative. -/
lemma exists_local_angle (hη : ClosedCurve 1 η) {x : R3} (hx : ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t) :
    ∃ (θ : R3 → ℝ) (L : R3 →L[ℝ] ℝ), (∀ᶠ y in 𝓝 x, phase 1 η y = Circle.exp (θ y)) ∧
      HasFDerivAt θ L x ∧ ∀ v, L v = 2 * Real.pi * gfield η x v := by
  obtain ⟨N, hN, hV⟩ := hη.exists_dir' hx
  have h1 := (hη.hasFDerivAt_cpot hV).2.differentiableAt.hasFDerivAt
  refine ⟨fun y => cpot N 1 η y * 2⁻¹, (2⁻¹ : ℝ) • fderiv ℝ (cpot N 1 η) x, ?_,
    h1.mul_const _, fun v => ?_⟩
  · filter_upwards [(hη.isOpen_V N).mem_nhds hV] with y hy
    rw [phase_eq hη hN hy, div_eq_mul_inv]
  · rw [ContinuousLinearMap.smul_apply, hη.cpot_fderiv_apply hN hV, gfield, smul_eq_mul]
    ring

/-- **The derivative of the defect.** -/
lemma hasFDerivAt_defect (hη : ClosedCurve 1 η) {x : R3} (hx : ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t) :
    ∃ L : R3 →L[ℝ] ℝ, HasFDerivAt (defect η) L x ∧
      ∀ v, L v = (cdens (phase 1 η x) - 1) * gfield η x v := by
  obtain ⟨θ, L, h1, h2, h3⟩ := exists_local_angle hη hx
  have h4 : HasFDerivAt (fun y => (flat (θ y) - θ y) * (2 * Real.pi)⁻¹)
      ((2 * Real.pi)⁻¹ • (flatDens (θ x) • L - L)) x :=
    (((hasDerivAt_flat (θ x)).comp_hasFDerivAt x h2).sub h2).mul_const _
  refine ⟨_, h4.congr_of_eventuallyEq ?_, fun v => ?_⟩
  · filter_upwards [h1] with y hy
    rw [defect, hy, cper_exp, div_eq_mul_inv]
  · have hp := Real.pi_pos.ne'
    rw [h1.self_of_nhds, cdens_exp]
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.sub_apply, h3, smul_eq_mul]
    field_simp

/-! ### Lines -/

/-- The direction of the `i`-th axis. -/
def ax (i : Fin 3) : R3 := Pi.single i 1

/-- The union of the lines with a given direction through a curve is a null set. -/
lemma cylinder_null {γ : ℝ → R3} {S C : Set ℝ} (hC : C.Countable)
    (hd : ∀ s ∈ S \ C, DifferentiableAt ℝ γ s) (v : R3) :
    volume {m | ∃ s ∈ S, ∃ l : ℝ, m = γ s + l • v} = 0 := by
  have h1 : volume ((fun z : ℂ => γ z.re + z.im • v) '' {z | z.re ∈ S \ C}) = 0 := by
    refine volume_plane fun z hz => DifferentiableAt.differentiableWithinAt ?_
    have h2 : DifferentiableAt ℝ (fun z : ℂ => γ z.re) z :=
      (hd _ hz).comp z Complex.reCLM.differentiableAt
    exact h2.add (Complex.imCLM.differentiableAt.smul (differentiableAt_const v))
  have h3 : ∀ s, volume ((fun z : ℂ => γ s + z.im • v) '' univ) = 0 := fun s => by
    refine volume_plane fun z _ => DifferentiableAt.differentiableWithinAt ?_
    exact (differentiableAt_const _).add
      (Complex.imCLM.differentiableAt.smul (differentiableAt_const v))
  have h4 := (measure_biUnion_null_iff hC).2 fun s _ => h3 s
  refine measure_mono_null ?_ (measure_union_null h1 h4)
  rintro m ⟨s, hs, l, rfl⟩
  by_cases hsC : s ∈ C
  · exact Or.inr (mem_iUnion₂.2 ⟨s, hsC, ⟨⟨0, l⟩, mem_univ _, rfl⟩⟩)
  · exact Or.inl ⟨⟨s, l⟩, ⟨hs, hsC⟩, rfl⟩

/-- **Partial integration on lines.** -/
lemma integral_line_parts {F G g : R3 → ℝ} {N : Set R3} (i : Fin 3)
    (hN : ∀ᵐ x : R3, ∀ s : ℝ, x + s • ax i ∉ N)
    (hF : ∀ x ∉ N, HasDerivAt (fun s : ℝ => F (x + s • ax i)) (G x) 0)
    (hg : ContDiff ℝ 1 g) (h1 : Integrable fun x => G x * g x)
    (h2 : Integrable fun x => F x * fderiv ℝ g x (ax i))
    (h3 : Integrable fun x => F x * g x) :
    ∫ x, G x * g x = - ∫ x, F x * fderiv ℝ g x (ax i) := by
  let v : R3 := ax i
  let e := (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm
  have he : MeasurePreserving e := (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm _
  have ea : ∀ (s r : ℝ) y, e (s, y) + r • v = e (s + r, y) := fun s r y => by
    funext j
    refine Fin.succAboveCases i ?_ (fun j => ?_) j
    · simp [e, v, ax, MeasurableEquiv.piFinSuccAbove]
    · simp [e, v, ax, MeasurableEquiv.piFinSuccAbove]
  rw [← sub_eq_zero, sub_neg_eq_add, ← integral_add h1 h2, ← he.integral_comp' _]
  have i1 := he.integrable_comp_emb e.measurableEmbedding |>.2 h1
  have i2 := he.integrable_comp_emb e.measurableEmbedding |>.2 h2
  have i3 := he.integrable_comp_emb e.measurableEmbedding |>.2 h3
  have hN' := he.quasiMeasurePreserving.ae hN
  have i4 := i1.add i2
  rw [Measure.volume_eq_prod] at i1 i2 i3 i4 hN' ⊢
  refine (integral_prod_symm _ i4).trans (integral_eq_zero_of_ae ?_)
  have hN2 := Measure.ae_ae_of_ae_prod (Measure.measurePreserving_swap.quasiMeasurePreserving.ae
      hN')
  filter_upwards [i1.prod_left_ae, i2.prod_left_ae, i3.prod_left_ae, hN2] with y j1 j2 j3 hy
  obtain ⟨s₀, hs₀⟩ := hy.exists
  have hm : ∀ s, e (s, y) ∉ N := fun s => by
    have := hs₀ (s - s₀)
    rwa [Prod.swap_prod_mk, ea, add_sub_cancel] at this
  have d1 : ∀ s, HasDerivAt (fun s => F (e (s, y))) (G (e (s, y))) s := fun s => by
    have h := HasDerivAt.comp_sub_const (x := s) (a := s) (f := fun r => F (e (s, y) + r • v))
      (f' := G (e (s, y))) (by rw [sub_self]; exact hF _ (hm s))
    refine h.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
    beta_reduce
    rw [ea, add_sub_cancel]
  have d2 : ∀ s, HasDerivAt (fun s => g (e (s, y))) (fderiv ℝ g (e (s, y)) v) s := fun s => by
    have h0 : HasDerivAt (fun r : ℝ => e (s, y) + (r - s) • v) v s := by
      simpa using (((hasDerivAt_id s).sub_const s).smul_const v).const_add (e (s, y))
    have h := HasFDerivAt.comp_hasDerivAt (f := fun r : ℝ => e (s, y) + (r - s) • v) (l := g) s
      (l' := fderiv ℝ g (e (s, y)))
      (by simpa using ((hg.differentiable le_rfl) (e (s, y))).hasFDerivAt) h0
    refine h.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
    change _ = g (e (s, y) + (r - s) • v)
    rw [ea, add_sub_cancel]
  have key := integral_mul_deriv_eq_deriv_mul_of_integrable d1 d2 j2 j1 j3
  refine (integral_add j1 j2).trans ?_
  simp only [Function.comp_apply] at key ⊢
  exact (congrArg _ key).trans (add_neg_cancel _)

end

end MathlibExt.KhesinClosed
