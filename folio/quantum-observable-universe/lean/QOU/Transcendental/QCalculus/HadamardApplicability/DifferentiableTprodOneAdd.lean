import QOU.Transcendental.QCalculus.HadamardApplicability.DenFactorEqZeroShift

/-!
# `HadamardApplicability`, step 3 of 5: `differentiable_tprod_one_add`

Split from `QOU.Transcendental.QCalculus.HadamardApplicability` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HadamardApplicability.lean`.

Archimedean step: T2 differentiable_tprod_one_add
-/

namespace QOU.Mathlib.HadamardApplicability

open Complex QOU.MathlibExt.PhiBProd

/-- **If every `f n` is entire and the family is dominated by a summable
sequence on every ball, then `z ↦ ∏' n, (1 + f n z)` is entire.**

The general fact behind the repair. Mathlib supplies locally uniform
multipliability from a summable dominant
(`Summable.hasProdLocallyUniformlyOn_nat_one_add`) and holomorphy of locally
uniform limits (`TendstoLocallyUniformlyOn.differentiableOn`); this stitches
them and passes from "on every ball" to entire, differentiability being local. -/
theorem differentiable_tprod_one_add {f : ℕ → ℂ → ℂ}
    (hf : ∀ n, Differentiable ℂ (f n))
    (hdom : ∀ R : ℝ, 0 < R → ∃ u : ℕ → ℝ, Summable u ∧
        ∀ᶠ n in Filter.atTop, ∀ z ∈ Metric.ball (0 : ℂ) R, ‖f n z‖ ≤ u n) :
    Differentiable ℂ (fun z => ∏' n, (1 + f n z)) := by
  intro z
  have hR : (0 : ℝ) < ‖z‖ + 1 := by positivity
  obtain ⟨u, hu, hdomR⟩ := hdom (‖z‖ + 1) hR
  have hopen : IsOpen (Metric.ball (0 : ℂ) (‖z‖ + 1)) := Metric.isOpen_ball
  have hprod := Summable.hasProdLocallyUniformlyOn_nat_one_add hopen hu hdomR
    (fun n => (hf n).continuous.continuousOn)
  have hdiff : DifferentiableOn ℂ (fun x => ∏' i, (1 + f i x))
      (Metric.ball (0 : ℂ) (‖z‖ + 1)) := by
    refine hprod.tendstoLocallyUniformlyOn_finsetRange.differentiableOn ?_ hopen
    filter_upwards with N
    have h1 : DifferentiableOn ℂ (∏ i ∈ Finset.range N, ((fun _ => (1 : ℂ)) + f i))
        (Metric.ball (0 : ℂ) (‖z‖ + 1)) :=
      DifferentiableOn.finset_prod
        (fun i _ => ((differentiable_const (1 : ℂ)).add (hf i)).differentiableOn)
    have h2 : (∏ i ∈ Finset.range N, ((fun _ => (1 : ℂ)) + f i))
        = fun b => ∏ i ∈ Finset.range N, (1 + f i b) := by
      funext b; simp [Finset.prod_apply]
    rwa [h2] at h1
  refine hdiff.differentiableAt (hopen.mem_nhds ?_)
  simp only [Metric.mem_ball, dist_zero_right]
  linarith

end QOU.Mathlib.HadamardApplicability
