import MathlibExt.TemperleyLiebTwoTwoIdempotent
import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoImLi2qC

/-!
# The trace evaluation at the figure-8 row

The quantum trace of the central idempotent `e_(2,2)` of four strands is `2` for every `q`
(`MathlibExt.TLTwoTwo.Rels.trace_idem`). Pairing it with the scalar `q`-dilogarithm
`Li₂^q(z) = Σ_{n ≥ 1} zⁿ / (n [n]_q)` therefore gives `2 Li₂^q(z)`, and at `z = e^{iπ/3}` the
imaginary part tends, as `q → 1`, to `2 Cl₂(π/3)`, the hyperbolic volume of the figure-8 knot.

The two limits it uses are one per module in `FigureEightTraceEvaluation/`; `ImLi2qCConvergesTo` there
gives the `q`-series as a located cut.

Archimedean step: T2 trace_evaluation
-/

namespace QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

open Filter Topology _root_.ClausenFunctionMathlibFiller

/-- `e_(2,2)` at the loop value `q + q⁻¹`. -/
noncomputable def idemAt (q : ℝ) {B : Type*} [Ring B] [Algebra ℝ B] (u₁ u₂ u₃ : B) : B :=
  MathlibExt.TLTwoTwo.idem (q + q⁻¹) ((q + q⁻¹) * ((q + q⁻¹) * (q + q⁻¹) - 1))⁻¹ u₁ u₂ u₃

/-- **The trace evaluation at the figure-8 row.** For `q > 0` let `t q` be a cyclic functional on
an algebra with Temperley–Lieb elements `u₁, u₂, u₃` of loop value `q + q⁻¹`, counting the loops
of `u₁u₃` and `u₁u₃u₂`. Then `t q` takes the value `2` on `e_(2,2)`, and the imaginary part of
the pairing of `e_(2,2)` with `Li₂^q(e^{iπ/3})` tends to `2 Cl₂(π/3)` as `q → 1`. -/
theorem trace_evaluation {A : ℝ → Type*} [∀ q, Ring (A q)] [∀ q, Algebra ℝ (A q)]
    {u₁ u₂ u₃ : ∀ q, A q}
    (h : ∀ q, 0 < q → MathlibExt.TLTwoTwo.Rels (q + q⁻¹) (u₁ q) (u₂ q) (u₃ q))
    (t : ∀ q, A q →ₗ[ℝ] ℝ) (hcyc : ∀ q x y, t q (x * y) = t q (y * x))
    (h₁ : ∀ q, 0 < q → t q (u₁ q * u₃ q) = (q + q⁻¹) * (q + q⁻¹))
    (h₂ : ∀ q, 0 < q → t q (u₁ q * u₃ q * u₂ q) = q + q⁻¹) :
    (∀ q, 0 < q → t q (idemAt q (u₁ q) (u₂ q) (u₃ q)) = 2) ∧
      Tendsto (fun q : ℝ => ((t q (idemAt q (u₁ q) (u₂ q) (u₃ q)) : ℂ) *
          Li2qC q (Complex.exp ((Real.pi / 3 : ℝ) * Complex.I))).im)
        (𝓝 1) (𝓝 (2 * Cl_2 (Real.pi / 3))) := by
  have hgram : ∀ q : ℝ, 0 < q → ((q + q⁻¹) * ((q + q⁻¹) * (q + q⁻¹) - 1))⁻¹ *
      ((q + q⁻¹) * ((q + q⁻¹) * (q + q⁻¹) - 1)) = 1 := fun q hq => by
    have h2 : (q + q⁻¹) * (q + q⁻¹) = q ^ 2 + q⁻¹ ^ 2 + 2 := by field_simp; ring
    have h3 : 0 < (q + q⁻¹) * ((q + q⁻¹) * (q + q⁻¹) - 1) := mul_pos (by positivity) (by
      have h4 : 0 < q ^ 2 + q⁻¹ ^ 2 + 1 := by positivity
      rw [h2]; linear_combination h4)
    exact inv_mul_cancel₀ h3.ne'
  have htr : ∀ q, 0 < q → t q (idemAt q (u₁ q) (u₂ q) (u₃ q)) = 2 := fun q hq =>
    (h q hq).trace_idem (hgram q hq) (t q) (hcyc q) (h₁ q hq) (h₂ q hq)
  refine ⟨htr, ((tendsto_im_Li2qC (Real.pi / 3)).const_mul 2).congr' ?_⟩
  filter_upwards [lt_mem_nhds (show (0 : ℝ) < 1 by norm_num)] with q hq
  rw [htr q hq, Complex.im_ofReal_mul]

end QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

