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

Archimedean step: T3 `hasDerivAt_sin_mul`. The remaining 9 statement(s) of this file are one per module in the `FccContinuumPressureRadius/` chain; import `QOU.Transcendental.Nuclear.FccContinuumPressureRadius.PiSqrtTwoBounds` for all of them.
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

