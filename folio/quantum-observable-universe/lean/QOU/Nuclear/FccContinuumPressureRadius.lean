import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Continuum anchor for the pressure radius on the FCC graph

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

**Conjecture `BallMatching` (no instance).** The lowest grounded graph mode equals the continuum
ball value, `λ₀ = 2 d² (π/R_b)²`. Conditional on it, `ballRadius_eq` gives `R_b = π √2 · d · R_Q`,
and `pi_sqrt_two_bounds` gives `4.44 < π √2 < 4.45`. This is the analytic H1 anchor of the
Coulomb thread (E11). It accounts for 4.44 of the ×4.6 gap of PR #10975 §E10. The conjecture is a
continuum and ball approximation: an `A`-site cluster is neither. No measured value enters.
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

/-- The s-wave `u(r) = sin(k r)/r`. -/
noncomputable def radialMode (k r : ℝ) : ℝ := Real.sin (k * r) / r

/-- Its first derivative, `k cos(k r)/r − sin(k r)/r²`. -/
noncomputable def radialMode' (k r : ℝ) : ℝ := k * Real.cos (k * r) / r - Real.sin (k * r) / r ^ 2

/-- Its second derivative. -/
noncomputable def radialMode'' (k r : ℝ) : ℝ :=
  -k ^ 2 * Real.sin (k * r) / r - 2 * k * Real.cos (k * r) / r ^ 2 + 2 * Real.sin (k * r) / r ^ 3

lemma hasDerivAt_sin_mul (k r : ℝ) :
    HasDerivAt (fun r => Real.sin (k * r)) (Real.cos (k * r) * k) r := by
  have h := (Real.hasDerivAt_sin (k * r)).comp r ((hasDerivAt_id r).const_mul k)
  simpa using h

lemma hasDerivAt_cos_mul (k r : ℝ) :
    HasDerivAt (fun r => Real.cos (k * r)) (-Real.sin (k * r) * k) r := by
  have h := (Real.hasDerivAt_cos (k * r)).comp r ((hasDerivAt_id r).const_mul k)
  simpa using h

theorem hasDerivAt_radialMode (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    HasDerivAt (radialMode k) (radialMode' k r) r := by
  have h := (hasDerivAt_sin_mul k r).div (hasDerivAt_id r) hr
  have hf : radialMode k = (fun t => Real.sin (k * t)) / id := by
    funext t; simp [radialMode]
  rw [hf]
  convert h using 1
  simp only [radialMode', id]
  field_simp

theorem hasDerivAt_radialMode' (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    HasDerivAt (radialMode' k) (radialMode'' k r) r := by
  have h1 := ((hasDerivAt_cos_mul k r).const_mul k).div (hasDerivAt_id r) hr
  have h2 := (hasDerivAt_sin_mul k r).div ((hasDerivAt_id r).pow 2) (pow_ne_zero 2 hr)
  have h := h1.sub h2
  have hf : radialMode' k =
      (fun y => k * Real.cos (k * y)) / id - (fun t => Real.sin (k * t)) / id ^ 2 := by
    funext t; simp [radialMode', mul_div_assoc]
  rw [hf]
  convert h using 1
  simp only [radialMode'', id, Pi.pow_apply]
  field_simp
  ring

/-- **The s-wave equation.** `u'' + (2/r) u' = −k² u` for `r ≠ 0`. -/
theorem radial_mode_eq (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    radialMode'' k r + 2 / r * radialMode' k r = -k ^ 2 * radialMode k r := by
  simp only [radialMode'', radialMode', radialMode]
  field_simp
  ring

/-- The two derivative statements and the s-wave equation together. -/
theorem radialMode_swave (k : ℝ) {r : ℝ} (hr : r ≠ 0) :
    HasDerivAt (radialMode k) (radialMode' k r) r ∧
      HasDerivAt (radialMode' k) (radialMode'' k r) r ∧
      radialMode'' k r + 2 / r * radialMode' k r = -k ^ 2 * radialMode k r :=
  ⟨hasDerivAt_radialMode k hr, hasDerivAt_radialMode' k hr, radial_mode_eq k hr⟩

/-- With `k = π/R_b` the mode vanishes at the ball radius. -/
theorem radial_mode_node {Rb : ℝ} (hRb : Rb ≠ 0) : radialMode (Real.pi / Rb) Rb = 0 := by
  simp [radialMode, div_mul_cancel₀ Real.pi hRb]

/-- With `k = π/R_b` the mode is positive on `(0, R_b)`: it is nodeless. -/
theorem radial_mode_pos {Rb r : ℝ} (hr : 0 < r) (hrR : r < Rb) :
    0 < radialMode (Real.pi / Rb) r := by
  have hRb : 0 < Rb := hr.trans hrR
  have h1 : 0 < Real.pi / Rb * r := by positivity
  have h2 : Real.pi / Rb * r < Real.pi := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ hRb]
    exact mul_lt_mul_of_pos_left hrR Real.pi_pos
  exact div_pos (Real.sin_pos_of_pos_of_lt_pi h1 h2) hr

/-! ## Conjecture and consequence -/

/-- **Conjecture (no instance).** The lowest grounded mode `lam0` of a site set with bond length
`d` equals the continuum value of a ball of radius `Rb`: `−2 d² ∇²` with eigenvalue `(π/R_b)²`. -/
class BallMatching where
  d : ℝ
  d_pos : 0 < d
  lam0 : ℝ
  Rb : ℝ
  Rb_pos : 0 < Rb
  lam0_eq : lam0 = 2 * d ^ 2 * (Real.pi / Rb) ^ 2

/-- Conditional on `BallMatching`: `R_b = π √2 · d · R_Q`, with `R_Q = 1/√λ₀`. -/
theorem ballRadius_eq [h : BallMatching] :
    h.Rb = Real.pi * Real.sqrt 2 * h.d * (1 / Real.sqrt h.lam0) := by
  have hd := h.d_pos
  have hR := h.Rb_pos
  have hs : Real.sqrt h.lam0 = Real.sqrt 2 * h.d * (Real.pi / h.Rb) := by
    rw [h.lam0_eq, Real.sqrt_eq_iff_mul_self_eq_of_pos (by positivity)]
    have h2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    linear_combination (h.d * (Real.pi / h.Rb)) ^ 2 * h2
  rw [hs]
  have h2 : 0 < Real.sqrt 2 := by positivity
  field_simp

/-- `4.44 < π √2 < 4.45`. -/
theorem pi_sqrt_two_bounds : 4.44 < Real.pi * Real.sqrt 2 ∧ Real.pi * Real.sqrt 2 < 4.45 := by
  have hlo : (1.4142 : ℝ) < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hhi : Real.sqrt 2 < 1.4143 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  constructor <;> nlinarith
