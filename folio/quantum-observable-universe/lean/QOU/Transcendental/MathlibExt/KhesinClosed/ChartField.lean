import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow
import QOU.Transcendental.MathlibExt.KhesinCorrected
import Mathlib.Geometry.Manifold.MFDeriv.Atlas

/-!
# The field of a potential, in a chart

In a chart of a `3`-manifold with volume form `μ`, let `X` be the coordinates of the field `ξ`, `q`
the density of `μ`, and `a` the coefficients of a potential `α` of `ξ`. Then `curl a = q X`
(`curlE_coeff`), and `q` has no zeros (`density_ne_zero`). So near each interior point the field has
a local flow that preserves the density `|q|` (`exists_chart_flow`).

Archimedean step: T2 `exists_chart_flow`
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The density of `μ` in the chart at `x₀`. -/
def density (μ : ThreeForm I M) (x₀ : M) : E3 → ℝ := coeff3 μ x₀ (ee 0) (ee 1) (ee 2)

/-- The coefficients of the one-form `α` in the chart at `x₀`. -/
def coeffVec (α : OneForm I M) (x₀ : M) (u : E3) : E3 :=
  !₂[coeff1 α x₀ (ee 0) u, coeff1 α x₀ (ee 1) u, coeff1 α x₀ (ee 2) u]

omit [IsManifold I ∞ M] in
lemma coeffVec_apply (α : OneForm I M) (x₀ : M) (u : E3) (k : Fin 3) :
    coeffVec α x₀ u k = coeff1 α x₀ (ee k) u := by
  fin_cases k <;> rfl

omit [IsManifold I ∞ M] in
lemma chartVec_add (x₀ : M) (u v w : E3) :
    chartVec (I := I) x₀ u (v + w) = chartVec x₀ u v + chartVec x₀ u w := map_add _ _ _

omit [IsManifold I ∞ M] in
lemma chartVec_smul (x₀ : M) (u v : E3) (c : ℝ) :
    chartVec (I := I) x₀ u (c • v) = c • chartVec x₀ u v := map_smul _ _ _

/-- A tangent vector is given by its coordinates. -/
lemma chartVec_mfderiv {x₀ : M} {u : E3} (hu : u ∈ (extChartAt I x₀).target)
    (v : TangentSpace I ((extChartAt I x₀).symm u)) :
    chartVec x₀ u (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) v) = v := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  exact congrArg (fun T => T v) (mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt hu)

lemma field_eq (ξ : Field I M) {x₀ : M} {u : E3} (hu : u ∈ (extChartAt I x₀).target) :
    ξ ((extChartAt I x₀).symm u) = coord ξ x₀ u 0 • chartVec x₀ u (ee 0) +
      coord ξ x₀ u 1 • chartVec x₀ u (ee 1) + coord ξ x₀ u 2 • chartVec x₀ u (ee 2) := by
  rw [← chartVec_smul, ← chartVec_smul, ← chartVec_smul, ← chartVec_add, ← chartVec_add]
  have h := eq_sum_ee (coord ξ x₀ u)
  rw [Fin.sum_univ_three] at h
  rw [← h]
  exact (chartVec_mfderiv hu _).symm

