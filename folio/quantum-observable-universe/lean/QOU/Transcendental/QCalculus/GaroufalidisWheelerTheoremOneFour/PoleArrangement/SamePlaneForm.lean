/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.Indep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `same_planeForm`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `same_planeForm`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem same_planeForm {p : StateParam ι} (hp : p.2.im ≠ 0) {k k' : PlaneIdx ι} (h : planeMap k p = planeConst k) (h' : planeMap k' p = planeConst k') (hf : planeForm k = planeForm k') : k = k' := by
  rw [planeMap_eq_iff] at h h'
  rw [hf, h'] at h
  obtain ⟨h1, h2⟩ := lattice_unique hp h
  exact planeMap_ext hf h1.symm h2.symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
