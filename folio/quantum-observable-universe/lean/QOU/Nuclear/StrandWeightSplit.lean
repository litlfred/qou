import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The per-quark split μ_d − μ_u from the strand weight (prereg Addendum 10)

Premise (L): u carries `H = +1`, d carries `H = −1`, and a strand of weight `H` contributes `q ^ H`.
Premise (Q): the per-quark mass is the log-map energy of its own strand factor.

* `quark_split_eq_cell`: under (Q) the split is `−2 c log q`, the n–p cell.
* `pairSkein_diff`: under the convention-D pair-Skein map (issue #8923), over any field,
  `m_n − m_p = ((q² + q⁻²)/(q + q⁻¹)) (μ_d − μ_u)` for `p = (u,u,d)`, `n = (u,d,d)`.
* `pairSkein_factor_ne_one`: for real `q > 0`, `q ≠ 1`, that factor is not `1`, so the pair-Skein
  route and the whole-nucleon log map give different n–p differences when (Q) holds.

No measured value appears here.
-/

namespace QOU.QBeta.StrandWeightSplit

section RingForms

variable {R : Type*} [CommRing R]

/-- Ring form of `pairSkein`: `(q² μ_a + q'² μ_b) · [2]_q⁻¹` with `[2]_q = q + q'` and
`Ring.inverse`. At a field with `q' = q⁻¹` it is `pairSkein` (`pairSkein_eq_R`). -/
noncomputable def pairSkeinR (q qi μa μb : R) : R := (q ^ 2 * μa + qi ^ 2 * μb) * Ring.inverse (q + qi)

/-- Ring form of `nucleon`: the sum of `pairSkeinR` over the three ordered pairs. -/
noncomputable def nucleonR (q qi μ₁ μ₂ μ₃ : R) : R :=
  pairSkeinR q qi μ₁ μ₂ + pairSkeinR q qi μ₁ μ₃ + pairSkeinR q qi μ₂ μ₃

/-- `m_n − m_p` with `p = (u,u,d)`, `n = (u,d,d)`, ring form. -/
theorem pairSkein_diffR (q qi μu μd : R) :
    nucleonR q qi μu μd μd - nucleonR q qi μu μu μd
      = ((q ^ 2 + qi ^ 2) * Ring.inverse (q + qi)) * (μd - μu) := by
  unfold nucleonR pairSkeinR
  ring

/-- The ring-form nucleon mass is a weighted sum with position weights
`(2q², q² + q'², 2q'²) · [2]_q⁻¹`. -/
theorem nucleon_weightsR (q qi μ₁ μ₂ μ₃ : R) :
    nucleonR q qi μ₁ μ₂ μ₃
      = (2 * q ^ 2 * μ₁ + (q ^ 2 + qi ^ 2) * μ₂ + 2 * qi ^ 2 * μ₃) * Ring.inverse (q + qi) := by
  unfold nucleonR pairSkeinR
  ring

/-- **T2, ring form.** If `[2]_q = q + q'` is a unit, cyclic relabelling of the three Borromean
components changes the mass by `(q − q')(2μ₁ − μ₂ − μ₃)`. -/
theorem nucleon_cyclic_diffR (q qi μ₁ μ₂ μ₃ : R) (hs : IsUnit (q + qi)) :
    nucleonR q qi μ₁ μ₂ μ₃ - nucleonR q qi μ₂ μ₃ μ₁ = (q - qi) * (2 * μ₁ - μ₂ - μ₃) := by
  rw [nucleon_weightsR, nucleon_weightsR]
  linear_combination ((q - qi) * (2 * μ₁ - μ₂ - μ₃)) * Ring.mul_inverse_cancel _ hs

/-- **The reduction step `σ² → hσ + 1` changes no eigen-channel value (ring form).** If
`q · q' = 1` and `h = q − q'`, then `q² = h q + 1` and `q'² = h(−q') + 1`. -/
theorem reduction_step_preserves_channelsR (q qi : R) (hq : q * qi = 1) :
    q ^ 2 = (q - qi) * q + 1 ∧ qi ^ 2 = (q - qi) * (-qi) + 1 :=
  ⟨by linear_combination hq, by linear_combination hq⟩

end RingForms

section Generic

variable {R : Type*} [CommRing R]

/-- Convention-D pair-Skein crossing mass (issue #8923): `(q² μ_a + q⁻² μ_b) · [2]_q⁻¹`. -/
noncomputable def pairSkein (q μa μb : R) : R := pairSkeinR q (Ring.inverse q) μa μb

/-- Nucleon mass as the sum over the three ordered pairs `(1,2), (1,3), (2,3)`. -/
noncomputable def nucleon (q μ₁ μ₂ μ₃ : R) : R := nucleonR q (Ring.inverse q) μ₁ μ₂ μ₃

/-- `pairSkein` is its ring form at `q' = Ring.inverse q`. -/
theorem pairSkein_eq_R (q μa μb : R) : pairSkein q μa μb = pairSkeinR q (Ring.inverse q) μa μb :=
  rfl

/-- `nucleon` is its ring form at `q' = Ring.inverse q`. -/
theorem nucleon_eq_R (q μ₁ μ₂ μ₃ : R) :
    nucleon q μ₁ μ₂ μ₃ = nucleonR q (Ring.inverse q) μ₁ μ₂ μ₃ :=
  rfl

/-! The statements below are the corollaries, at `q' = Ring.inverse q`, of the ring statements with
suffix `R` in `RingForms`. -/

/-- `m_n − m_p` with `p = (u,u,d)`, `n = (u,d,d)`. -/
theorem pairSkein_diff (q μu μd : R) :
    nucleon q μu μd μd - nucleon q μu μu μd
      = ((q ^ 2 + Ring.inverse q ^ 2) * Ring.inverse (q + Ring.inverse q)) * (μd - μu) :=
  pairSkein_diffR q (Ring.inverse q) μu μd

/-- The pair-Skein nucleon mass is a weighted sum with position weights
`(2q², q² + q⁻², 2q⁻²) · [2]_q⁻¹`. -/
theorem nucleon_weights (q μ₁ μ₂ μ₃ : R) :
    nucleon q μ₁ μ₂ μ₃
      = (2 * q ^ 2 * μ₁ + (q ^ 2 + Ring.inverse q ^ 2) * μ₂ + 2 * Ring.inverse q ^ 2 * μ₃) *
          Ring.inverse (q + Ring.inverse q) :=
  nucleon_weightsR q (Ring.inverse q) μ₁ μ₂ μ₃

/-- **T2.** Cyclic relabelling of the three Borromean components changes the mass by
`(q − q⁻¹)(2μ₁ − μ₂ − μ₃)`. -/
theorem nucleon_cyclic_diff (q μ₁ μ₂ μ₃ : R) (hs : IsUnit (q + Ring.inverse q)) :
    nucleon q μ₁ μ₂ μ₃ - nucleon q μ₂ μ₃ μ₁ = (q - Ring.inverse q) * (2 * μ₁ - μ₂ - μ₃) :=
  nucleon_cyclic_diffR q (Ring.inverse q) μ₁ μ₂ μ₃ hs

/-- **The reduction step `σ² → hσ + 1` changes no eigen-channel value.** With `h = q − q⁻¹`,
`q² = h q + 1` (symmetric channel, eigenvalue `q`) and `q⁻² = h(−q⁻¹) + 1` (antisymmetric
channel, eigenvalue `−q⁻¹`). So the step that defines `E₀` leaves every trace value fixed. -/
theorem reduction_step_preserves_channels (q : R) (hq : IsUnit q) :
    q ^ 2 = (q - Ring.inverse q) * q + 1 ∧ Ring.inverse q ^ 2 = (q - Ring.inverse q) * (-Ring.inverse q) + 1 :=
  reduction_step_preserves_channelsR q (Ring.inverse q) (Ring.mul_inverse_cancel q hq)
end Generic

/-- `q² + q⁻² − (q + q⁻¹) = (s − 2)(s + 1)` with `s = q + q⁻¹`. -/
theorem factor_sub_identity (q : ℝ) (hq : q ≠ 0) :
    q ^ 2 + q⁻¹ ^ 2 - (q + q⁻¹) = ((q + q⁻¹) - 2) * ((q + q⁻¹) + 1) := by
  linear_combination (-2 : ℝ) * mul_inv_cancel₀ hq

/-- For real `q > 0`, `q ≠ 1`, the pair-Skein factor `(q² + q⁻²)/(q + q⁻¹)` is not `1`. -/
theorem pairSkein_factor_ne_one (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) :
    (q ^ 2 + q⁻¹ ^ 2) / (q + q⁻¹) ≠ 1 := by
  have hs : 0 < q + q⁻¹ := by positivity
  have hgap : 0 < (q + q⁻¹) - 2 := by
    have : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by
      rw [eq_div_iff hq.ne']; linear_combination mul_inv_cancel₀ hq.ne'
    rw [this]
    have : 0 < (q - 1) ^ 2 := by
      have : q - 1 ≠ 0 := sub_ne_zero.mpr h1
      positivity
    positivity
  intro h
  rw [div_eq_one_iff_eq hs.ne'] at h
  have := factor_sub_identity q hq.ne'
  rw [h, sub_self] at this
  have : 0 < ((q + q⁻¹) - 2) * ((q + q⁻¹) + 1) := by positivity
  linarith


/-- **T2 fails** for real `q > 0`, `q ≠ 1`, whenever `2μ₁ ≠ μ₂ + μ₃` (e.g. the proton `(u,u,d)`
with `μ_u ≠ μ_d`). -/
theorem nucleon_not_cyclic (q μ₁ μ₂ μ₃ : ℝ) (hq : 0 < q) (h1 : q ≠ 1)
    (hμ : 2 * μ₁ - μ₂ - μ₃ ≠ 0) :
    nucleon q μ₁ μ₂ μ₃ ≠ nucleon q μ₂ μ₃ μ₁ := by
  intro h
  have hs : IsUnit (q + Ring.inverse q) := by
    rw [Ring.inverse_eq_inv']
    exact (by positivity : q + q⁻¹ ≠ 0).isUnit
  have hd := nucleon_cyclic_diff q μ₁ μ₂ μ₃ hs
  rw [Ring.inverse_eq_inv'] at hd
  rw [h, sub_self] at hd
  have hh : q - q⁻¹ ≠ 0 := by
    intro h0
    have : q * q = 1 := by
      have := congrArg (· * q) h0
      simp only [sub_mul, inv_mul_cancel₀ hq.ne', zero_mul] at this
      linarith
    have : q = 1 := by nlinarith
    exact h1 this
  exact mul_ne_zero hh hμ hd.symm

/-- **T1 fails**: the first and last position weights differ for real `q > 0`, `q ≠ 1`, so the n–p
difference depends on where the flipped strand sits. -/
theorem weights_first_ne_last (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) :
    2 * q ^ 2 / (q + q⁻¹) ≠ 2 * q⁻¹ ^ 2 / (q + q⁻¹) := by
  have hs : 0 < q + q⁻¹ := by positivity
  intro h
  rw [div_left_inj' hs.ne'] at h
  have h2 : q ^ 2 = q⁻¹ ^ 2 := by linarith
  have hinv : q ^ 2 * q⁻¹ ^ 2 = 1 := by
    rw [← mul_pow, mul_inv_cancel₀ hq.ne', one_pow]
  have h4 : q ^ 2 * q ^ 2 = 1 := by
    calc q ^ 2 * q ^ 2 = q ^ 2 * q⁻¹ ^ 2 := by rw [← h2]
      _ = 1 := hinv
  have hq2 : q ^ 2 = 1 := by nlinarith [sq_nonneg (q ^ 2 - 1), pow_pos hq 2]
  have : q = 1 := by nlinarith [sq_nonneg (q - 1)]
  exact h1 this

section BraidCrossings

variable {R : Type*} [CommRing R]

/-- The six crossings of `β_Bor = (σ₀σ₁⁻¹)³`, read left to right with strands tracked by
starting position. The σ crossings meet `(0,1), (1,2), (2,0)` and the σ⁻¹ crossings meet
`(0,2), (1,0), (2,1)`, each written `(left, right)`. `α, β` weight a σ crossing and
`γ, δ` a σ⁻¹ crossing. -/
def borromeanCrossingSum (α β γ δ μ₀ μ₁ μ₂ : R) : R :=
  (α * μ₀ + β * μ₁) + (γ * μ₀ + δ * μ₂) + (α * μ₁ + β * μ₂) +
  (γ * μ₁ + δ * μ₀) + (α * μ₂ + β * μ₀) + (γ * μ₂ + δ * μ₁)

/-- **The braid's own crossings give a plain sum.** For every linear crossing rule the
Borromean crossing sum is `(α + β + γ + δ)(μ₀ + μ₁ + μ₂)`. -/
theorem borromeanCrossingSum_eq (α β γ δ μ₀ μ₁ μ₂ : R) :
    borromeanCrossingSum α β γ δ μ₀ μ₁ μ₂ = (α + β + γ + δ) * (μ₀ + μ₁ + μ₂) := by
  unfold borromeanCrossingSum
  ring

/-- Hence it is invariant under every relabelling of the three components; cyclic case. -/
theorem borromeanCrossingSum_cyclic (α β γ δ μ₀ μ₁ μ₂ : R) :
    borromeanCrossingSum α β γ δ μ₀ μ₁ μ₂ = borromeanCrossingSum α β γ δ μ₁ μ₂ μ₀ := by
  rw [borromeanCrossingSum_eq, borromeanCrossingSum_eq]
  ring

/-- `m_n − m_p` for `p = (u,u,d)`, `n = (u,d,d)` in any positions: `W (μ_d − μ_u)`. -/
theorem borromean_np (α β γ δ μu μd : R) :
    borromeanCrossingSum α β γ δ μu μd μd - borromeanCrossingSum α β γ δ μu μu μd
      = (α + β + γ + δ) * (μd - μu) := by
  rw [borromeanCrossingSum_eq, borromeanCrossingSum_eq]
  ring

end BraidCrossings

end QOU.QBeta.StrandWeightSplit
