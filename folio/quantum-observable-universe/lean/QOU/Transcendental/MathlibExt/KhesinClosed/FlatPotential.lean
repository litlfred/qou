import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.CylinderNull

/-!
# The flat angle has the weak derivative of a potential

The flat angle of the circle map of a closed curve `η` in `ℝ³` differs from the angle by a bounded
function `defect η`. Off `η` its derivative is a multiple of Gauss's field `gfield η`
(`hasFDerivAt_defect`). Almost every line parallel to an axis misses `η`, so partial integration
against a function of class `C¹` with compact support holds (`integral_defect_parts`).

Archimedean step: T2 integral_line_parts theorem and partial integration on lines
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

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
    · change Fin.insertNth (α := fun _ => ℝ) i s y i + r * v i = Fin.insertNth (α := fun _ => ℝ) i (s + r) y i
      simp [v, ax]
    · change Fin.insertNth (α := fun _ => ℝ) i s y (i.succAbove j) + r * v (i.succAbove j) =
        Fin.insertNth (α := fun _ => ℝ) i (s + r) y (i.succAbove j)
      simp [v, ax]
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
      (by simpa using ((hg.differentiable one_ne_zero) (e (s, y))).hasFDerivAt) h0
    refine h.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
    change _ = g (e (s, y) + (r - s) • v)
    rw [ea, add_sub_cancel]
  have key := integral_mul_deriv_eq_deriv_mul_of_integrable (fun s _ => d1 s) (fun s _ => d2 s) j2 j1 j3
  refine (integral_add j1 j2).trans ?_
  simp only [Function.comp_apply] at key ⊢
  exact (congrArg _ key).trans (add_neg_cancel _)

end

end MathlibExt.KhesinClosed
