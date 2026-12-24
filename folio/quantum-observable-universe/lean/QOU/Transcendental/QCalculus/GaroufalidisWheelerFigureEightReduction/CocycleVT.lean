import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.WronskianNeZero

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 2 of 8: `cocycle_V_T`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 cocycle_V_T
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- `V(z, τ + 1) = V(z, τ)`, so the cocycle at `T` is trivial. -/
theorem cocycle_V_T {z τ : ℂ} (u : ℂ) (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    cocycle kappa (P := ℂ) V ModularGroup.T z u τ = 1 := by
  obtain ⟨t1, t2, t3, t4⟩ := T_zpow_entries 1
  rw [zpow_one] at t1 t2 t3 t4
  have hj : jfac ModularGroup.T τ = 1 := by simp [jfac, t3, t4]
  have ha : actT ModularGroup.T τ = τ + 1 := by simp [actT, nfac, hj, t1, t2]
  have p : ∀ x : ℂ, e (x + 1) = e x := fun x => by rw [e_add, e_one, mul_one]
  have hV : V z ((1 : ℂ)⁻¹ • u) (τ + 1) = V z u τ := by
    simp only [V, g00, g01, ← add_assoc, p]
  refine cocycle_eq_of_entries kappa V _ (isUnit_det_two (wronskian_ne_zero hτ hz)) _ fun i k => ?_
  rw [hj, ha, div_one, one_zpow, mul_one, hV]
  exact congrFun (congrFun (one_mul (V z u τ)).symm i) k

end QOU.QCalculus.GaroufalidisWheelerFigureEight
