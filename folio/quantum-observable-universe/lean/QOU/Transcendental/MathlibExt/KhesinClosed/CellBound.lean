import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint
import QOU.Transcendental.MathlibExt.KhesinClosed.Wind

/-!
# The linking number with a small cell

The linking number of a loop `a` with the boundary of a cell that lies in a chart is at most a
constant times the integral of `1/r²` over `a` and the four edges of the cell (`link_cell_le`).

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma speed_rev' {f : ℝ → R3} {E : ℝ} (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv f t) ≤ E) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (rev 1 f) t) ≤ E := by
  filter_upwards [ae_affine h (neg_ne_zero.2 one_ne_zero) 1] with t h1 ht
  have h2 : deriv (rev 1 f) t = -deriv f (1 - t) := deriv_comp_const_sub f 1 t
  have e : (-1 : ℝ) * t + 1 = 1 - t := by ring
  rw [e] at h1
  rw [h2, ← neg_one_smul ℝ, nrm_smul, abs_neg, abs_one, one_mul]
  exact h1 ⟨by linarith [ht.2], by linarith [ht.1]⟩

lemma speed_jn' {f g : ℝ → R3} {E : ℝ} (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv f t) ≤ E)
    (h' : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv g t) ≤ E) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (jn f g) t) ≤ 2 * E := by
  have h3 : ∀ᵐ t : ℝ, t ∉ ({1 / 2} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 ((countable_singleton _).measure_zero _)
  filter_upwards [ae_affine h two_ne_zero 0, ae_affine h' two_ne_zero (-1), h3] with t h1 h2 h4 ht
  rw [mem_singleton_iff] at h4
  rcases lt_or_gt_of_ne h4 with h5 | h5
  · have e : jn f g =ᶠ[𝓝 t] fun s => f (2 * s) := by
      filter_upwards [Iio_mem_nhds h5] with s hs using jn_left _ _ (le_of_lt hs)
    rw [e.deriv_eq, deriv_comp_mul_left, nrm_smul, abs_two]
    rw [add_zero] at h1
    exact mul_le_mul_of_nonneg_left (h1 ⟨by linarith [ht.1], by linarith⟩) zero_le_two
  · have e : jn f g =ᶠ[𝓝 t] fun s => g (2 * s + -1) := by
      filter_upwards [Ioi_mem_nhds h5] with s hs
      rw [jn, if_neg (not_le.2 hs)]; congr 1
    have h6 : deriv (fun s => g (2 * s + -1)) t = (2 : ℝ) • deriv g (2 * t + -1) := by
      rw [deriv_comp_mul_left (f := fun s => g (s + -1)), deriv_comp_add_const]
    rw [e.deriv_eq, h6, nrm_smul, abs_two]
    exact mul_le_mul_of_nonneg_left (h2 ⟨by linarith, by linarith [ht.2]⟩) zero_le_two

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M}

omit [ChartedSpace H M] in
lemma speed_bdry {k : OpenPartialHomeomorph M R3} {E : ℝ} {e : Fin 4 → ℝ → M}
    (h : ∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i t)) t) ≤ E) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      nrm (deriv (fun t => k (bdry (e 0) (e 1) (e 2) (e 3) t)) t) ≤ 4 * E := by
  have h1 := speed_jn' (speed_jn' (h 0) (h 1)) (speed_jn' (speed_rev' (h 2)) (speed_rev' (h 3)))
  have e1 : (fun t => k (bdry (e 0) (e 1) (e 2) (e 3) t)) =
      jn (jn (fun t => k (e 0 t)) fun t => k (e 1 t))
        (jn (rev 1 fun t => k (e 2 t)) (rev 1 fun t => k (e 3 t))) := by
    funext t
    simp only [bdry, jn, rev]
    split_ifs <;> rfl
  rw [e1]
  filter_upwards [h1] with t h2 ht
  exact (h2 ht).trans_eq (by ring)

/-- The linking number with the boundary of a cell in a chart, by the absolute Gauss integrals. -/
theorem link_cell_gauss (hμ : IsVolumeForm μ) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k)
    {ρ E R : ℝ} (hE0 : 0 ≤ E) (hR : ρ + 4 * E < R) {a : ℝ → M} (ha : IsLoop I a)
    {e : Fin 4 → ℝ → M}
    (hc : CellEnds (e 0) (e 1) (e 2) (e 3)) (hs : ∀ i, PiecewiseC1 I (e i) 1)
    (hin : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i t ∈ k.source ∧ nrm (k (e i t)) ≤ ρ)
    (hE : ∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i t)) t) ≤ E)
    {n : ℤ} (hn : Link μ a (bdry (e 0) (e 1) (e 2) (e 3)) n) :
    ENNReal.ofReal |(n : ℝ)| ≤ 4 * ∑ i, absGauss k R a (e i) := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  have hb : IsLoop I (bdry (e 0) (e 1) (e 2) (e 3)) := isLoop_bdry hc (hs 0) (hs 1) (hs 2) (hs 3)
  have hbin : ∀ t ∈ Icc (0 : ℝ) 1, bdry (e 0) (e 1) (e 2) (e 3) t ∈ k.source ∧
      nrm (k (bdry (e 0) (e 1) (e 2) (e 3) t)) ≤ ρ :=
    bdry_mem (A := {x | x ∈ k.source ∧ nrm (k x) ≤ ρ}) (hin 0) (hin 1) (hin 2) (hin 3)
  obtain ⟨hη, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb fun t ht => (hbin t ht).1
  have hsp := speed_bdry (k := k) hE
  have h2 := windingNo_le_absGauss hk hη (fun t ht => (hbin t ht).1) ha hn.1
    (fun t ht => (hbin t ht).2) (by positivity : 0 ≤ 4 * E)
    ((ae_restrict_iff' measurableSet_Ioc).2 (by
      filter_upwards [hsp] with t h ht using h (Ioc_subset_Icc_self ht))) hR
  have hσ1 : |((σ : ℤ) : ℝ)| ≤ 1 := by cases σ <;> simp
  have h3 : |(n : ℝ)| ≤ |windingNo k 1 (fun t => k (bdry (e 0) (e 1) (e 2) (e 3) t)) a 1| := by
    rw [h1, abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) hσ1
  have hac := continuousOn_of_piecewise ha.piecewise
  refine (ENNReal.ofReal_le_ofReal h3).trans (h2.trans (mul_le_mul_left' (le_of_eq ?_) _))
  rw [absGauss_bdry R hac fun c hc => ?_, Fin.sum_univ_four]
  rcases hc with rfl | rfl | rfl | rfl
  all_goals exact ⟨continuousOn_of_piecewise (hs _), fun t ht => (hin _ t ht).1⟩

/-- **The linking number with the boundary of a cell in a chart.** -/
theorem link_cell_le (hμ : IsVolumeForm μ) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {ρ E A R : ℝ} (hE0 : 0 ≤ E) (hR : ρ + 4 * E < R) {a : ℝ → M} (ha : IsLoop I a)
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ k.source → nrm (k (a s)) ≤ R →
      nrm (deriv (fun t => k (a t)) s) ≤ A) {e : Fin 4 → ℝ → M}
    (hc : CellEnds (e 0) (e 1) (e 2) (e 3)) (hs : ∀ i, PiecewiseC1 I (e i) 1)
    (hin : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i t ∈ k.source ∧ nrm (k (e i t)) ≤ ρ)
    (hE : ∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i t)) t) ≤ E)
    {n : ℤ} (hn : Link μ a (bdry (e 0) (e 1) (e 2) (e 3)) n) :
    ENNReal.ofReal |(n : ℝ)| ≤ 4 * ∑ i, ENNReal.ofReal (6 * (A * E)) * dbl k R a (e i) := by
  have hac := continuousOn_of_piecewise ha.piecewise
  refine (link_cell_gauss hμ hk hE0 hR ha hc hs hin hE hn).trans
    (mul_le_mul_left' (Finset.sum_le_sum fun i _ => ?_) _)
  exact absGauss_le_kap hac hA (fun t ht => ⟨(hin i t ht).1, (hin i t ht).2.trans (by linarith)⟩)
    (hE i)

end

end MathlibExt.KhesinClosed
