import QOU.Transcendental.MassTheory.FormCMellinOrder.DeltaB3EqPlaneLinear
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# Form C's two-loop slot as the thermal sum of a Dirac zero-mode line

Bean `qou-amvo`. Audit `docs/audits/2026-12-13-formc-two-loop-coefficient.md`. Owner card tap
2026-12-13 12:48Z: *"Massless Bose line, E = |p|"*. Owner, 12:50Z: *"why we need dispersion? we are
essentially in a QOU modified pilot wave theory... photon is the tangent of the wave"*.

The linear dispersion is **not assumed** here. It is derived from the zero-mode condition of the
corpus Dirac operator `D_∇ = q⁻¹ ∇_H + 1 · ∇_V` (`QOU.Core.DiracHorizontalVerticalWeights`,
horizontal weight `w = q⁻¹`, Reeb weight `1`). A mode `e^{i k·x} e^{−E τ}` in Reeb (thermal) time
`τ` lies in the kernel of `D²` exactly when `E² = w²|k|²`. A mode that decays in thermal time has
`E ≥ 0`, so `E = w|k|` (`energy_eq`): the dispersion is first order **because `D` is first order**.
This is the "tangent of the wave": the massless line is the characteristic direction of `D`.

The weight `w` then drops out. Integrating with the plane's own invariant measure `w² d²k` (the
volume of the dual metric in which `|k|_D = w|k|`), the KMS-shifted Bose sum is `2π · Δ_{B₃}(q)` for
every `w > 0` (`deltaB3_eq_diracLine`). So `δ = ζ(3) − Li₃(q⁻²)` is derived from the class fields
(`delta_eq_deltaB3`), with no normalisation chosen.

`DiracZeroModeLine` is inhabited at the corpus weight `w = q⁻¹` and `δ = Δ_{B₃}`
(`diracZeroModeLine_corpus`), so its fields are consistent. What it does not supply is the physical
identification of Form C's two-loop slot with this line's sum (the `H-rate` / `H-fact` side). That
is the remaining premise, so `c₂` stays conditional (`bringSchwinger_iff_formCPinned`). No measured
value enters.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

open Real MeasureTheory
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear deltaB3_eq_plane_linear)

/-- The KMS-shifted Bose sum of one line on the plane with energy `energy`, integrated with the
measure `w² d²k`, at Reeb gap `2 log q`. -/
noncomputable def lineSum (q w : ℝ) (energy : ℝ × ℝ → ℝ) : ℝ :=
  ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * (w ^ 2 * ∫ p : ℝ × ℝ,
      (exp (-(((n + 1 : ℕ) : ℝ) * energy p)) -
        exp (-(((n + 1 : ℕ) : ℝ) * (energy p + 2 * Real.log q)))))

/-- **Premise.** Form C's two-loop slot `delta` is the thermal Bose sum of one line whose plane
modes are zero modes of the Dirac operator with horizontal weight `w`, decaying in Reeb time. -/
class DiracZeroModeLine (q delta w : ℝ) (energy : ℝ × ℝ → ℝ) : Prop where
  q_pos : 0 < q
  w_pos : 0 < w
  /-- Zero mode of `D²`: decay rate `E ≥ 0` with `E² = w²|k|²`. -/
  zero_mode : ∀ p, 0 ≤ energy p ∧ energy p ^ 2 = w ^ 2 * planeNorm p ^ 2
  /-- The slot is the line's Bose sum, divided by the plane's `2π`. -/
  slot_eq : delta = (2 * π)⁻¹ * lineSum q w energy

/-- **Dispersion from the zero-mode condition.** `E = w|k|`: first order. -/
theorem energy_eq_of_zero_mode {w E k : ℝ} (hw : 0 ≤ w) (hk : 0 ≤ k) (hE : 0 ≤ E)
    (h : E ^ 2 = w ^ 2 * k ^ 2) : E = w * k := by
  have : E ^ 2 = (w * k) ^ 2 := by rw [h]; ring
  exact (pow_left_inj₀ hE (mul_nonneg hw hk) two_ne_zero).mp this

