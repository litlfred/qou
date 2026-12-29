/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan
import QOU.Transcendental.MathlibExt.Rado.ConvexDisc
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The fan triangulation of a closed Jordan region: `norm_cplx`

One step of `QOU.Transcendental.MathlibExt.Rado.JordanFan`.

Archimedean step: T3 `norm_cplx`
-/

namespace MathlibExt.Rado

open Metric Schoenflies

/-- The standard linear isometry from `ℂ` onto the Euclidean plane. -/
noncomputable def cplx : ℂ ≃ₗᵢ[ℝ] Plane := Complex.orthonormalBasisOneI.repr

theorem norm_cplx (z : ℂ) : ‖cplx z‖ = ‖z‖ := cplx.norm_map z

end MathlibExt.Rado
