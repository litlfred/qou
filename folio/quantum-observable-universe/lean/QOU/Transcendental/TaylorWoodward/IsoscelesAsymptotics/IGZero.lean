/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra

With `n₀₁ = 2 j`, where `(2 j + 1) h` tends to a positive length, the normalised symbol is close to the oscillating
function (`IsoSeq.tendsto_osc`). The proof starts at a fixed `j = M`, where the limit is a Legendre polynomial,
uses the Laplace–Heine asymptotics for large `M`, and the transport from `M` to `j`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

/-- the normalisation `√π / (2 h ^ (3/2))` -/
def scale (h : ℝ) : ℝ := √Real.pi / (2 * (h * √h))

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem iG_zero (H : IsoSeq l h n A B F f a b) : iG ((0, (f, a, b)) : IsoSpace) = 2 * (Real.sinh a * Real.sinh b) := by
  have sa := Real.sinh_pos_iff.2 H.a0
  have sb := Real.sinh_pos_iff.2 H.b0
  have e : iD ((0, (f, a, b)) : IsoSpace) = (2 * (Real.sinh a * Real.sinh b)) ^ 2 := by
    unfold iD
    dsimp only
    rw [Real.cosh_zero, Real.cosh_sq a, Real.cosh_sq b]; ring
  rw [iG, e, Real.sqrt_sq (by positivity)]

end IsoSeq

end

end QOU.TaylorWoodward
