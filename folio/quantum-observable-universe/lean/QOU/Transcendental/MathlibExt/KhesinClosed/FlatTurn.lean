import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss
import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums

/-!
# The turn of the flat angle along a path

`flatTurn k η a` is the change of the flat angle of the circle map of `η` along a path `a` that need
not be closed. It adds up over joined paths (`flatTurn_jn`), it is `2π` times the winding number for
loops (`flatTurn_loop`), and it is bounded by the absolute Gauss integral (`flatTurn_le`).

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The flat angle as a map of the circle. -/
def cflat (z : Circle) : Circle := Circle.exp (flat (Complex.arg z))

lemma cflat_exp (θ : ℝ) : cflat (Circle.exp θ) = Circle.exp (flat θ) := by
  have h1 : Circle.exp (Complex.arg (Circle.exp θ)) = Circle.exp θ := Circle.exp_arg _
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 h1
  have h2 := flat_period θ n
  rw [cflat, hn]
  exact Circle.exp_eq_exp.2 ⟨n, by linarith⟩

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M]

/-- The turn of the flat angle along the path `a`. -/
def flatTurn (k : OpenPartialHomeomorph M R3) (η : ℝ → R3) (a : ℝ → M) : ℝ :=
  turn (fun s => cflat (circleMap k 1 η (a s))) 0 1

section

variable {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a a' : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))

include hk hη ha hd

omit [ChartedSpace H M] in
/-- The angle along a path. -/
lemma exists_lift : ∃ θ : ℝ → ℝ, ContinuousOn θ (Icc 0 1) ∧
    ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s) := by
  obtain ⟨θ, h1, h2, -⟩ := isVar_windingNo hk hη ha hd
  exact ⟨θ, h1, h2⟩

omit hk hη ha hd [T2Space M] [ChartedSpace H M] in
lemma isVar_of_lift {θ : ℝ → ℝ} (h1 : ContinuousOn θ (Icc 0 1))
    (h2 : ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s)) :
    IsVar (fun s => cflat (circleMap k 1 η (a s))) 0 1 (flat (θ 1) - flat (θ 0)) :=
  ⟨fun s => flat (θ s), (continuous_iff_continuousAt.2 fun x =>
    (hasDerivAt_flat x).continuousAt).comp_continuousOn h1,
      fun s hs => by beta_reduce; rw [h2 s hs, cflat_exp], rfl⟩

omit hk hη ha hd [T2Space M] [ChartedSpace H M] in
lemma flatTurn_eq {θ : ℝ → ℝ} (h1 : ContinuousOn θ (Icc 0 1))
    (h2 : ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s)) :
    flatTurn k η a = flat (θ 1) - flat (θ 0) := (isVar_of_lift h1 h2).turn_eq zero_le_one

omit [ChartedSpace H M] in
lemma isVar_flatTurn : IsVar (fun s => cflat (circleMap k 1 η (a s))) 0 1 (flatTurn k η a) := by
  obtain ⟨θ, h1, h2⟩ := exists_lift hk hη ha hd
  rw [flatTurn_eq h1 h2]; exact isVar_of_lift h1 h2

omit [ChartedSpace H M] in
lemma flatTurn_loop (hc : a 1 = a 0) : flatTurn k η a = 2 * Real.pi * windingNo k 1 η a 1 := by
  obtain ⟨θ, h1, h2, h3⟩ := isVar_windingNo hk hη ha hd
  obtain ⟨n, hn⟩ := exists_int_windingNo hk hη zero_le_one ha hc hd
  have h5 : θ 1 = θ 0 + n * (2 * Real.pi) := by rw [← hn]; linarith
  rw [flatTurn_eq h1 h2, h5, flat_period, hn]; ring

omit [ChartedSpace H M] in
lemma flatTurn_rev : flatTurn k η (rev 1 a) = - flatTurn k η a := by
  refine IsVar.turn_eq zero_le_one ?_
  exact (isVar_flatTurn hk hη ha hd).comp_neg (σ := fun s => 1 - s) (by fun_prop)
    (fun u hu => ⟨by linarith [hu.2], by linarith [hu.1]⟩) (by norm_num) (by norm_num)

omit [ChartedSpace H M] in
lemma flatTurn_jn (haa : a 1 = a' 0) (ha' : ContinuousOn a' (Icc 0 1))
    (hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a' s ≠ k.symm (η t)) :
    flatTurn k η (jn a a') = flatTurn k η a + flatTurn k η a' := by
  refine IsVar.turn_eq zero_le_one (IsVar.add (r := 1 / 2) (by norm_num) (by norm_num) ?_ ?_)
  · refine ((isVar_flatTurn hk hη ha hd).comp (σ := fun s => 2 * s) (by fun_prop)
      (fun u hu => ⟨by linarith [hu.1], by linarith [hu.2]⟩) (by norm_num) (by norm_num)).congr
      fun u hu => by rw [jn_left _ _ hu.2]
  · refine ((isVar_flatTurn hk hη ha' hd').comp (σ := fun s => 2 * s - 1) (by fun_prop)
      (fun u hu => ⟨by linarith [hu.1], by linarith [hu.2]⟩) (by norm_num) (by norm_num)).congr
      fun u hu => by rw [jn_right haa hu.1]

end

/-- **The flat turn is bounded by the absolute Gauss integral.** -/
theorem flatTurn_le {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {e : ℝ → M}
    (he : ClosedCurve 1 fun t => k (e t)) (hek : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {a : ℝ → M}
    (ha : PiecewiseC1 I a 1) (hd : Apart a e) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (k (e t)) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv (fun t => k (e t)) t) ≤ B)
    (hR : ρ + B < R) :
    ENNReal.ofReal |flatTurn k (fun t => k (e t)) a| ≤
      ENNReal.ofReal (8 * Real.pi) * absGauss k R a e := by
  have hac := continuousOn_of_piecewise ha
  have hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (k (e t)) :=
    fun s hs t ht => by rw [k.left_inv (hek t ht)]; exact hd s hs t ht
  obtain ⟨θ, t1, t2⟩ := exists_lift hk.target he hac hd'
  have h1 := flat_lift_bound hk he ha hd' hρ hB0 hB hR t1 t2
  have h2 := integrableOn_inBall hk he ha hd' R
  rw [flatTurn_eq t1 t2]
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  rw [ENNReal.ofReal_mul (by positivity), absGauss_eq R hac,
    ofReal_integral_eq_lintegral_ofReal h2.abs (Eventually.of_forall fun s => abs_nonneg _)]
  refine mul_le_mul_left' (lintegral_mono fun s => ?_) _
  rw [← Real.enorm_eq_ofReal_abs]
  refine (enorm_integral_le_lintegral_enorm _).trans ?_
  exact lintegral_mono' (Measure.restrict_mono Ioc_subset_Icc_self le_rfl) le_rfl

end

end MathlibExt.KhesinClosed
