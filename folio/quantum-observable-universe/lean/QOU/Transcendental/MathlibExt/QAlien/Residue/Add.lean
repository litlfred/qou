import QOU.Transcendental.MathlibExt.QAlien.Residue.Map

/-!
# Residues of meromorphic functions: `add`

A step of `Residue`.

Archimedean step: T1 add
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

namespace HasResidue

variable {f g : ℂ → E} {c : ℂ} {R R' : E}

/-- The residue is additive. -/
theorem add [CompleteSpace E] (h : HasResidue f c R) (h' : HasResidue g c R')
    (hf : MeromorphicAt f c)
    (hg : MeromorphicAt g c) : HasResidue (fun z => f z + g z) c (R + R') := by
  filter_upwards [h, h', eventually_circleIntegrable hf, eventually_circleIntegrable hg]
    with r hr hr' hi hi'
  rw [← hr, ← hr', ← smul_add, ← circleIntegral.integral_add hi hi']

end HasResidue

end MathlibExt.QAlien
