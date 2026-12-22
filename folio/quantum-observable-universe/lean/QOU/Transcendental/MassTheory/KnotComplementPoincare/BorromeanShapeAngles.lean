import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.BlochWignerLobExp

/-!
# `KnotComplementPoincare`: the dihedral angles of the ideal tetrahedron of shape `i`

A quarter of the regular ideal octahedron has shape `i`: its dihedral angles are `π/2` along the
axis of the octahedron and `π/4`, `π/4` at the other edges.

Archimedean step: T2 tetAngles_I
-/

namespace QOU.Archimedean.KnotComplementPoincare

open _root_.BlochWignerLobachevsky

/-- **The dihedral angles at the shape `i` are `π/2, π/4, π/4`.** -/
theorem tetAngles_I : tetAngle₁ Complex.I = Real.pi / 2 ∧ tetAngle₂ Complex.I = Real.pi / 4 ∧
    tetAngle₃ Complex.I = Real.pi / 4 := by
  have h0 : 0 < Real.pi / 2 := by positivity
  have h1 : Real.pi / 2 < Real.pi := by linarith [Real.pi_pos]
  have e : Complex.exp (((Real.pi / 2 : ℝ) : ℂ) * Complex.I) = Complex.I := by
    push_cast
    exact Complex.exp_pi_div_two_mul_I
  have a := QOU.Knot.Kummer.tetAngle₁_exp h0 h1
  have b := QOU.Knot.Kummer.tetAngle₂_exp h0 h1
  have c := QOU.Knot.Kummer.tetAngle₃_exp h0 h1
  rw [e] at a b c
  exact ⟨a, by rw [b]; ring, by rw [c]; ring⟩

end QOU.Archimedean.KnotComplementPoincare
