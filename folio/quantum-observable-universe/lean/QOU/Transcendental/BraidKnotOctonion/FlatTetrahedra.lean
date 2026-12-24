/-
  Flat tetrahedra: the gluing equations stated as generally as they are true, and the
  trefoil as a worked degenerate example.

  Beans `qou-m015`, `qou-mlgp`.

  ═══ WHY THIS MODULE EXISTS ═══

  `QOU/MathlibExt/IdealTriangulation.lean` builds everything on `IdealTetrahedron`, whose
  structure field `im_pos : 0 < shape.im` **excludes flat shapes by construction**.  For
  angles and volume that is right — `angle_sum`, `law_of_sines` and `kummer` all genuinely
  need positivity.  For the **gluing equations** it is too strong, and the cost is
  concrete:

  > the fact that the trefoil's flat shapes satisfy its edge equations was not statable.

  Route 75's gate G5 verifies exactly that fact in Python, and it is the sharpest thing
  that lane established:

  * the trefoil `3₁` is a torus knot — Seifert fibred, **not** hyperbolic;
  * its shapes are `z₀ = −1`, `z₁ = 2` — **rational**, both real;
  * they satisfy **every** gluing equation exactly;
  * and the volume is `0`, because every tetrahedron is flat.

  So **the gluing equations alone do not detect hyperbolicity.**  A degenerate solution
  exists and the equations are perfectly happy with it.  What fails is `Im z > 0`.  This
  module makes that statement, and its proof, available in Lean.

  ═══ WHAT GENERALISES AND WHAT DOES NOT ═══

  | statement | needs |
  |---|---|
  | `param`, `param_ne_zero`, `param_prod` (`z z′ z″ = −1`) | `z ≠ 0`, `z ≠ 1` only |
  | `SatisfiesEdgeEquations` | `z ≠ 0`, `z ≠ 1` only |
  | volume `= 0` at a flat shape | `Im z = 0` |
  | `angle_sum`, `law_of_sines`, `kummer`, `SatisfiesAngleEquations` | `Im z > 0`, genuinely |

  The split is the mathematical content, not a packaging choice: the **edge** equations
  descend to flat shapes, the **angle** equations do not.  That is exactly why positivity
  is the hyperbolicity detector and the equations are not.

  ═══ ⚠ SCOPE, UNCHANGED ═══

  Nothing here says any of this is a triangulation *of* a manifold.  That is Thurston
  hyperbolisation plus Mostow rigidity — see `QOU/MathlibExt/IdealTriangulation.lean`.

  -- Ref: [thurston1978] Ch. 4
  -- Ref: [neumann-zagier1985]
-/
import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.EdgeEquationsDoNotDetectHyperbolicity
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!

This file is split into a chain under `FlatTetrahedra/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt

@[simp] theorem toShape_z (T : IdealTetrahedron) : T.toShape.z = T.shape := rfl

/-- The two `param`s agree, so nothing proved about `IdealTetrahedron.param` is lost. -/
theorem toShape_param (T : IdealTetrahedron) : ∀ i, T.toShape.param i = T.param i
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
end QOU.Knot.FlatTet
