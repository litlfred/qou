import QOU.Transcendental.QCalculus.FigureEightResurgence.StateZeroSeries
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateInv
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs
import QOU.Transcendental.QCalculus.FigureEightResurgence.StokesSeries

/-!
# The full Stokes relation

One step of the chain in `FigureEightResurgence.lean`.

At `c = −ib` use the symmetry `c ↦ 1/c`. Then `J₀(c)`, `J₀(b)` and `J₋₁(b)` are combinations of the same two
functions of `q`, with coefficients that are series in `q̃`. The determinant of these coefficients is the
Casoratian of the second-order equation, which is `1`.

Archimedean step: T3 state_stokes
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The Stokes relation of the figure-eight knot to all orders in `q̃ = e^{−2πi/b²}`.** -/
theorem state_stokes {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) :
    J0 G (-(I * b)) = stDiag (e (-1 / b ^ 2)) * (I * (J0 G b + Jm G b)) +
      stOff (e (-1 / b ^ 2)) * (I * J0 G b) := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨c, hc⟩ : ∃ c, c = -(I * b) := ⟨_, rfl⟩
  have cr : c.re = b.im := by rw [hc]; simp
  have ci : c.im = -b.re := by rw [hc]; simp
  have c0 : c ≠ 0 := by rintro h; rw [h] at cr; simp at cr; linarith
  have nc := normSq_pos.2 c0
  have ir : 0 < c⁻¹.re := by rw [inv_re, cr]; positivity
  have ii : 0 < c⁻¹.im := by rw [inv_im, ci, neg_neg]; positivity
  have crp : 0 < c.re := by rw [cr]; exact hi
  have inv : J0 G c = J0 G c⁻¹ := by
    rw [J0, J0, state_inv hG crp, nrm, nrm, inv_inv, add_comm (c⁻¹ ^ 2)]
  have csq' : c ^ 2 = -(b ^ 2) := by rw [hc]; linear_combination b ^ 2 * I_sq
  have q1 : e (c⁻¹ ^ 2) = e (-1 / b ^ 2) := by rw [inv_pow, csq', inv_neg, neg_div, one_div]
  have q2 : e (-1 / c⁻¹ ^ 2) = e (b ^ 2) := by rw [inv_pow, div_inv_eq_mul, csq']; ring_nf
  have ib : I * c⁻¹ = -b⁻¹ := by
    rw [hc, inv_neg, mul_inv, inv_I]; linear_combination b⁻¹ * I_sq
  have c2 : (c⁻¹ ^ 2)⁻¹ = -(b ^ 2) := by rw [inv_pow, inv_inv, csq']
  obtain ⟨u, -⟩ := state_zero_series hG ir ii
  obtain ⟨s0, sm⟩ := state_zero_series hG hb hi
  have p0 : e (-1 / b ^ 2) ≠ 0 := exp_ne_zero _
  have W := gA_gB_casoratian p0 (norm_q_lt hb hi).2 (e (-1 / b ^ 2))⁻¹
  rw [← hc, inv, J0, J0, Jm, u, s0, sm, q1, q2, c2, ib, stOff, stDiag, gWm]
  rw [mul_inv_cancel₀ p0] at W
  generalize e (-1 / b ^ 2) = p at *
  rw [show gW p = gB p 1 + E1 p / 2 * gA p 1 from rfl]
  generalize gB p 1 = B at *
  generalize gA p 1 = A at *
  generalize gB p p⁻¹ = B' at *
  generalize gA p p⁻¹ = A' at *
  generalize gW (e (b ^ 2)) = X
  generalize gA (e (b ^ 2)) 1 = Y
  have Y1 : (b ^ 2)⁻¹ * b = b⁻¹ := by field_simp
  have Y2 : b⁻¹ * b ^ 2 = b := by field_simp
  generalize (b ^ 2)⁻¹ = t at *
  obtain ⟨V, hV⟩ : ∃ V, V = B + E1 p / 2 * A := ⟨_, rfl⟩
  obtain ⟨V', hV'⟩ : ∃ V', V' = B' + (E1 p / 2 - 1) * A' := ⟨_, rfl⟩
  have D : A' * V - A * V' = 1 := by rw [hV, hV']; linear_combination W
  rw [← hV, ← hV']
  linear_combination (b * (2 * (A * V) * (A * X - t * (Y * V) + (A' * X - t * (Y * V'))) +
      (-(A * V' + A' * V) - 2 * (A * V)) * (A * X - t * (Y * V)))) * I_sq + A * X * Y2 -
    Y * V * (A' * V - A * V') * Y1 - (b⁻¹ * (Y * V) + b * (A * X)) * D

end QOU.QCalculus.FigureEightResurgence
