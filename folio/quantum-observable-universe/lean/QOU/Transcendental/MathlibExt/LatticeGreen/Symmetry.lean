import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.MeasurePreservingTorusHom
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-!
# Symmetry of the Green function

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 green_vecMul
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Symmetry.** An integer matrix of nonzero determinant that permutes the steps and keeps the
weights leaves the Green function unchanged. -/
theorem green_vecMul {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} {M : Matrix ι ι ℤ} (hM : M.det ≠ 0)
    (hMS : ∀ e ∈ S, Matrix.vecMul e M ∈ S ∧ w (Matrix.vecMul e M) = w e) (v : ι → ℤ) :
    green S w (Matrix.vecMul v M) = green S w v := by
  have hinj : Function.Injective fun e : ι → ℤ => Matrix.vecMul e M := fun a b h => by
    have h1 : Matrix.vecMul (a - b) M = 0 := by
      rw [Matrix.sub_vecMul]; exact sub_eq_zero.2 h
    exact sub_eq_zero.1 (Matrix.eq_zero_of_vecMul_eq_zero hM h1)
  have himg : S.image (fun e => Matrix.vecMul e M) = S :=
    Finset.eq_of_subset_of_card_le (Finset.image_subset_iff.2 fun e he => (hMS e he).1)
      (Finset.card_image_of_injective S hinj).ge
  have hsym : ∀ x, symbol S w (torusHom M x) = symbol S w x := fun x => by
    rw [symbol, symbol]
    conv_rhs => rw [← himg]
    rw [Finset.sum_image fun a _ b _ h => hinj h]
    exact Finset.sum_congr rfl fun e he => by rw [mFourier_torusHom, (hMS e he).2]
  have hmp := measurePreserving_torusHom hM
  have hmeas : Measurable fun x : UnitAddTorus ι => (mFourier v x).re * (symbol S w x)⁻¹ := by
    refine Measurable.mul (Continuous.measurable (by fun_prop)) (Measurable.inv
      (Continuous.measurable ?_))
    unfold symbol; fun_prop
  rw [green, green, ← hmp.map_eq, integral_map hmp.aemeasurable hmeas.aestronglyMeasurable,
    hmp.map_eq]
  simp only [mFourier_torusHom, hsym]

end LatticeGreen
