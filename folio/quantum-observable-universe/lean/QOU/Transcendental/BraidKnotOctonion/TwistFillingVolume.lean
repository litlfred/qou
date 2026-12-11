import QOU.Transcendental.MassTheory.BlochWignerSymmetry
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
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingVolume

open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

/-- Total Bloch–Wigner volume of the four Whitehead tetrahedra at curve parameter `z`. -/
noncomputable def curveVolume (z : ℂ) : ℝ :=
  BlochWigner_lob z + BlochWigner_lob (z₂ z) + BlochWigner_lob (z₃ z) +
    BlochWigner_lob (z₄ z)

theorem D_z₃ (z : ℂ) (h0 : z ≠ 0) (h1 : z ≠ 1) :
    BlochWigner_lob (z₃ z) = BlochWigner_lob z :=
  BlochWigner_lob_mobius_cycle z h0 h1

theorem D_z₄ (z : ℂ) (h1 : z - 1 ≠ 0) (h2 : z - 1 ≠ 1) :
    BlochWigner_lob (z₄ z) = BlochWigner_lob (z - 1) := by
  have e : z₄ z = 1 - 1 / (z - 1) := by
    unfold z₄; field_simp; ring
  rw [e]
  exact BlochWigner_lob_mobius_cycle (z - 1) h1 h2

theorem D_z₂ (z : ℂ) (h1 : z - 1 ≠ 0) (h2 : 2 - z ≠ 0) :
    BlochWigner_lob (z₂ z) = BlochWigner_lob (z - 1) := by
  have hz2 : z₂ z ≠ 0 := by unfold z₂; exact one_div_ne_zero h2
  have hz21 : z₂ z ≠ 1 := by
    unfold z₂; intro h
    rw [div_eq_one_iff_eq h2] at h
    apply h1; linear_combination h
  have e : 1 - 1 / z₂ z = z - 1 := by unfold z₂; rw [one_div_one_div]; ring
  rw [← BlochWigner_lob_mobius_cycle (z₂ z) hz2 hz21, e]

/-- **`ΣD = 2D(z) + 2D(z − 1)`** on the Whitehead deformation curve. -/
theorem curveVolume_eq (z : ℂ) (h0 : z ≠ 0) (h1 : z ≠ 1) (h2 : z ≠ 2) :
    curveVolume z = 2 * BlochWigner_lob z + 2 * BlochWigner_lob (z - 1) := by
  have h1' : z - 1 ≠ 0 := sub_ne_zero.mpr h1
  have h2' : 2 - z ≠ 0 := by intro h; apply h2; linear_combination -h
  have h3 : z - 1 ≠ 1 := by intro h; apply h2; linear_combination h
  unfold curveVolume
  rw [D_z₃ z h0 h1, D_z₄ z h1' h3, D_z₂ z h1' h2']
  ring

/-- Twist-knot volume in one variable: `V(w) = 2D(1 + w) + 2D(w)`. -/
noncomputable def twistVolume (w : ℂ) : ℝ :=
  2 * BlochWigner_lob (1 + w) + 2 * BlochWigner_lob w

theorem curveVolume_eq_twistVolume (w : ℂ) (h0 : w ≠ -1) (h1 : w ≠ 0) (h2 : w ≠ 1) :
    curveVolume (1 + w) = twistVolume w := by
  rw [curveVolume_eq (1 + w) (by intro h; apply h0; linear_combination h)
    (by intro h; apply h1; linear_combination h)
    (by intro h; apply h2; linear_combination h)]
  unfold twistVolume
  congr 2
  ring_nf

end QOU.Transcendental.TwistFillingVolume