/-- The density of a volume form has no zeros. -/
lemma density_ne_zero {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {x₀ : M} {u : E3}
    (hu : u ∈ (extChartAt I x₀).target) : density μ x₀ u ≠ 0 := by
  intro h0
  refine hμ.ne_zero ((extChartAt I x₀).symm u) ?_
  let L : E3 →L[ℝ] TangentSpace I ((extChartAt I x₀).symm u) :=
    mfderivWithin 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u
  have h1 : ((μ ((extChartAt I x₀).symm u)).compContinuousLinearMap L).toAlternatingMap = 0 := by
    refine Module.Basis.ext_alternating (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis fun v hv => ?_
    have hb : Function.Bijective v := Finite.injective_iff_bijective.1 hv
    let σ : Equiv.Perm (Fin 3) := Equiv.ofBijective v hb
    have e : (fun i => (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis (v i)) =
        (fun i => (ee i : E3)) ∘ σ := by
      funext i
      simp [σ]
    rw [e, AlternatingMap.map_perm]
    have h2 : ((μ ((extChartAt I x₀).symm u)).compContinuousLinearMap L).toAlternatingMap
        (fun i => (ee i : E3)) = density μ x₀ u := by
      change μ _ (fun i => L (ee i)) = μ _ _
      congr 1
      funext i
      fin_cases i <;> rfl
    rw [h2, h0, smul_zero]
    rfl
  ext v
  have h3 := congrArg (fun f => f fun i =>
    mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (v i)) h1
  have h4 : (fun i => L (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (v i))) =
      v := funext fun i => chartVec_mfderiv hu (v i)
  change μ _ (fun i => L (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (v i)))
    = 0 at h3
  rw [h4] at h3
  exact h3

omit [IsManifold I ∞ M] in
lemma contDiffOn_coeffVec {α : OneForm I M} (hα : SmoothOne α) (x₀ : M) :
    ContDiffOn ℝ 1 (coeffVec α x₀) (extChartAt I x₀).target := by
  refine (contDiffOn_piLp 2).2 fun k => ?_
  exact (hα x₀ (ee k)).congr fun u _ => coeffVec_apply α x₀ u k

/-- `curl a = q X`, for the potential `a` in the chart. -/
lemma curlE_coeff {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M} (h : IsPotential μ ξ α)
    {x₀ : M} {u : E3} (hu : (extChartAt I x₀).target ∈ 𝓝 u) :
    curlE (coeffVec α x₀) u = density μ x₀ u • coord ξ x₀ u := by
  have hut := mem_of_mem_nhds hu
  have hr : range I ∈ 𝓝 u := mem_of_superset hu (extChartAt_target_subset_range x₀)
  have hd : DifferentiableAt ℝ (coeffVec α x₀) u :=
    ((contDiffOn_coeffVec h.1 x₀).contDiffAt hu).differentiableAt le_rfl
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
      ext i; fin_cases i <;> simp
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

omit [IsManifold I ∞ M] in
/-- The target of a chart is a neighbourhood of the image of an interior point. -/
lemma target_mem_nhds {x₀ : M} (h : extChartAt I x₀ x₀ ∈ interior (range I)) :
    (extChartAt I x₀).target ∈ 𝓝 (extChartAt I x₀ x₀) := by
  have := extChartAt_target_mem_nhdsWithin (I := I) x₀
  rwa [nhdsWithin_eq_nhds.2 (mem_interior_iff_mem_nhds.1 h)] at this

/-- **A local flow in the chart**, on a ball inside the target. -/
theorem exists_chart_flow {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {ξ : Field I M}
    (hξ : SmoothField ∞ ξ) {α : OneForm I M} (hα : IsPotential μ ξ α) {x₀ : M}
    (h : extChartAt I x₀ x₀ ∈ interior (range I)) :
    ∃ r Y K Ξ G w, 0 < r ∧ Metric.ball (extChartAt I x₀ x₀) r ⊆ (extChartAt I x₀).target ∧
      IsLocalFlow (coord ξ x₀) (density μ x₀) (extChartAt I x₀ x₀) r Y K Ξ G w := by
  obtain ⟨R, hR, hs⟩ := Metric.mem_nhds_iff.1 (target_mem_nhds h)
  have h1 : (1 : WithTop ℕ∞) ≤ ∞ := one_le_two.trans two_le_infty
  obtain ⟨r, Y, K, Ξ, G, w, hr, hrR, hf⟩ := exists_local_flow hR
    (((hξ x₀).of_le h1).mono hs) (((hμ.smooth x₀ _ _ _).of_le h1).mono hs)
    (fun u hu => density_ne_zero hμ (hs hu)) ((contDiffOn_coeffVec hα.1 x₀).mono hs)
    fun u hu => curlE_coeff hα (mem_of_superset (Metric.isOpen_ball.mem_nhds hu) hs)
  exact ⟨r, Y, K, Ξ, G, w, hr, (Metric.ball_subset_ball hrR.le).trans hs, hf⟩

end

end MathlibExt.KhesinClosed
