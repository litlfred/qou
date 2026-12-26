import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl
import QOU.Transcendental.MathlibExt.KhesinClosed.MeasureOfCompacts
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# Liouville's theorem near a point

`X` is a field on an open set of `ℝ³` and `q` a function without zeros there, such that `q X` is a
curl. Near each point `X` agrees with a field on `ℝ³` with a flow for all times, and this flow
preserves a measure that has the density `|q|` near the point (`exists_local_flow`).

The proof cuts off the potential, not the field: `curl (χ a)` has no divergence.

Archimedean step: T2 cut-off by smooth functions
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- A function that is cut off inside the open set where it is of class `C¹`. -/
lemma contDiff_cutoff {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {χ : V3 → ℝ}
    (hχ : ContDiff ℝ 1 χ) {W : Set V3} (hW : IsOpen W) (hs : tsupport χ ⊆ W) {f : V3 → F}
    (hf : ContDiffOn ℝ 1 f W) : ContDiff ℝ 1 fun x => χ x • f x := by
  rw [contDiff_iff_contDiffAt]
  intro x
  by_cases hx : x ∈ W
  · exact hχ.contDiffAt.smul (hf.contDiffAt (hW.mem_nhds hx))
  · have h1 : ∀ᶠ y in 𝓝 x, χ y • f y = 0 := by
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds fun h => hx (hs h)] with y hy
      rw [image_eq_zero_of_notMem_tsupport hy, zero_smul]
    exact (contDiffAt_const (c := (0 : F))).congr_of_eventuallyEq h1

lemma curlE_congr {a b : V3 → V3} {x : V3} (h : a =ᶠ[𝓝 x] b) : curlE a x = curlE b x := by
  simp only [curlE, pd, h.fderiv_eq]

