import BraidKnotOctonion.IdealTetrahedronShape

/-!
# The shape parameters of an ideal tetrahedron lie in the upper half plane

If `Im z > 0`, the other two shape parameters `1/(1 − z)` and `1 − 1/z` also have positive
imaginary part. This is `QOU.MathlibExt.mobius_im_pos`, restated under the name that the
Bloch–Wigner and Lobachevsky files use (`BlochWignerLobachevsky.tet_im_pos`). It is algebra
on `ℂ`, so it lives outside `QOU/Transcendental/`.
-/

/-- The second and third shape parameters `1/(1 − z)` and `1 − 1/z` of an ideal
tetrahedron lie in the upper half plane with `z`. -/
theorem BlochWignerLobachevsky.tet_im_pos (z : ℂ) (hz : 0 < z.im) :
    0 < (1 / (1 - z)).im ∧ 0 < (1 - 1 / z).im :=
  QOU.MathlibExt.mobius_im_pos z hz