theorem planeNorm_nonneg (p : ℝ × ℝ) : 0 ≤ planeNorm p := Real.sqrt_nonneg _

theorem energy_eq {q delta w : ℝ} {energy : ℝ × ℝ → ℝ} [h : DiracZeroModeLine q delta w energy]
    (p : ℝ × ℝ) : energy p = w * planeNorm p :=
  energy_eq_of_zero_mode h.w_pos.le (planeNorm_nonneg p) (h.zero_mode p).1 (h.zero_mode p).2

/-- **One Bose term, weighted plane.** For `N, w > 0`,
`(1/N) w² ∫ (e^{−N w|p|} − e^{−N(w|p| + x)}) = 2π (1 − e^{−Nx}) / N³`, independent of `w`. -/
theorem bosePlane_weighted_term {N w : ℝ} (hN : 0 < N) (hw : 0 < w) (x : ℝ) :
    (1 / N) * (w ^ 2 * ∫ p : ℝ × ℝ,
        (exp (-(N * (w * planeNorm p))) - exp (-(N * (w * planeNorm p + x))))) =
      2 * π * (1 - exp (-(N * x))) / N ^ 3 := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(N * (w * planeNorm p))) - exp (-(N * (w * planeNorm p + x))) =
      (1 - exp (-(N * x))) * exp (-((N * w) * planeNorm p)) := by
    intro p
    rw [show -(N * (w * planeNorm p + x)) = -((N * w) * planeNorm p) + -(N * x) by ring,
      Real.exp_add, show -(N * (w * planeNorm p)) = -((N * w) * planeNorm p) by ring]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, plane_linear (mul_pos hN hw)]
  field_simp

/-- **The line's sum is `2π Δ_{B₃}` for every weight.** -/
theorem deltaB3_eq_diracLine {q w : ℝ} (hq : 0 < q) (hw : 0 < w) :
    lineSum q w (fun p => w * planeNorm p) = 2 * π * deltaB3 q := by
  rw [← deltaB3_eq_plane_linear hq]
  unfold lineSum
  congr 1
  funext n
  have hN : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := by positivity
  rw [bosePlane_weighted_term hN hw, FormCMellinOrder.bosePlane_linear_term hN]

/-- **The slot is `Δ_{B₃}`.** Derived from the class fields. -/
theorem delta_eq_deltaB3 {q delta w : ℝ} {energy : ℝ × ℝ → ℝ}
    [h : DiracZeroModeLine q delta w energy] : delta = deltaB3 q := by
  have he : energy = fun p => w * planeNorm p := funext (energy_eq (q := q) (delta := delta))
  rw [h.slot_eq, he, deltaB3_eq_diracLine h.q_pos h.w_pos]
  field_simp

/-- **Consistency.** The class is inhabited at the corpus Dirac weight `w = q⁻¹`, with
`δ = Δ_{B₃}(q)` and `E = q⁻¹|k|`. -/
theorem diracZeroModeLine_corpus {q : ℝ} (hq : 0 < q) :
    DiracZeroModeLine q (deltaB3 q) q⁻¹ (fun p => q⁻¹ * planeNorm p) where
  q_pos := hq
  w_pos := inv_pos.mpr hq
  zero_mode p := ⟨mul_nonneg (inv_pos.mpr hq).le (planeNorm_nonneg p), by ring⟩
  slot_eq := by
    rw [deltaB3_eq_diracLine hq (inv_pos.mpr hq)]
    field_simp

/-- **Form C at the derived slot.** Under the premise, the Bring–Schwinger two-loop class at
`δ` is exactly `FormCPinned q α`. -/
theorem bringSchwinger_iff_formCPinned {q delta w α : ℝ} {energy : ℝ × ℝ → ℝ}
    [DiracZeroModeLine q delta w energy] :
    AlphaEmTwoLoopBlochSchwinger.AlphaEmTwoLoopBlochSchwingerClass q delta α ↔
      QOU.Archimedean.AlphaEmFormCConditionalContent.FormCPinned q α := by
  rw [delta_eq_deltaB3 (q := q) (delta := delta) (w := w) (energy := energy)]
  rfl

end FormCMasslessBoseLine
end QOU.Archimedean
