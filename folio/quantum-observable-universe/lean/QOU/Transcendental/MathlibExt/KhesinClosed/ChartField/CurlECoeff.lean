import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.ContDiffOnCoeffVec

/-!
# The field of a potential, in a chart: `curlE_coeff`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 curlE_coeff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- `curl a = q X`, for the potential `a` in the chart. -/
lemma curlE_coeff {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M} (h : IsPotential μ ξ α)
    {x₀ : M} {u : E3} (hu : (extChartAt I x₀).target ∈ 𝓝 u) :
    curlE (coeffVec α x₀) u = density μ x₀ u • coord ξ x₀ u := by
  have hut := mem_of_mem_nhds hu
  have hr : range I ∈ 𝓝 u := mem_of_superset hu (extChartAt_target_subset_range x₀)
  have hd : DifferentiableAt ℝ (coeffVec α x₀) u :=
    ((contDiffOn_coeffVec h.1 x₀).contDiffAt hu).differentiableAt one_ne_zero
  have hp : ∀ j k, pd (coeffVec α x₀) j k u =
      fderivWithin ℝ (coeff1 α x₀ (ee k)) (range I) u (ee j) := by
    intro j k
    rw [fderivWithin_of_mem_nhds hr, pd, ← fderiv_coord hd k]
    simp only [coeffVec_apply]
  have key : ∀ j k, pd (coeffVec α x₀) j k u - pd (coeffVec α x₀) k j u =
      μ ((extChartAt I x₀).symm u) ![ξ _, chartVec x₀ u (ee j), chartVec x₀ u (ee k)] := by
    intro j k
    rw [h.2 x₀ u hut, dCoeff, hp, hp]
  set b : Fin 3 → TangentSpace I ((extChartAt I x₀).symm u) := fun i => chartVec x₀ u (ee i)
  have ex : ∀ (c : Fin 3 → ℝ) (v w : TangentSpace I ((extChartAt I x₀).symm u)),
      μ ((extChartAt I x₀).symm u) ![c 0 • b 0 + c 1 • b 1 + c 2 • b 2, v, w] =
        c 0 * μ _ ![b 0, v, w] + c 1 * μ _ ![b 1, v, w] + c 2 * μ _ ![b 2, v, w] := by
    intro c v w
    have e : ∀ z, ![z, v, w] = Function.update ![b 0, v, w] 0 z := fun z => by
      ext i; fin_cases i <;> simp <;> rfl
    rw [e, (μ _).map_update_add, (μ _).map_update_add, (μ _).map_update_smul,
      (μ _).map_update_smul, (μ _).map_update_smul, ← e, ← e, ← e]
    simp only [smul_eq_mul]
  have z : ∀ (v : Fin 3 → TangentSpace I ((extChartAt I x₀).symm u)) (i j : Fin 3), v i = v j →
      i ≠ j → μ ((extChartAt I x₀).symm u) v = 0 := fun v i j h1 h2 =>
    (μ _).map_eq_zero_of_eq v h1 h2
  have q0 : μ ((extChartAt I x₀).symm u) ![b 0, b 1, b 2] = density μ x₀ u := rfl
  have q1 : μ ((extChartAt I x₀).symm u) ![b 1, b 2, b 0] = density μ x₀ u := by
    have h1 := (μ ((extChartAt I x₀).symm u)).map_swap ![b 1, b 2, b 0]
      (show (0 : Fin 3) ≠ 2 by decide)
    have h2 := (μ ((extChartAt I x₀).symm u)).map_swap ![b 0, b 2, b 1]
      (show (1 : Fin 3) ≠ 2 by decide)
    have e1 : (![b 1, b 2, b 0] : Fin 3 → _) ∘ Equiv.swap (0 : Fin 3) 2 = ![b 0, b 2, b 1] := by
      ext i; fin_cases i <;> rfl
    have e2 : (![b 0, b 2, b 1] : Fin 3 → _) ∘ Equiv.swap (1 : Fin 3) 2 = ![b 0, b 1, b 2] := by
      ext i; fin_cases i <;> rfl
    rw [e1] at h1
    rw [e2, h1, neg_neg] at h2
    exact h2.symm.trans q0
  have q2 : μ ((extChartAt I x₀).symm u) ![b 2, b 0, b 1] = density μ x₀ u := by
    have h1 := (μ ((extChartAt I x₀).symm u)).map_swap ![b 2, b 0, b 1]
      (show (0 : Fin 3) ≠ 2 by decide)
    have h2 := (μ ((extChartAt I x₀).symm u)).map_swap ![b 1, b 0, b 2]
      (show (0 : Fin 3) ≠ 1 by decide)
    have e1 : (![b 2, b 0, b 1] : Fin 3 → _) ∘ Equiv.swap (0 : Fin 3) 2 = ![b 1, b 0, b 2] := by
      ext i; fin_cases i <;> rfl
    have e2 : (![b 1, b 0, b 2] : Fin 3 → _) ∘ Equiv.swap (0 : Fin 3) 1 = ![b 0, b 1, b 2] := by
      ext i; fin_cases i <;> rfl
    rw [e1] at h1
    rw [e2, h1, neg_neg] at h2
    exact h2.symm.trans q0
  have hξ := field_eq ξ hut
  ext i
  fin_cases i
  · change pd _ 1 2 u - pd _ 2 1 u = density μ x₀ u * coord ξ x₀ u 0
    rw [key, hξ]
    refine (ex (coord ξ x₀ u) (b 1) (b 2)).trans ?_
    rw [q0, z ![b 1, b 1, b 2] 0 1 rfl (by decide), z ![b 2, b 1, b 2] 0 2 rfl (by decide)]
    ring
  · change pd _ 2 0 u - pd _ 0 2 u = density μ x₀ u * coord ξ x₀ u 1
    rw [key, hξ]
    refine (ex (coord ξ x₀ u) (b 2) (b 0)).trans ?_
    rw [q1, z ![b 0, b 2, b 0] 0 2 rfl (by decide), z ![b 2, b 2, b 0] 0 1 rfl (by decide)]
    ring
  · change pd _ 0 1 u - pd _ 1 0 u = density μ x₀ u * coord ξ x₀ u 2
    rw [key, hξ]
    refine (ex (coord ξ x₀ u) (b 0) (b 1)).trans ?_
    rw [q2, z ![b 0, b 0, b 1] 0 1 rfl (by decide), z ![b 1, b 0, b 1] 0 2 rfl (by decide)]
    ring

end

end MathlibExt.KhesinClosed
