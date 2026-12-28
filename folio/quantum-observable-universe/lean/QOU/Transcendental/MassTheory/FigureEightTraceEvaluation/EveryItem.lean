import BraidKnotOctonion.FigureEightRowTrace
import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoImLi2qC
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolumeProved

/-!
# The trace evaluation at the figure-eight row, every item

`V = ℂ²`, `q > 0` is real, `δ = q + q⁻¹`, and `TL_4(δ)` acts on `V^{⊗4}` with the quantum trace `tr_q`. The span of the diagrams
without through strands is a two-sided ideal, `e = e_(2,2)` is its unit and is central, and `tr_q(e) = 2`. Paired with the scalar
`Li₂^q(e^{iπ/3})` the trace has the imaginary part `2 Cl₂(π/3)` in the limit `q → 1`, and this is the volume of `ℍ³` modulo
Riley's group of the figure-eight knot.

Archimedean step: T2 figure_eight_row_every_item
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

open Filter Topology _root_.ClausenFunctionMathlibFiller QOU.BraidKnot.FigureEightRow
open QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.KnotComplementVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.IwahoriHecke.TensorMarkovModel QOU.IwahoriHecke.TensorTemperleyLieb
open QOU.Archimedean.IdealPoincareGlobalStep QOU.Transcendental.MassTheory.SymQIntReciprocalBound

/-- The quantum trace at a real number `q > 0`. -/
noncomputable abbrev qTrAt (q : Set.Ioi (0 : ℝ)) := qTr (q := ((q : ℝ) : ℂ)) (Complex.ofReal_ne_zero.mpr (ne_of_gt q.2)).isUnit

/-- **The figure-eight row, every item.** For real `q > 0` let `δ = q + q⁻¹`.

1. `Li₂^q(z) = Σ_{n ≥ 1} zⁿ / (n [n]_q)` with the symmetric `q`-integers.
2. The four diagrams `c_{ij}` without through strands are a basis of a two-sided ideal of `TL_4(δ)`; `e` is the unit of the ideal,
   and is central.
3. `tr_q(x) = tr(K^{⊗4} x)` on `V^{⊗4}`, where `K^{⊗4} = q⁻⁴ W` and `W` has the weights `1, q²` at each site.
   It is cyclic, a closed loop has the value `δ`, and `tr_q(c_{ij}) = δ^{loops}`.
