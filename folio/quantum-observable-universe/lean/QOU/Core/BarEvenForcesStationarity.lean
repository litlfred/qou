import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
# Bar-evenness forces stationarity at `q = 1` — so the holonomy `t²` test is a
# bar-symmetry test

Bean `qou-pdix` (child of `qou-cds1`).

Entry (6) of that bean records a **tension with the convention-D ruling**: the
single-wrap phase under convention C matches a Kohno–Drinfeld holonomy angle
`c·ln q` through order `t²` in `q = 1 + t`, while under convention D it does
not.  This file proves the link that turns that tension into a restatement.

The chain, of which link 3 is the content here:

1. `α = (z − 1)·h/2` with `h = q − q⁻¹` has `t²` coefficient exactly
   `1/4 + z'(1)`.
2. A constant-residue holonomy angle is a multiple of `ln q` (Kohno–Drinfeld
   fixes the scale: `ħ = 2 ln q`), and with `c` pinned at `t¹` its `t²`
   coefficient is `1/4`.  So `α` is second-order logarithmic **iff `z'(1) = 0`**.
3. **`z` bar-even ⟹ `z'(1) = 0`.**  ← proved below, for an arbitrary function.
4. `z_C = √q/(q+1)` is bar-even; `z_D = q³/(q²+1)` is not, with `z_D'(1) = 1`.

**Consequence (the reason this file exists).** Convention C passes the `t²`
holonomy test *because it is bar-invariant*, and D fails it *because it is not*.
That is not independent evidence against the 2026-08-15 ruling — it is the
already-known non-bar-evenness of `z_D` in holonomy language.  `DFrameBarAction`
in this same namespace proves the stronger form (the whole bar *action* changes
shape: affine reflection under C, multiplicative under D).

**Corollary for route 5.**  The branch-3 acceptance test's first part
("reproduce `α` through `t²`") has **no discriminating power**: any construction
over a bar-even `z` passes it automatically and any over `z_D` fails it
automatically, whatever the construction is.  It tests the Markov parameter, not
the holonomy hypothesis.

Note the theorem below needs no hypothesis about *which* function `z` is — only
that `q = 1` is the fixed point of `q ↦ q⁻¹`.  That is what makes the corollary
about acceptance-test part 1 airtight rather than a property of two examples.

Companion probe: `computations/qbeta/qbeta_holonomy_t2_is_a_bar_symmetry_test_probe.py`
(11/11, exact ℚ(q) and ℚ(√q)).
-/

/-!
# BarEvenForcesStationarity

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.BarEvenForcesStationarity`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.QBeta.BarEven

/-- The Markov parameter of **convention C**, in the square-root variable
`u = √q`: `z_C = u/(u²+1)`.  Written this way it is manifestly invariant under
`u ↦ u⁻¹`, which is the bar involution. -/
noncomputable def zC (u : ℝ) : ℝ := u / (u ^ 2 + 1)

/-- The Markov parameter of **convention D**: `z_D = q³/(q²+1)`. -/
noncomputable def zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- **`z_D` is NOT bar-even**: at `q = 2` it takes the value `8/5` while
`z_D(1/2) = (1/8)/(5/4) = 1/10`. -/
theorem zD_not_barEven : zD (2 : ℝ)⁻¹ ≠ zD 2 := by
  unfold zD; norm_num

end QOU.QBeta.BarEven
