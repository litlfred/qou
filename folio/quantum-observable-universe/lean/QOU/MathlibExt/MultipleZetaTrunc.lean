import MathlibExt.MultipleZeta
import Mathlib.Basic.Real.Basic

/-!
# Truncated multiple zeta sums over `ℝ`

**Algebraic part, moved out of `QOU.Transcendental.MathlibExt.MultipleZetaReal`**
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration
keeps its old name and namespace (`MZV`). `zetaTrunc` is the real specialisation of the finite
sum `zetaTruncField` of `MathlibExt.MultipleZeta`; what is here is finite: the recursion, the
positivity and monotonicity in `N`, and the finite stuffle relation. The convergence of
`zetaTrunc l N` as `N → ∞` (the real `ciSup` value `mzv`) is the archimedean step and stays in
the transcendental module.

No `sorry`, no axiom, no empirical input.
-/

namespace MZV

open Finset

/-- Real specialisation `ζ_N(s)` of `zetaTruncField`. -/
noncomputable abbrev zetaTrunc : List ℕ → ℕ → ℝ := zetaTruncField (K := ℝ)

@[simp] theorem zetaTrunc_nil (N : ℕ) : zetaTrunc [] N = 1 := rfl

theorem zetaTrunc_cons (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTrunc (s :: l) N = ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n := rfl

@[simp] theorem zetaTrunc_cons_zero (s : ℕ) (l : List ℕ) : zetaTrunc (s :: l) 0 = 0 :=
  zetaTruncField_cons_zero s l

theorem zetaTrunc_cons_succ (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTrunc (s :: l) (N + 1) =
      zetaTrunc (s :: l) N + (1 / ((N : ℝ) + 1) ^ s) * zetaTrunc l N :=
  zetaTruncField_cons_succ s l N

theorem zetaTrunc_nonneg (l : List ℕ) (N : ℕ) : 0 ≤ zetaTrunc l N :=
  zetaTruncField_nonneg l N

theorem zetaTrunc_monotone (l : List ℕ) : Monotone (zetaTrunc l) :=
  zetaTruncField_monotone l

/-- **The stuffle relation for truncated sums**: `ζ_N(u) ζ_N(v) = ∑_{w ∈ u ∗ v} ζ_N(w)`. -/
theorem zetaTrunc_mul (N : ℕ) (u v : List ℕ) :
    zetaTrunc u N * zetaTrunc v N = ((stuffle u v).map fun w => zetaTrunc w N).sum :=
  zetaTruncField_mul N u v

theorem zetaTrunc_singleton (s N : ℕ) :
    zetaTrunc [s] N = ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s := by
  simp [zetaTrunc_cons]

end MZV
