import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.CurlECongr

/-!
# Liouville's theorem near a point: `contDiff_curlE_cutoff`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 contDiff_curlE_cutoff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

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
    · have h1 := (ha.contDiffAt (hW.mem_nhds hx)).differentiableAt one_ne_zero
      have h2 := (hχ1.differentiable one_ne_zero) x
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

end MathlibExt.KhesinClosed
