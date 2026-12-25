import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Core.WhiteheadDeformationCurve

/-!
# Volume along the Whitehead deformation curve: `V = 2D(z) + 2D(z − 1)`

Human statement. Along the Whitehead deformation curve (`WhiteheadDeformationCurve`),
the four tetrahedra have shapes `z, 1/(2 − z), 1 − 1/z, (z − 2)/(z − 1)`. By the cyclic
symmetry `D(1 − 1/x) = D(x)` of the Bloch–Wigner dilogarithm, `1 − 1/z` has the same
`D` as `z`, and both `1/(2 − z)` and `(z − 2)/(z − 1)` have the same `D` as `w = z − 1`.
Hence the total Bloch–Wigner volume is

  `ΣD = 2D(z) + 2D(z − 1)`   (`curveVolume_eq`).

For the twist knot `K_n` the geometric shape is the root `w_n` of the filling polynomial
`w^(4n+1)(w + 1) = w − 1` near `i` (other than `i`), and
`Vol(K_n) = 2D(1 + w_n) + 2D(w_n)`; at `w = i` this is `2D(1+i) + 2D(i) = 4G = Vol(W)`.
(Identification of `ΣD` at the filled solution with the hyperbolic volume of the filled
manifold: Thurston's hyperbolic Dehn filling, Neumann–Zagier 1985 §4; cited, not used in
the proofs here. Numerically `2D(1+w_n) + 2D(w_n)` matches SnapPy to 10 digits for
`4₁, 5₂, 6₁, 7₂, 8₁, 9₂, 10₁` and `n = ±8`; probe
`computations/probes/twist_filling_horn/`.)

-- Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307–332.
-- Ref: [zagier1986] the Bloch–Wigner dilogarithm.

Archimedean step: T3 D_z₃

The other archimedean statements of this file are one per module in the `TwistFillingVolume/` chain; import `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume` for all of them.
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingVolume
open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

/-- Total Bloch–Wigner volume of the four Whitehead tetrahedra at curve parameter `z`. -/
noncomputable def curveVolume (z : ℂ) : ℝ :=
  BlochWigner_lob z + BlochWigner_lob (z₂ z) + BlochWigner_lob (z₃ z) +
    BlochWigner_lob (z₄ z)

theorem D_z₃ (z : ℂ) (h0 : z ≠ 0) (h1 : z ≠ 1) :
    BlochWigner_lob (z₃ z) = BlochWigner_lob z := by
  rw [z₃, Ring.inverse_eq_inv', ← one_div]
  exact BlochWigner_lob_mobius_cycle z h0 h1

/-- Twist-knot volume in one variable: `V(w) = 2D(1 + w) + 2D(w)`. -/
noncomputable def twistVolume (w : ℂ) : ℝ :=
  2 * BlochWigner_lob (1 + w) + 2 * BlochWigner_lob w

end QOU.Transcendental.TwistFillingVolume
