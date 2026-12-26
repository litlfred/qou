/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.NodeRecursion.NodeSumEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `normWronsk_mul_dualWronsk`

The inverse of the normalised Wronskian.

Archimedean step: T3 `normWronsk_mul_dualWronsk`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q t : ℂ}

/-- the normalised Wronskian -/
noncomputable def normWronsk (a b : Fin (n + 1) → ℂ) (q t : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  ofEntries fun i j => (q / b j) ^ (i : ℕ) * qhCont (nodeParam a b q j (q ^ (i : ℕ) * t))

/-- the dual Wronskian -/
noncomputable def dualWronsk (a b : Fin (n + 1) → ℂ) (q t : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  ofEntries fun j l => nodeWeight b j * (q / b j) ^ (l : ℕ) * qhCont (dualNodeParam a b q j ((q ^ (l : ℕ))⁻¹ * t))

/-- their product, a matrix of rational functions -/
noncomputable def prodMatrix (a b : Fin (n + 1) → ℂ) (q t : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  ofEntries fun i l => ratValue (n + 1) (diffCoef a b q) q ((q ^ (l : ℕ))⁻¹ * t) (i + l)

/-- the product of the Wronskian and the dual one, an invertible matrix of rational functions -/
theorem normWronsk_mul_dualWronsk (h : GenericParam a b q) (ht : ArgOff a b q t) : normWronsk a b q t * dualWronsk a b q t = prodMatrix a b q t ∧ IsUnit (prodMatrix a b q t) := by
  refine ⟨?_, (LinearMap.isUnit_iff_ker_eq_bot _).2 (LinearMap.ker_eq_bot'.2 fun v hv => ratValue_ker h.b0 h.q0 ht fun i => congrFun hv i)⟩
  refine ext_entry fun i l => ?_
  obtain ⟨h1, h2⟩ := ht.nat h.q0 l
  have h3 := nodeSum_eq h h1 h2 (i + l)
  rw [Fintype.card_fin] at h3
  rw [prodMatrix, entry_ofEntries, ← h3, entry_mul, nodeSum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have : q ^ ((i : ℕ) + l) * ((q ^ (l : ℕ))⁻¹ * t) = q ^ (i : ℕ) * t := by
    have := h.q0; rw [pow_add]; field_simp
  rw [normWronsk, dualWronsk, entry_ofEntries, entry_ofEntries, this, pow_add]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
