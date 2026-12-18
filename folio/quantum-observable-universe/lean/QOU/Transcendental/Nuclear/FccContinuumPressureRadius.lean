import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.FccContinuumPressureRadius

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Continuum anchor for the pressure radius on the FCC graph: the archimedean step

The algebraic part of this module lives in `QOU.Core.FccContinuumPressureRadius` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `hasDerivAt_sin_mul` (kept with it, because their statements or proofs are analytic or use it: `radialMode`, `radialMode'`, `radialMode''`, `hasDerivAt_cos_mul`, `hasDerivAt_radialMode`, `hasDerivAt_radialMode'`, `radial_mode_eq`, `radialMode_swave`, `radial_mode_node`, `radial_mode_pos`, `ballRadius_eq`, `ballRadiusOf`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 hasDerivAt_sin_mul
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

namespace Quad

end Quad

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
  exact h.congr_deriv (by ring)

lemma hasDerivAt_cos_mul (k r : ℝ) :
    HasDerivAt (fun r => Real.cos (k * r)) (-Real.sin (k * r) * k) r := by
  have h := (Real.hasDerivAt_cos (k * r)).comp r ((hasDerivAt_id r).const_mul k)
  exact h.congr_deriv (by ring)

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

/-- **Algebra.** If `λ = 2 d² (π/R_b)²` then `R_b = π √2 · d / √λ`. A plain lemma: it carries no
claim about any site set. (This replaces the earlier class `BallMatching`, whose fields were free
reals tied only by this equation, so it had a trivial instance and asserted nothing.) -/
theorem ballRadius_eq {d lam Rb : ℝ} (hd : 0 < d) (hR : 0 < Rb)
    (hlam : lam = 2 * d ^ 2 * (Real.pi / Rb) ^ 2) :
    Rb = Real.pi * Real.sqrt 2 * d * (1 / Real.sqrt lam) := by
  have hs : Real.sqrt lam = Real.sqrt 2 * d * (Real.pi / Rb) := by
    rw [hlam, Real.sqrt_eq_iff_mul_self_eq_of_pos (by positivity)]
    have h2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    linear_combination (d * (Real.pi / Rb)) ^ 2 * h2
  rw [hs]
  have h2 : 0 < Real.sqrt 2 := by positivity
  field_simp

/-- Ball radius, in bond units, read from a lowest grounded mode `λ` of `12 I − Adj`:
`π √2 / √λ`. -/
noncomputable def ballRadiusOf (lam : ℝ) : ℝ := Real.pi * Real.sqrt 2 / Real.sqrt lam

/-- Volume-equivalent radius of `A` FCC cells, in bond units: `(3A / (4π√2))^{1/3}` (one cell has
volume `d³/√2`). -/
noncomputable def volRadius (A : ℕ) : ℝ := (3 * A / (4 * Real.pi * Real.sqrt 2)) ^ (1 / 3 : ℝ)

open QOU.Nuclear.PressureRadiusGrowth in
/-- **Conjecture (no instance): the surface band.** There are FCC clusters of every size
`3 ≤ A ≤ 120`, with all their neighbours present in `V`, whose ball radius exceeds the
volume radius by between `0.3` and `0.7` bonds.

Convention: `PressureRadiusGrowth.lam0` sums over ordered pairs, so when every neighbour of the
cluster lies in `V` it is twice the lowest eigenvalue of `12 I − Adj` grounded off the cluster;
hence the `/ 2`.

Not blind. Coulomb thread E15 (#10975, witness `ball-matching.witness.json`) measured the shift
`R_b − R_V` on the shell clusters as 0.61, 0.53, 0.48, 0.43, 0.40 at `A` = 3, 7, 15, 39, 120,
before this band was written. The shift drifts downward and has not settled at `A = 120`, so a
fixed offset is false and only this band is claimed. The class quantifies over clusters
existentially; it does not single out the shell clusters. -/
class FccBallBand (V : Type*) [Fintype V] [DecidableEq V] where
  pos : V → ℤ × ℤ × ℤ
  pos_inj : Function.Injective pos
  cluster : ℕ → Finset V
  card_cluster : ∀ A, A ≤ 120 → (cluster A).card = A
  nbrs_present : ∀ A, A ≤ 120 → ∀ i ∈ cluster A, ∀ e ∈ fccNN, ∃ j, pos j = pos i + e
  band : ∀ A, 3 ≤ A → A ≤ 120 →
    volRadius A + 3 / 10 ≤ ballRadiusOf (lam0 (fccW pos) (cluster A) / 2) ∧
      ballRadiusOf (lam0 (fccW pos) (cluster A) / 2) ≤ volRadius A + 7 / 10

/-- `4.44 < π √2 < 4.45`. -/
theorem pi_sqrt_two_bounds : 4.44 < Real.pi * Real.sqrt 2 ∧ Real.pi * Real.sqrt 2 < 4.45 := by
  have hlo : (1.4142 : ℝ) < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hhi : Real.sqrt 2 < 1.4143 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  constructor <;> nlinarith
