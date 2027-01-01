import QOU.Transcendental.Nuclear.FccPairEnergy.Poisson
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.MFourierCoe
import QOU.Transcendental.MathlibExt.WatsonFCC.WatsonFCC

/-!
# The value at the origin is Watson's constant

Part of `QOU.Transcendental.Nuclear.FccPairEnergy`. Beans qou-jzsq and qou-nkm8.

Archimedean step: T3 fccG_zero
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPairEnergy

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice QOU.Nuclear.FccOctahedralMoves
open MeasureTheory Filter Topology Real
open scoped Pointwise

/-- **The value at the origin is Watson's constant.** -/
theorem fccG_zero : fccG 0
    = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * π ^ 4) := by
  -- the sum of the twelve characters is `12 λ`, with `λ` Watson's function
  have symbol_coe (k : Fin 3 → ℝ) :
      LatticeGreen.symbol fccNearestNeighbors (fun _ => 1) (fun i => (k i : UnitAddCircle))
        = 12 * (1 - MathlibExt.CitedLattice.fccLambda ((2 * π) • k)) := by
    have hre (e : Fin 3 → ℤ) : (UnitAddTorus.mFourier e fun i => (k i : UnitAddCircle)).re
        = cos (e 0 * (2 * π * k 0) + e 1 * (2 * π * k 1) + e 2 * (2 * π * k 2)) := by
      rw [LatticeGreenDecay.mFourier_coe, LatticeGreenDecay.chi, Complex.exp_ofReal_mul_I_re, LatticeGreenDecay.dot,
        Fin.sum_univ_three]
      congr 1; ring
    simp only [LatticeGreen.symbol, hre, one_mul, Finset.sum_sub_distrib, Finset.sum_const,
      fccNearestNeighbors_card, MathlibExt.CitedLattice.fccLambda, Pi.smul_apply, smul_eq_mul]
    generalize 2 * π * k 0 = a
    generalize 2 * π * k 1 = b
    generalize 2 * π * k 2 = c
    rw [fccNearestNeighbors]
    repeat rw [Finset.sum_insert (by decide)]
    rw [Finset.sum_singleton]
    simp [cos_add, ← sub_eq_add_neg, cos_sub]
    ring
  have hW := MathlibExt.WatsonFCC.watsonFCC
  unfold MathlibExt.CitedLattice.WatsonFCC at hW
  rw [← hW, fccG, LatticeGreen.green]
  have hm := (LatticeGreen.integrable_green (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
    (fun _ _ => zero_le_one) fccFrame_linearIndependent
    (fun i => ⟨fccFrame_mem i, one_pos⟩) 0).aestronglyMeasurable
  have h := measurePreserving_pi
    (fun _ : Fin 3 => volume.restrict (Set.Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1)))
    (fun _ => (volume : Measure UnitAddCircle)) fun _ => UnitAddCircle.measurePreserving_mk (-(1 / 2))
  rw [← Measure.restrict_pi_pi] at h
  have h1 : ∫ x : UnitAddTorus (Fin 3), (UnitAddTorus.mFourier 0 x).re *
        (LatticeGreen.symbol fccNearestNeighbors (fun _ => 1) x)⁻¹
      = ∫ k in Set.pi Set.univ fun _ : Fin 3 => Set.Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1),
          (12 : ℝ)⁻¹ * (1 / (1 - MathlibExt.CitedLattice.fccLambda ((2 * π) • k))) := by
    change ∫ x, _ ∂(Measure.pi fun _ => volume) = _
    change AEStronglyMeasurable _ (Measure.pi fun _ => volume) at hm
    rw [← h.map_eq] at hm ⊢
    rw [integral_map h.measurable.aemeasurable hm]
    refine integral_congr_ae (ae_of_all _ fun k => ?_)
    have := symbol_coe k
    simp only [UnitAddTorus.mFourier_zero, ContinuousMap.one_apply, Complex.one_re, one_mul]
    rw [this, mul_inv, one_div]
  have h2 : (2 * π) • (Set.pi Set.univ fun _ : Fin 3 => Set.Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1))
      = Set.pi Set.univ fun _ : Fin 3 => Set.Ioc (-π) π := by
    have hp : 0 < 2 * π := by positivity
    ext x
    rw [Set.mem_smul_set_iff_inv_smul_mem₀ hp.ne']
    simp only [Set.mem_pi, Set.mem_univ, true_implies, Pi.smul_apply, smul_eq_mul, Set.mem_Ioc]
    refine forall_congr' fun i => ?_
    rw [inv_mul_eq_div, lt_div_iff₀ hp, div_le_iff₀ hp]
    constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith
  rw [h1, integral_const_mul, Measure.setIntegral_comp_smul_of_pos volume
    (fun k => 1 / (1 - MathlibExt.CitedLattice.fccLambda k)) _ (by positivity : 0 < 2 * π), h2,
    volume_pi, setIntegral_congr_set Measure.univ_pi_Ioc_ae_eq_Icc]
  simp [Set.pi_univ_Icc]
  left; rw [← mul_inv, mul_comm π 2, inv_pow]

end QOU.Transcendental.Nuclear.FccPairEnergy
