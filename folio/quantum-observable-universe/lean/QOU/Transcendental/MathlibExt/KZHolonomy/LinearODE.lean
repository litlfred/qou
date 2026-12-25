import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.ODE.ExistUnique

/-!
# Linear ODEs `U' = X U` in a Banach algebra on `[0,1]`

Let `A` be a complete normed `ℝ`-algebra and `X : ℝ → A` continuous on `[0,1]`.
We prove that the linear initial value problem `U' = X U`, `U 0 = 1`, has a
(unique) solution on `[0,1]` — the *fundamental solution* or path-ordered
exponential of `X` — and that its values are units of `A`.

The argument is carried out first for a general linear field `W' = B t (W t)`
with `B : ℝ → (E →L[ℝ] E)` continuous on `[0,1]` in a Banach space `E`:

* **Uniqueness** follows from Grönwall's inequality
  (`ODE_solution_unique_of_mem_Icc_right`), since `B t` is `‖B t‖`-Lipschitz and
  `‖B t‖` is bounded on the compact interval.
* **Existence** is global: Picard–Lindelöf gives a solution on any subinterval
  `[s, s']` of length `≤ 1/(2C)` (where `‖B t‖ ≤ C`) from *any* initial value,
  because the field is linear (take the ball radius `‖x₀‖ + 1`).  Gluing finitely
  many such pieces covers `[0,1]`.

Specialising `B t = X t * ·` gives the fundamental solution.  Invertibility:
the solution `L` of `L' = -(L X)`, `L 0 = 1` (again a linear field, by right
multiplication) satisfies `(L U)' = 0`, so `L U = 1`; and `Z = U L` solves
`Z' = X Z - Z X` with `Z 0 = 1`, as does the constant `1`, so `U L = 1`.

Archimedean step: T3 `hasDerivWithinAt_Ici_of_Icc`. The remaining 10 statement(s) of this file are one per module in the `LinearODE/` chain; import `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolIsUnit` for all of them.

-/

open Set NNReal

namespace KZHolonomy

section General

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

omit [CompleteSpace E] in
/-- Restrict a derivative within `Icc 0 1` to a derivative within `Ici t` for `t ∈ Ico 0 1`. -/
lemma hasDerivWithinAt_Ici_of_Icc {f : ℝ → E} {f' : E} {t : ℝ} (ht : t ∈ Ico (0:ℝ) 1)
    (h : HasDerivWithinAt f f' (Icc 0 1) t) : HasDerivWithinAt f f' (Ici t) t := by
  have hmem : Icc (0:ℝ) 1 ∈ nhdsWithin t (Ici t) :=
    Filter.mem_of_superset (Icc_mem_nhdsGE ht.2) (Icc_subset_Icc_left ht.1)
  exact (hasDerivWithinAt_inter' hmem).1 (h.mono inter_subset_right)


end General
end KZHolonomy
