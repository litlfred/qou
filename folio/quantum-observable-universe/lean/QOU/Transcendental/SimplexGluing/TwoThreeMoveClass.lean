import QOU.BraidsAndKnots.PachnerShapes
import QOU.Transcendental.SimplexGluing.TwoThreeMove

/-!
# SimplexGluing: the 2–3 move, its shapes and its space

`two_three_move` puts the two halves of the 2–3 move in one statement. Over a commutative ring, the five tetrahedra on five points of the projective line have the five shapes of
Suslin's relation, the move keeps the gluing equations, and it keeps the sum of the classes. The glued space stays the same up to a homeomorphism.

**Why.** The shapes are cross-ratios, and the brackets with a common point cancel (`QOU.BraidsAndKnots.PachnerShapes`). The space does not change because the two cuts are cuts
of one bipyramid (`Glue.IsMove.exists_homeomorph`).

Archimedean step: T3 `two_three_move`

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-/

set_option autoImplicit false

namespace QOU.ShapedPachnerMove

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Core.SimplexGluing

/-- **The 2–3 move.**

1. Five points in general position over a commutative ring give an admissible pair `x`, `y`, and the five tetrahedra on them have the shapes `x`, `y / x`,
`(1 - x) / (1 - y)` around the axis, and `y`, `(1 - x⁻¹) / (1 - y⁻¹)` on the two sides of the common face. Every admissible pair comes from five points.
2. Around the axis the three parameters have the product `1`. At each of the nine other edges the product of the parameters is the same for both cuts.
3. The sum of the classes of the shapes is the same for both cuts, whatever the shapes `z` of the other tetrahedra are.
4. If two gluings differ by a 2–3 move, then the glued spaces, without the vertices, are homeomorphic. -/
theorem two_three_move {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R] :
    (∀ P : Fin 5 → R × R, GeneralPosition P →
      (Admissible (param P 0 1 2 3) (param P 0 1 2 4) ∧
        param P 0 1 3 4 = param P 0 1 2 4 * Ring.inverse (param P 0 1 2 3) ∧
        param P 0 2 4 3 = (1 - param P 0 1 2 3) * Ring.inverse (1 - param P 0 1 2 4) ∧
        param P 1 2 4 3 = (1 - Ring.inverse (param P 0 1 2 3)) * Ring.inverse (1 - Ring.inverse (param P 0 1 2 4))) ∧
      param P 0 3 1 2 * param P 0 3 2 4 * param P 0 3 4 1 = 1 ∧
      (∀ a b c : Fin 5, a ≠ 0 → a ≠ 3 → b ≠ 0 → b ≠ 3 → c ≠ 0 → c ≠ 3 → a ≠ b → b ≠ c → a ≠ c →
        param P a b 0 c * param P a b c 3 = param P a b 0 3 ∧ param P 0 a b 3 * param P 0 a 3 c = param P 0 a b c ∧
        param P 3 a c 0 * param P 3 a 0 b = param P 3 a c b) ∧
      ∀ (n : ℕ) (z : Fin n → R), shapeClass (Sum.elim z ![param P 0 1 2 3, param P 0 1 3 4, param P 0 2 4 3]) =
        shapeClass (Sum.elim z ![param P 0 1 2 4, param P 1 2 4 3])) ∧
    (∀ x y : R, Admissible x y → ∃ P : Fin 5 → R × R, GeneralPosition P ∧ param P 0 1 2 3 = x ∧ param P 0 1 2 4 = y) ∧
    (∀ (T : Type) (G : Glue (T ⊕ Fin 3) (Fin 4)) (G' : Glue (T ⊕ Fin 2) (Fin 4)), Glue.IsMove G G' →
      Nonempty (Glue.Space G ℝ 2 ≃ₜ Glue.Space G' ℝ 2)) := by
  refine ⟨fun P hP => ⟨five_shapes hP, param_axis hP, fun a b c h1 h2 h3 h4 h5 h6 h7 h8 h9 => param_outer hP h1 h2 h3 h4 h5 h6 h7 h8 h9,
    fun n z => shapeClass_five_points z hP⟩, fun x y h => exists_five_points h, fun T G G' hm => ?_⟩
  obtain ⟨f, h1, h2, -⟩ := hm.exists_homeomorph (θ := 2 / 3) (by norm_num)
  exact ⟨⟨f, h1, h2⟩⟩

end QOU.ShapedPachnerMove
