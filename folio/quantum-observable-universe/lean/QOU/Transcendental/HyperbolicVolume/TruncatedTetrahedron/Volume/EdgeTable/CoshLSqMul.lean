import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeCore
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli

/-!
# The six edge lengths at a critical point: `coshL_sq_mul`

A step of `EdgeTable.lean`.

Archimedean step: T3 coshL_sq_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

/-- The square of `cosh` of an edge length. -/
theorem coshL_sq_mul {x : Fin 6 → ℝ} (h : Signs x) (i j : Fin 4) :
    coshL x i j ^ 2 * (gcof x i i * gcof x j j) = gcof x i j ^ 2 := by
  have h1 := h.diag i
  have h2 := h.diag j
  have hD := h.det
  have e1 : vnorm x i ^ 2 = gcof x i i * gdet x := sq_sqrt (mul_pos_of_neg_of_neg h1 hD).le
  have e2 : vnorm x j ^ 2 = gcof x j j * gdet x := sq_sqrt (mul_pos_of_neg_of_neg h2 hD).le
  rw [coshL, div_pow, mul_pow (vnorm x i), e1, e2]
  have := h1.ne; have := h2.ne; have := hD.ne
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
