import QOU.Transcendental.MathlibExt.QAlien.Residue.ExistsHasResidue

/-!
# Residues of meromorphic functions: `unique`

A step of `Residue`.

Archimedean step: T1 unique
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

namespace HasResidue

variable {f g : ℂ → E} {c : ℂ} {R R' : E}

/-- The residue is unique. -/
theorem unique (h : HasResidue f c R) (h' : HasResidue f c R') : R = R' :=
  let ⟨_, h1, h2⟩ := (h.and h').exists
  h1.symm.trans h2

end HasResidue

end MathlibExt.QAlien
