/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsMomentSeries
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsRecenter

/-!
# The integral as a power series in `1 / (1 - z)`

Archimedean step: T3 `exists_moment_rigid`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- The integral is a convergent power series in `1 / (1 - z)`. -/
theorem exists_moment_rigid (g : C(ℤ_[p], ℤ_[p])) :
    ∃ c : ℕ → R, Tendsto c atTop (𝓝 0) ∧ ∀ z u : R, ‖z‖ ≤ 1 → ‖u‖ ≤ 1 → u * (1 - z) = 1 →
      ∀ m, HasMoment g z u m → HasSum (fun j => c j * u ^ j) m := by
  obtain ⟨a, ha, h⟩ := exists_moment_series (R := R) g
  obtain ⟨c, hc, hc'⟩ := exists_recenter (p := p) ha (s := (-1 : R))
    (by rw [norm_neg]; exact norm_one_le_one)
  refine ⟨c, hc, fun z u hz hu hzu m hm => (hc' u _ hu).1 ?_⟩
  simpa only [sub_eq_add_neg] using h z u hz hu hzu m hm

end MathlibExt.PadicPolylog
