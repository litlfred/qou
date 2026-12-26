/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.DcoshesSum

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `moment₂_symm`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

theorem moment₂_symm {n : ℕ} (C : Fin n → Fin n → ℝ) (i j : Fin n) : moment₂ C i j = moment₂ C j i := by
  unfold moment₂; congr 1; funext s; ring

end EdgeSpace

end

end QOU.TaylorWoodward