/-- The curl of a potential that is cut off is of class `C¹`. -/
lemma contDiff_curlE_cutoff {χ : V3 → ℝ} (hχ : ContDiff ℝ ∞ χ) {W : Set V3} (hW : IsOpen W)
    (hs : tsupport χ ⊆ W) {a : V3 → V3} (ha : ContDiffOn ℝ 1 a W)
    (hc : ContDiffOn ℝ 1 (curlE a) W) : ContDiff ℝ 1 (curlE fun x => χ x • a x) := by
  have hχ1 : ContDiff ℝ 1 χ := hχ.of_le (one_le_two.trans two_le_infty)
  let D : Fin 3 → V3 → ℝ := fun j x => fderiv ℝ χ x (ee j)
  have hD : ∀ j, ContDiff ℝ 1 (D j) := fun j =>
    (hχ.fderiv_right (m := 1) (one_add_one_eq_two.trans_le two_le_infty)).clm_apply contDiff_const
  have hDs : ∀ j, tsupport (D j) ⊆ W := fun j =>
    (closure_minimal (fun x hx => support_fderiv_subset ℝ (f := χ) fun h => (hx : D j x ≠ 0) (by
      simp only [D, h, ContinuousLinearMap.zero_apply])) (isClosed_tsupport χ)).trans hs
  have hak : ∀ k, ContDiffOn ℝ 1 (fun x => a x k) W := fun k => by
    exact (EuclideanSpace.proj k : V3 →L[ℝ] ℝ).contDiff.comp_contDiffOn ha
  have hDa : ∀ j k, ContDiff ℝ 1 fun x => D j x • a x k := fun j k =>
    contDiff_cutoff (hD j) hW (hDs j) (hak k)
  have hpd : ∀ j k x, pd (fun x => χ x • a x) j k x = χ x * pd a j k x + D j x * a x k := by
    intro j k x
    by_cases hx : x ∈ W
    · have h1 := (ha.contDiffAt (hW.mem_nhds hx)).differentiableAt le_rfl
      have h2 := (hχ1.differentiable le_rfl) x
      simp only [pd, fderiv_fun_smul h2 h1, D]
      simp
    · have hx' : x ∉ tsupport χ := fun h => hx (hs h)
      have h1 : (fun x => χ x • a x) =ᶠ[𝓝 x] fun _ => 0 := by
        filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds hx'] with y hy
        rw [image_eq_zero_of_notMem_tsupport hy, zero_smul]
      have h2 : D j x = 0 := image_eq_zero_of_notMem_tsupport fun h => hx (hDs j h)
      simp only [pd, h1.fderiv_eq, h2, image_eq_zero_of_notMem_tsupport hx']
      simp
  have e : (curlE fun x => χ x • a x) = fun x => χ x • curlE a x +
      !₂[D 1 x • a x 2 - D 2 x • a x 1, D 2 x • a x 0 - D 0 x • a x 2,
        D 0 x • a x 1 - D 1 x • a x 0] := by
    funext x
    ext i
    fin_cases i <;> simp [curlE, hpd] <;> ring
  rw [e]
  refine (contDiff_cutoff hχ1 hW hs hc).add ((contDiff_piLp 2).2 fun i => ?_)
  fin_cases i
  · exact (hDa 1 2).sub (hDa 2 1)
  · exact (hDa 2 0).sub (hDa 0 2)
  · exact (hDa 0 1).sub (hDa 1 0)

/-- What `exists_local_flow` gives: a flow `G` on `ℝ³` that follows `X` near `u₀`, and a density
`w` that is `|q|` near `u₀` and that `G` preserves. -/
structure IsLocalFlow (X : V3 → V3) (q : V3 → ℝ) (u₀ : V3) (r : ℝ) (Y : V3 → V3) (K : ℝ≥0) (Ξ : ℝ)
    (G : ℝ → V3 → V3) (w : V3 → ℝ) : Prop where
  lipschitz : LipschitzWith K Y
  bound : ∀ x, ‖Y x‖ ≤ Ξ
  eqOn : EqOn Y X (Metric.ball u₀ r)
  zero : ∀ x, G 0 x = x
  deriv : ∀ x t, HasDerivAt (fun s => G s x) (Y (G t x)) t
  continuous : Continuous w
  density : EqOn w (fun x => |q x|) (Metric.ball u₀ r)
  pres : ∀ t, MeasurePreserving (G t) (volume.withDensity fun x => ENNReal.ofReal (w x))
    (volume.withDensity fun x => ENNReal.ofReal (w x))

/-- Liouville's theorem for a flow on `ℝ³` and a density `w`, as a statement on the measure. -/
lemma pres_of_weight {Y : V3 → V3} {K : ℝ≥0} {w : V3 → ℝ} {G : ℝ → V3 → V3}
    (hK : LipschitzWith K Y) (hYs : HasCompactSupport Y) (hwc : Continuous w) (hw0 : ∀ x, 0 ≤ w x)
    (hV : ContDiff ℝ 1 fun x => w x • Y x) (hdiv : ∀ x, divE (fun x => w x • Y x) x = 0)
    (h0 : ∀ x, G 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => G s x) (Y (G t x)) t) (t : ℝ) :
    MeasurePreserving (G t) (volume.withDensity fun x => ENNReal.ofReal (w x))
      (volume.withDensity fun x => ENNReal.ofReal (w x)) := by
  have hgc : ∀ t, Continuous (G t) := fun t => (lipschitz_space h0 hd hK t).continuous
  have hinv : ∀ s x, G (-s) (G s x) = x := fun s x => by
    rw [← flow_add h0 hd hK, neg_add_cancel, h0]
  let e : V3 ≃ₜ V3 :=
    { toFun := G t
      invFun := G (-t)
      left_inv := hinv t
      right_inv := fun x => by simpa using hinv (-t) x
      continuous_toFun := hgc t
      continuous_invFun := hgc (-t) }
  have hwm : Measurable fun x => ENNReal.ofReal (w x) := hwc.measurable.ennreal_ofReal
  haveI : IsLocallyFiniteMeasure (volume.withDensity fun x => ENNReal.ofReal (w x)) :=
    IsLocallyFiniteMeasure.withDensity_ofReal hwc
  have hcv : ∀ f : V3 → ℝ, ∫ x, f x ∂(volume.withDensity fun x => ENNReal.ofReal (w x)) =
      ∫ x, f x * w x := fun f => by
    rw [integral_withDensity_eq_integral_toReal_smul hwm
      (Eventually.of_forall fun x => ENNReal.ofReal_lt_top)]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only [ENNReal.toReal_ofReal (hw0 x), smul_eq_mul, mul_comm]
  have key : ∀ (s : ℝ) (φ : V3 → ℝ) (L : ℝ≥0), LipschitzWith L φ → HasCompactSupport φ →
      ∫ x, φ (G s x) ∂(volume.withDensity fun x => ENNReal.ofReal (w x)) =
        ∫ x, φ x ∂(volume.withDensity fun x => ENNReal.ofReal (w x)) := by
    intro s φ L hφ hφs
    rw [hcv, hcv]
    exact integral_comp_flow_weight hK hYs hwc hV hdiv h0 hd hφ hφs s
  exact measurePreserving_of_integral (h := e) (fun φ L => key t φ L) fun φ L => key (-t) φ L

