import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier

/-!
# The discrete Poisson equation

Under the integral sign the Laplacian multiplies by the symbol.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 green_poisson
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Green function solves the discrete Poisson equation.** -/
theorem green_poisson (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a)
    (haS : ∀ i, a i ∈ S ∧ 0 < w (a i)) (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (v : ι → ℤ) :
    ∑ e ∈ S, w e * (green S w v - green S w (v + e)) = if v = 0 then 1 else 0 := by
  have hint := integrable_green hι hw ha haS
  have hre : (if v = 0 then 1 else 0 : ℝ) = ∫ x : UnitAddTorus ι, (mFourier v x).re := by
    have h : Integrable (mFourier v) := (map_continuous _).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
    have := integral_re h
    simp only [RCLike.re_eq_complex_re] at this
    rw [this, integral_mFourier]; split_ifs <;> simp
  rw [hre]
  simp only [green, ← integral_sub (hint _) (hint _), ← integral_const_mul]
  rw [← integral_finset_sum S (f := fun e x => w e * ((mFourier v x).re * (symbol S w x)⁻¹
    - (mFourier (v + e) x).re * (symbol S w x)⁻¹)) fun e _ => ((hint v).sub (hint (v + e))).const_mul _]
  refine integral_congr_ae ?_
  filter_upwards [(ae_symbol_pos_and_integrable hι hw ha haS).1] with x hx
  have him : ∑ e ∈ S, w e * (mFourier e x).im = 0 := by
    have : ∑ e ∈ S, w e * (mFourier e x).im = ∑ e ∈ S, -(w e * (mFourier e x).im) := by
      refine Finset.sum_nbij' (fun e => -e) (fun e => -e) (fun e he => (hS e he).1)
        (fun e he => (hS e he).1) (by simp) (by simp) fun e he => ?_
      rw [(hS e he).2, mFourier_neg, Complex.conj_im]; ring
    rw [Finset.sum_neg_distrib] at this; linarith
  have key : ∑ e ∈ S, w e * ((mFourier v x).re - (mFourier (v + e) x).re)
      = (mFourier v x).re * symbol S w x := by
    have : ∀ e ∈ S, w e * ((mFourier v x).re - (mFourier (v + e) x).re)
        = (mFourier v x).re * (w e * (1 - (mFourier e x).re))
          + (mFourier v x).im * (w e * (mFourier e x).im) := fun e _ => by
      rw [mFourier_add, Complex.mul_re]; ring
    rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, him,
      mul_zero, add_zero, symbol]
  calc _ = (∑ e ∈ S, w e * ((mFourier v x).re - (mFourier (v + e) x).re)) * (symbol S w x)⁻¹ := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun e _ => by ring
    _ = _ := by rw [key]; field_simp

end LatticeGreen
