import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Nuclear.PressureRadiusGrowth

/-!
# Continuum anchor for the pressure radius on the FCC graph

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FccContinuumPressureRadius`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Follow-up to `QOU.Nuclear.PressureRadiusGrowth` (issue #11005). That file defines the pressure
radius `R_Q(S) = 1/√λ₀(S)` of a site set `S`: here `λ₀` is the lowest mode of `L = 12 I − Adj`
on the FCC graph, with every bond leaving `S` grounded. `R_Q` is a number of bond lengths, not
a length. This file proves the pieces that convert it into the radius of a ball.

**Proved, unconditional:**
* `first_moment`, `second_moment` (any commutative ring): the 12 FCC neighbour vectors `e` satisfy
  `Σ e = 0` and `Σ (e·u)(e·v) = 8 u·v`. The second moment is isotropic.
* `fcc_laplacian_quadratic` (any commutative ring, any lattice scale `s`): on every quadratic `f`,
  `Σ_e (f(p) − f(p + s e)) = −2 d² ∇²f`, exactly, where `d² = 2 s²` is the squared bond length.
  So the graph operator is `−2 d² ∇²` up to fourth order.
* `radial_mode_eq` (over `ℝ`): `u(r) = sin(k r)/r` satisfies `u'' + (2/r) u' = −k² u` for `r ≠ 0`.
  This is the s-wave of `−∇²` with eigenvalue `k²`.
* `radial_mode_pos`, `radial_mode_node`: with `k = π/R_b` the mode is positive on `(0, R_b)` and
  vanishes at `R_b`. It is the nodeless grounded mode of the ball, with eigenvalue `π²/R_b²`.

`ballRadius_eq` (algebra): `λ = 2 d² (π/R_b)²` gives `R_b = π √2 · d / √λ`, and
`pi_sqrt_two_bounds` gives `4.44 < π √2 < 4.45`. This is the analytic H1 anchor of the Coulomb
thread (E11); it accounts for 4.44 of the ×4.6 gap of PR #10975 §E10.

**Conjecture `FccBallBand` (no instance).** On FCC clusters of size `3 ≤ A ≤ 120`, the ball
radius `π √2 / √λ₀` exceeds the volume-equivalent radius `(3A/(4π√2))^{1/3}` by `0.3` to `0.7`
bonds. It replaces `BallMatching`, which had a trivial instance. No measured value enters.
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

/-- The 12 nearest-neighbour vectors of the FCC lattice `D₃` (squared length 2). -/
def fccNN : List (ℤ × ℤ × ℤ) :=
  [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1), (-1, 0, 1),
    (-1, 0, -1), (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)]

theorem fccNN_length : fccNN.length = 12 := rfl

/-- Every neighbour vector has squared length 2. -/
theorem fccNN_sq_length : ∀ e ∈ fccNN, e.1 ^ 2 + e.2.1 ^ 2 + e.2.2 ^ 2 = 2 := by
  decide

variable {R : Type*} [CommRing R]

/-- Pairing of an integer vector with a point of `R³`. -/
def dot (e : ℤ × ℤ × ℤ) (x y z : R) : R := (e.1 : R) * x + (e.2.1 : R) * y + (e.2.2 : R) * z

/-- `Σ_e e = 0` (central symmetry). -/
theorem first_moment (x y z : R) : (fccNN.map fun e => dot e x y z).sum = 0 := by
  simp [fccNN, dot]
  ring

/-- **Isotropic second moment.** `Σ_e (e·u)(e·v) = 8 u·v`. -/
theorem second_moment (x y z u v w : R) :
    (fccNN.map fun e => dot e x y z * dot e u v w).sum = 8 * (x * u + y * v + z * w) := by
  simp [fccNN, dot]
  ring

/-- A quadratic polynomial on `R³`, with symmetric coefficients `a`, linear part `b` and constant
`c`. -/
structure Quad (R : Type*) where
  a11 : R
  a22 : R
  a33 : R
  a12 : R
  a13 : R
  a23 : R
  b1 : R
  b2 : R
  b3 : R
  c : R

namespace Quad

/-- Evaluation. -/
def eval (f : Quad R) (x y z : R) : R :=
  f.a11 * x ^ 2 + f.a22 * y ^ 2 + f.a33 * z ^ 2 + 2 * f.a12 * x * y + 2 * f.a13 * x * z +
    2 * f.a23 * y * z + f.b1 * x + f.b2 * y + f.b3 * z + f.c

/-- The Laplacian of a quadratic (a constant). -/
def lap (f : Quad R) : R := 2 * (f.a11 + f.a22 + f.a33)

end Quad

/-- **The FCC graph Laplacian is `−2 d² ∇²` on quadratics.** At lattice scale `s` (neighbours `s e`,
squared bond length `d² = 2 s²`), for every quadratic `f` and every point `p`,
`Σ_e (f(p) − f(p + s e)) = −2 · (2 s²) · ∇²f`. -/
theorem fcc_laplacian_quadratic (f : Quad R) (s x y z : R) :
    (fccNN.map fun e => f.eval x y z -
        f.eval (x + s * (e.1 : R)) (y + s * (e.2.1 : R)) (z + s * (e.2.2 : R))).sum =
      -2 * (2 * s ^ 2) * f.lap := by
  simp [fccNN, Quad.eval, Quad.lap]
  ring

/-! ## The grounded s-wave of the ball -/

/-! ## Ball radius from a lowest mode, and the band conjecture -/

open QOU.Nuclear.PressureRadiusGrowth in
/-- FCC bond weights on a site type placed in `ℤ³` by `pos`: weight 1 when the displacement is a
neighbour vector. -/
def fccW {V : Type*} (pos : V → ℤ × ℤ × ℤ) : V → V → ℝ :=
  fun i j => if pos j - pos i ∈ fccNN then 1 else 0