4. `tr_q(e) = 2` and `tr_q(e · Li₂^q(ζ₆)) = 2 Li₂^q(ζ₆)`.
5. `Im tr_q(e · Li₂^q(ζ₆)) → 2 Cl₂(π/3)` as `q → 1`.
6. `2 Cl₂(π/3)` is the volume of `ℍ³` modulo Riley's group of the figure-eight knot. -/
theorem figure_eight_row_every_item :
    (∀ (q : ℝ) (z : ℂ), Li2qC q z = ∑' n : ℕ, z ^ (n + 1) * (((((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹ : ℝ)) : ℂ)) ∧
    (∀ q : ℝ, 0 < q → ∀ n : ℕ, 1 ≤ n → (q - q⁻¹) * symQInt q n = q ^ n - q⁻¹ ^ n) ∧
    (∀ q : Set.Ioi (0 : ℝ),
      let δ : ℂ := ((q : ℝ) : ℂ) + Ring.inverse ((q : ℝ) : ℂ)
      LinearIndependent ℂ (fun p : Fin 2 × Fin 2 => c δ p.1 p.2) ∧
      (∀ x, ∀ y ∈ cell δ, x * y ∈ cell δ ∧ y * x ∈ cell δ) ∧
      (cellIdem δ ∈ cell δ ∧ ∀ y ∈ cell δ, cellIdem δ * y = y ∧ y * cellIdem δ = y) ∧
      (∀ x, x * cellIdem δ = cellIdem δ * x) ∧
      (∀ x, qTrAt q x = Ring.inverse ((q : ℝ) : ℂ) ^ 4 *
        (W ((q : ℝ) : ℂ) 4 * tlRep (Complex.ofReal_ne_zero.mpr (ne_of_gt q.2)).isUnit 3 x).trace) ∧
      (∀ x y, qTrAt q (x * y) = qTrAt q (y * x)) ∧
      qTrAt q 1 = δ ^ 4 ∧
      (∀ i j, qTrAt q (c δ i j) = gram δ i j) ∧
      qTrAt q (cellIdem δ) = 2 ∧
      qTrAt q (cellIdem δ * algebraMap ℂ _ (Li2qC q (Complex.exp ((Real.pi / 3 : ℝ) * Complex.I))))
        = 2 * Li2qC q (Complex.exp ((Real.pi / 3 : ℝ) * Complex.I))) ∧
    Tendsto (fun q : Set.Ioi (0 : ℝ) => (qTrAt q (cellIdem _ *
        algebraMap ℂ _ (Li2qC q (Complex.exp ((Real.pi / 3 : ℝ) * Complex.I))))).im)
      (𝓝 ⟨1, Set.mem_Ioi.mpr one_pos⟩) (𝓝 (2 * Cl_2 (Real.pi / 3))) ∧
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal (2 * Cl_2 (Real.pi / 3)) := by
  have cell : ∀ q : Set.Ioi (0 : ℝ), IsUnit ((((q : ℝ) : ℂ) + Ring.inverse ((q : ℝ) : ℂ)) *
      ((((q : ℝ) : ℂ) + Ring.inverse ((q : ℝ) : ℂ)) * (((q : ℝ) : ℂ) + Ring.inverse ((q : ℝ) : ℂ)) - 1)) := by
    rintro ⟨q, hq⟩
    have hq' : 0 < q := hq
    have h3 : 0 < (q + q⁻¹) * ((q + q⁻¹) * (q + q⁻¹) - 1) := by
      have h1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq'.ne'
      have h2 : (q + q⁻¹) * (q + q⁻¹) - 1 = q ^ 2 + q⁻¹ ^ 2 + 1 := by linear_combination 2 * h1
      rw [h2]; positivity
    rw [Ring.inverse_eq_inv']
    refine IsUnit.mk0 _ ?_
    exact_mod_cast h3.ne'
  have key := fun q : Set.Ioi (0 : ℝ) => cell_two_two_every_item (Complex.ofReal_ne_zero.mpr (ne_of_gt q.2)).isUnit (cell q)
  refine ⟨fun _ _ => rfl, fun q hq n hn => ?_, fun q => ?_, ?_, quotientVolume_figureEight_proved⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    have h1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
    have h2 := geom_sum_mul (q ^ 2) (k + 1)
    have h3 : q ^ k * q⁻¹ ^ k = 1 := by rw [← mul_pow, h1, one_pow]
    rw [symQInt, Nat.add_sub_cancel, div_eq_mul_inv, ← inv_pow]
    have h4 : (q - q⁻¹) = q⁻¹ * (q ^ 2 - 1) := by linear_combination (-q) * h1
    rw [h4]
    have h5 : q⁻¹ * q⁻¹ ^ k * (q ^ 2) ^ (k + 1) = q ^ (k + 1) := by
      calc q⁻¹ * q⁻¹ ^ k * (q ^ 2) ^ (k + 1) = (q * q⁻¹) * (q ^ k * q⁻¹ ^ k) * q ^ (k + 1) := by ring
        _ = _ := by rw [h1, h3]; ring
    linear_combination q⁻¹ * q⁻¹ ^ k * h2 + h5
  · obtain ⟨_, h2, h3, _, h5, h6, h7, h8, h9, h10, h11, h12⟩ := key q
    exact ⟨h10, h2, h3, h5, h6, h7, h8, h9, h11, h12 _⟩
  · have h := ((tendsto_im_Li2qC (Real.pi / 3)).const_mul 2).comp
      (continuous_subtype_val.tendsto (⟨1, Set.mem_Ioi.mpr one_pos⟩ : Set.Ioi (0 : ℝ)))
    refine h.congr fun q => ?_
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _, h12⟩ := key q
    rw [h12]; simp

end QOU.Transcendental.MassTheory.FigureEightTraceEvaluation