/-- A smooth cut-off function. -/
lemma exists_cutoff (u₀ : V3) {r R : ℝ} (hr : 0 < r) (hR : r < R) :
    ∃ χ : V3 → ℝ, ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ Metric.ball u₀ R ∧
      (∀ x, 0 ≤ χ x) ∧ (∀ x, χ x ≤ 1) ∧ ∀ x ∈ Metric.ball u₀ r, χ x = 1 := by
  let χ : ContDiffBump u₀ := ⟨r, (r + R) / 2, hr, by linarith⟩
  refine ⟨χ, χ.contDiff, χ.hasCompactSupport, ?_, fun x => χ.nonneg, fun x => χ.le_one,
    fun x hx => χ.one_of_mem_closedBall (Metric.ball_subset_closedBall hx)⟩
  rw [χ.tsupport_eq]
  exact Metric.closedBall_subset_ball (show (r + R) / 2 < R by linarith)

/-- A positive density extended from a ball to `ℝ³`. -/
lemma exists_weight {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R)) (hq0 : ∀ u ∈ Metric.ball u₀ R, 0 < q u) :
    ∃ w : V3 → ℝ, ContDiff ℝ 1 w ∧ (∀ x, 0 < w x) ∧ ∀ x ∈ Metric.ball u₀ (R / 4), w x = q x := by
  obtain ⟨ψ, hψ', -, hψs, ψ0, ψ1, ψ2⟩ := exists_cutoff u₀ (show 0 < R / 4 by linarith)
    (show R / 4 < R by linarith)
  have hψ : ContDiff ℝ 1 ψ := hψ'.of_le (one_le_two.trans two_le_infty)
  refine ⟨fun x => ψ x • q x + (1 - ψ x), (contDiff_cutoff hψ Metric.isOpen_ball hψs hq).add
    (contDiff_const.sub hψ), fun x => ?_, fun x hx => ?_⟩
  · change 0 < ψ x * q x + (1 - ψ x)
    by_cases hx : x ∈ Metric.ball u₀ R
    · have h1 := hq0 x hx
      rcases (ψ1 x).lt_or_eq with h | h
      · have := mul_nonneg (ψ0 x) h1.le
        linarith
      · rw [h]; linarith
    · rw [image_eq_zero_of_notMem_tsupport fun h => hx (hψs h)]; norm_num
  · simp only [ψ2 x hx, one_smul, sub_self, add_zero]

/-- The field `q X = curl a` extended from a ball to a field on `ℝ³` without divergence. -/
lemma exists_field {X a : V3 → V3} {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hX : ContDiffOn ℝ 1 X (Metric.ball u₀ R)) (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R))
    (ha : ContDiffOn ℝ 1 a (Metric.ball u₀ R))
    (hcurl : ∀ u ∈ Metric.ball u₀ R, curlE a u = q u • X u) :
    ∃ V : V3 → V3, ContDiff ℝ 1 V ∧ HasCompactSupport V ∧ (∀ x, divE V x = 0) ∧
      ∀ x ∈ Metric.ball u₀ (R / 4), V x = q x • X x := by
  obtain ⟨χ, hχ, hχc, hχs, -, -, χ1⟩ := exists_cutoff u₀ (show 0 < R / 4 by linarith)
    (show R / 4 < R by linarith)
  have hc : ContDiffOn ℝ 1 (curlE a) (Metric.ball u₀ R) := (hq.smul hX).congr hcurl
  have hA := contDiff_cutoff (hχ.of_le (one_le_two.trans two_le_infty)) Metric.isOpen_ball hχs ha
  have hV := contDiff_curlE_cutoff hχ Metric.isOpen_ball hχs ha hc
  refine ⟨_, hV, HasCompactSupport.intro hχc fun x hx => ?_, divE_curlE hA hV, fun x hx => ?_⟩
  · have h1 : (fun x => χ x • a x) =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds hx] with y hy
      rw [image_eq_zero_of_notMem_tsupport hy, zero_smul]
    rw [curlE_congr h1]
    ext i
    fin_cases i <;> simp [curlE, pd]
  · have h1 : (fun x => χ x • a x) =ᶠ[𝓝 x] a := by
      filter_upwards [Metric.isOpen_ball.mem_nhds hx] with y hy
      rw [χ1 y hy, one_smul]
    exact (curlE_congr h1).trans (hcurl x (Metric.ball_subset_ball (by linarith) hx))

