/-
Second moment of a lattice orbital from its three-term recurrence (audit
2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature §6).

An orbital `f` on a lattice `x k`, normalised against weights `w k`, whose neighbours are
orthogonal to it and which obeys `x k ² f k = a f k − b (f (k−1) + f (k+1))`, has mean
square radius exactly `a`. For the Hahn–Exton q-Bessel orbital `J_ν(p^k; p²)` on the
Jackson lattice `x k = p^k`, weight `p^{2k}`, the inputs are the Koornwinder–Swarttouw
orthogonality and the Hahn–Exton q-difference equation with `a = 1 + p^{2ν}`,
`b = p^ν` (literature, not proved here; checked numerically to 40 digits by the probe in
`computations/probes/coulomb_same_lattice_radius/`).

Consequence: on one shared lattice with no index shift, the 0p orbital (ν = 3/2) has mean
square radius `1 + p³`, below the 0s value `1 + p` for every `0 < p < 1`. So the 0p orbital
sits INSIDE the 0s one at every q > 1, not only at q₀. No numerical value is used.
-/
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic
import QOU.Core.LatticeOrbitalMoment

namespace QOU.Nuclear.LatticeOrbitalMoment

/-! Archimedean step: T3 `second_moment`. The remaining 2 statement(s) of this file are one per module in the `LatticeOrbitalMoment/` chain; import `QOU.Transcendental.Nuclear.LatticeOrbitalMoment.POrbitalInsideS` for all of them. -/

/-- The literature inputs for an orbital on a lattice: normalisation, orthogonality to its
two lattice neighbours, and the three-term recurrence. -/
structure LatticeOrbital (w x f : ℤ → ℝ) (a b : ℝ) : Prop where
  norm : HasSum (fun k => w k * f k ^ 2) 1
  orth_pred : HasSum (fun k => w k * f k * f (k - 1)) 0
  orth_succ : HasSum (fun k => w k * f k * f (k + 1)) 0
  recur : ∀ k, x k ^ 2 * f k = a * f k - b * (f (k - 1) + f (k + 1))

/-- **Second moment.** The mean square radius of the orbital is the diagonal coefficient `a`. -/
theorem second_moment {w x f : ℤ → ℝ} {a b : ℝ} (h : LatticeOrbital w x f a b) :
    HasSum (fun k => w k * x k ^ 2 * f k ^ 2) a := by
  have hs := (h.norm.mul_left a).sub ((h.orth_pred.add h.orth_succ).mul_left b)
  have hv : a * 1 - b * (0 + 0) = a := by ring
  rw [hv] at hs
  refine hs.congr_fun ?_
  intro k
  linear_combination (w k * f k) * h.recur k


end QOU.Nuclear.LatticeOrbitalMoment
