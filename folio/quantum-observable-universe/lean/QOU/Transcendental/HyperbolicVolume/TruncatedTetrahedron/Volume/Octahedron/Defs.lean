import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.MassTheory.BlochGroupComplex.BlochDFiveTermSolution
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# The regular ideal octahedron: definitions

Definitions for `Octahedron.lean`.
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- The term of an ideal triangle and the point at infinity. -/
noncomputable def triVol (u v w : ℂ) : ℝ := blochD ((w - u) / (v - u))

end QOU.HyperbolicVolume.TruncatedTetrahedron