/-- The case of a positive density. -/
lemma exists_local_flow_of_pos {X a : V3 → V3} {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hX : ContDiffOn ℝ 1 X (Metric.ball u₀ R)) (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R))
    (hq0 : ∀ u ∈ Metric.ball u₀ R, 0 < q u) (ha : ContDiffOn ℝ 1 a (Metric.ball u₀ R))
    (hcurl : ∀ u ∈ Metric.ball u₀ R, curlE a u = q u • X u) :
    ∃ r Y K Ξ G w, 0 < r ∧ r < R ∧ IsLocalFlow X q u₀ r Y K Ξ G w := by
  obtain ⟨w, hwc, hw0, hw1⟩ := exists_weight hR hq hq0
  obtain ⟨V, hV, hVs, hdiv, hV1⟩ := exists_field hR hX hq ha hcurl
  have hwY : (fun x => w x • (w x)⁻¹ • V x) = V := funext fun x => by
    rw [smul_smul, mul_inv_cancel₀ (hw0 x).ne', one_smul]
  have hY : ContDiff ℝ 1 fun x => (w x)⁻¹ • V x := (hwc.inv fun x => (hw0 x).ne').smul hV
  have hYs : HasCompactSupport fun x => (w x)⁻¹ • V x :=
    HasCompactSupport.intro hVs fun x hx => by
      rw [image_eq_zero_of_notMem_tsupport hx, smul_zero]
  obtain ⟨K, hK⟩ := hY.lipschitzWith_of_hasCompactSupport hYs le_rfl
  obtain ⟨Ξ, hΞ⟩ := hYs.exists_bound_of_continuous hY.continuous
  obtain ⟨G, h0, hd⟩ := exists_flow hK hΞ
  have hin : Metric.ball u₀ (R / 4) ⊆ Metric.ball u₀ R := Metric.ball_subset_ball (by linarith)
  refine ⟨R / 4, _, K, Ξ, G, w, by linarith, by linarith,
    { lipschitz := hK
      bound := hΞ
      eqOn := fun x hx => ?_
      zero := h0
      deriv := hd
      continuous := hwc.continuous
      density := fun x hx => ?_
      pres := pres_of_weight hK hYs hwc.continuous (fun x => (hw0 x).le) (by rw [hwY]; exact hV)
        (by rw [hwY]; exact hdiv) h0 hd }⟩
  · simp only [hV1 x hx, hw1 x hx, smul_smul, inv_mul_cancel₀ (hq0 x (hin hx)).ne', one_smul]
  · simp only [hw1 x hx, abs_of_pos (hq0 x (hin hx))]

/-- **Liouville's theorem near a point.** -/
theorem exists_local_flow {X a : V3 → V3} {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hX : ContDiffOn ℝ 1 X (Metric.ball u₀ R)) (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R))
    (hq0 : ∀ u ∈ Metric.ball u₀ R, q u ≠ 0) (ha : ContDiffOn ℝ 1 a (Metric.ball u₀ R))
    (hcurl : ∀ u ∈ Metric.ball u₀ R, curlE a u = q u • X u) :
    ∃ r Y K Ξ G w, 0 < r ∧ r < R ∧ IsLocalFlow X q u₀ r Y K Ξ G w := by
  have hc : IsPreconnected (Metric.ball u₀ R) := (convex_ball u₀ R).isPreconnected
  have hsign : (∀ u ∈ Metric.ball u₀ R, 0 < q u) ∨ ∀ u ∈ Metric.ball u₀ R, q u < 0 := by
    by_contra h
    push_neg at h
    obtain ⟨⟨u, hu, h1⟩, v, hv, h2⟩ := h
    obtain ⟨z, hz, h3⟩ := hc.intermediate_value hu hv hq.continuousOn ⟨h1, h2⟩
    exact hq0 z hz h3
  rcases hsign with h | h
  · exact exists_local_flow_of_pos hR hX hq h ha hcurl
  · obtain ⟨r, Y, K, Ξ, G, w, h1, h2, h3⟩ := exists_local_flow_of_pos (q := fun u => -q u)
      (a := fun u => -a u) hR hX hq.neg (fun u hu => neg_pos.2 (h u hu)) ha.neg fun u hu => by
        have : curlE (fun u => -a u) u = -curlE a u := by
          have e : ∀ j k, pd (fun u => -a u) j k u = -pd a j k u := fun j k => by
            simp only [pd]
            rw [show (fun u => -a u) = -a from rfl, fderiv_neg]
            simp
          ext i
          fin_cases i <;> simp [curlE, e] <;> ring
        rw [this, hcurl u hu, neg_smul]
    exact ⟨r, Y, K, Ξ, G, w, h1, h2, h3.lipschitz, h3.bound, h3.eqOn, h3.zero, h3.deriv,
      h3.continuous, fun x hx => (h3.density hx).trans (abs_neg _), h3.pres⟩

end MathlibExt.KhesinClosed
