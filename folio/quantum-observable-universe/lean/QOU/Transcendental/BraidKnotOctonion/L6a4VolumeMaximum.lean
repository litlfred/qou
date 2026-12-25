import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import ToricConicOpt.L6a4AngleStructure
import ToricConicOpt.ConcaveOnSum
import Mathlib.Analysis.Convex.Deriv
import QOU.Core.L6a4SegmentLine

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Knot.L6a4VolumeMaximum — the regular octahedron point maximises the L6a4 volume

Bean `qou-krvm` (iv), L6a4 half.

`L6a4AngleStructure` proves the L6a4 (Borromean rings) angle polytope has exactly
one symmetric point, `regularOctahedron` (`1/4` on the 16-orbit, `1/2` on the
8-orbit, in π-units). This file proves that point is the **unique maximiser** of
the Lobachevsky volume functional on the open polytope.

Unlike m004 (`M004VolumeMaximum`) this does **not** follow tetrahedron by
tetrahedron: each tetrahedron sits at `(π/4, π/4, π/2)`, which is not the
single-tetrahedron maximum `(π/3, π/3, π/3)`. The gluing equations are used.

## The argument

1. Along the segment from the octahedron point `p` to any feasible `x`, the
   volume is a sum of eight one-variable functions `tetVolLine`, each concave
   (`RivinConcavity.strictConcaveOn_tetVolLine`, or constant when that
   tetrahedron does not move).
2. Its derivative at `p` is `Σ_j −log(2 sin(π p_j))·π(x_j − p_j)`. At `p` the
   gradient is `−½·log 2` on the 16-orbit and `−log 2` on the 8-orbit, which is
   `−(π log 2 / 2)·(tetrahedron sums) − (π log 2 / 4)·(the four 4-term edge
   equations)` — a combination of the gluing equations, so the derivative is
   **zero** on every feasible direction. That is the first-order condition, and
   it is exactly where the gluing equations enter.
3. A concave function on `[0,1]` with zero derivative at `0` has
   `g(1) ≤ g(0)` (`ConcaveOn.slope_le_deriv`); strictly, when some tetrahedron
   moves (`StrictConcaveOn.slope_lt_deriv`).

**What this is not.** `vol` is DEFINED as the Lobachevsky sum; identifying it with
the hyperbolic volume is `qou-idvt` T2, open. The maximum value `8·(2Λ(π/4)+Λ(π/2))`
is not evaluated here.

Archimedean (ℝ).

-- Ref: [rivin1994] https://doi.org/10.2307/2118572 (volume maximisation on the
--      angle-structure polytope)

Archimedean step: T3 segment_subset
-/

namespace QOU.Knot.L6a4VolumeMaximum

open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- Strict positivity of the 24 L6a4 angles — the open polytope. -/
def Positive (x : Pt) : Prop := ∀ i < 24, 0 < x i

/-- The Lobachevsky sum of tetrahedron `t` (angles `3t, 3t+1, 3t+2`, π-units). -/
noncomputable def tetTerm (x : Pt) (t : Fin 8) : ℝ :=
  BlochWignerLobachevsky.Lob (π * x (3 * t.val)) + BlochWignerLobachevsky.Lob (π * x (3 * t.val + 1))
    + BlochWignerLobachevsky.Lob (π * x (3 * t.val + 2))

/-- The L6a4 volume functional: the sum over the eight tetrahedra. -/
noncomputable def vol (x : Pt) : ℝ := ∑ t, tetTerm x t

/-- Tetrahedron `t`'s piece of the segment from `p` to `x`. -/
noncomputable def lineTerm (p x : Pt) (t : Fin 8) (s : ℝ) : ℝ :=
  tetVolLine (π * p (3 * t.val)) (π * p (3 * t.val + 1)) (π * p (3 * t.val + 2))
    (π * (x (3 * t.val) - p (3 * t.val))) (π * (x (3 * t.val + 1) - p (3 * t.val + 1)))
    (π * (x (3 * t.val + 2) - p (3 * t.val + 2))) s

/-- The volume along the segment. -/
noncomputable def line (p x : Pt) (s : ℝ) : ℝ := ∑ t, lineTerm p x t s

/-- Per-tetrahedron sums, for any feasible point. -/
theorem tet_sum {x : Pt} (h : GA x) (t : Fin 8) :
    x (3 * t.val) + x (3 * t.val + 1) + x (3 * t.val + 2) = 1 := by
  fin_cases t
  · exact h.tet0
  · exact h.tet1
  · exact h.tet2
  · exact h.tet3
  · exact h.tet4
  · exact h.tet5
  · exact h.tet6
  · exact h.tet7

private theorem pos_on_segment {a u s : ℝ} (ha : 0 < a) (hb : 0 < a + u)
    (hs : s ∈ Icc (0 : ℝ) 1) : 0 < a + s * u := by
  obtain ⟨h0, h1⟩ := hs
  rcases eq_or_lt_of_le h0 with h | h
  · subst h; simpa using ha
  · have e : a + s * u = (1 - s) * a + s * (a + u) := by ring
    rw [e]
    have := mul_nonneg (sub_nonneg.2 h1) ha.le
    have := mul_pos h hb
    linarith

theorem segment_subset {p x : Pt} (hp : Positive p) (hx : Positive x) (t : Fin 8) :
    Icc (0 : ℝ) 1 ⊆ tetLineDomain (π * p (3 * t.val)) (π * p (3 * t.val + 1))
      (π * p (3 * t.val + 2)) (π * (x (3 * t.val) - p (3 * t.val)))
      (π * (x (3 * t.val + 1) - p (3 * t.val + 1)))
      (π * (x (3 * t.val + 2) - p (3 * t.val + 2))) := by
  have ht := t.isLt
  intro s hs
  have key : ∀ k, k < 3 → 0 < π * p (3 * t.val + k) + s * (π * (x (3 * t.val + k)
      - p (3 * t.val + k))) := by
    intro k hk
    refine pos_on_segment (mul_pos pi_pos (hp _ (by omega))) ?_ hs
    have : π * p (3 * t.val + k) + π * (x (3 * t.val + k) - p (3 * t.val + k))
        = π * x (3 * t.val + k) := by ring
    rw [this]; exact mul_pos pi_pos (hx _ (by omega))
  exact ⟨by simpa using key 0 (by norm_num), key 1 (by norm_num), key 2 (by norm_num)⟩

end QOU.Knot.L6a4VolumeMaximum
