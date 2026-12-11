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

namespace QOU.Nuclear.LatticeOrbitalMoment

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

/-- With the q-Bessel coefficients `a = 1 + p^m` (`m = 2ν`), a larger `ν` gives a strictly
smaller mean square radius when `0 < p < 1`. -/
theorem msr_strictAnti {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) {m m' : ℕ} (hm : m < m') :
    1 + p ^ m' < 1 + p ^ m := by
  have := pow_lt_pow_right_of_lt_one₀ hp0 hp1 hm
  linarith

/-- **0p inside 0s.** On one shared lattice with no index shift, the rms radius ratio of the
0p orbital (`ν = 3/2`) to the 0s orbital (`ν = 1/2`) is `√((1+p³)/(1+p)) < 1`. -/
theorem rms_ratio_p_over_s_lt_one {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) :
    Real.sqrt ((1 + p ^ 3) / (1 + p)) < 1 := by
  have hlt : 1 + p ^ 3 < 1 + p ^ 1 := msr_strictAnti hp0 hp1 (by norm_num)
  rw [pow_one] at hlt
  have hpos : (0 : ℝ) < 1 + p := by linarith
  rw [Real.sqrt_lt' one_pos, one_pow, div_lt_one hpos]
  exact hlt

/-- The same ratio from two orbitals meeting the hypotheses: their mean square radii are
`1 + p` and `1 + p³`, so the 0p rms radius is the smaller one. -/
theorem p_orbital_inside_s {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) {w x fs fp : ℤ → ℝ} {bs bp : ℝ}
    (hs : LatticeOrbital w x fs (1 + p) bs) (hpo : LatticeOrbital w x fp (1 + p ^ 3) bp) :
    ∃ Ms Mp : ℝ, HasSum (fun k => w k * x k ^ 2 * fs k ^ 2) Ms ∧
      HasSum (fun k => w k * x k ^ 2 * fp k ^ 2) Mp ∧ Mp < Ms :=
  ⟨_, _, second_moment hs, second_moment hpo, by
    have := msr_strictAnti hp0 hp1 (show 1 < 3 by norm_num); simpa using this⟩

end QOU.Nuclear.LatticeOrbitalMoment
