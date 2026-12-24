/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleFamilies.PolePointE

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `polePoint_e'`

The poles of the integrand, for generic lower parameters.

Archimedean step: T3 `polePoint_e'`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

omit [Fintype ι] in
theorem polePoint_e' {B : ι → ℂ} {τ : ℂ} (h : τ.im ≠ 0) (hB : GenericLower B τ) (i j : ι) (l : ℕ) : e ((polePoint B τ j + B i + l) / τ) ≠ 1 := fun h' => by
  have hτ : τ ≠ 0 := by rintro rfl; simp at h
  obtain ⟨n, hn⟩ := e_eq_one h'
  rw [div_eq_iff hτ] at hn
  exact polePoint_not_lattice h hB i j l (-n) (fun _ => Or.inl (by omega)) (by push_cast; linear_combination hn)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
