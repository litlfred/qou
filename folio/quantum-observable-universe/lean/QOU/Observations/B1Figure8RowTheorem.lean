import Mathlib.Algebra.Group.Defs

/-!
# B1 keystone at the figure-8 row: the statement

Compiled formalisation of `conj:b1-figure-8-row-theorem`, stated over any `[Zero R]` carrier
(`0` `ℝ` imports).
-/

namespace QOU.AppendixSurreals.B1Figure8RowTheorem

variable {R : Type*} [Zero R]

/-- Abstract context for `conj:b1-figure-8-row-theorem` over a `[Zero R]` carrier. -/
class B1Figure8RowContext (R : Type*) [Zero R] where
  /-- The Bloch-Wigner `D_2(z)` value (Faddeev volume) at the figure-8 shape parameter. -/
  bloch_wigner_4_1 : R
  /-- The Mikusinski filtration depth assigned to the figure-8 row. -/
  depth_4_1 : ℕ
  /-- Figure-8 row sits at depth 2 (Bloch-Suslin / Bloch-Wigner level). -/
  depth_eq_2 : depth_4_1 = 2
  /-- And the volume is non-zero (Murakami-Murakami). -/
  bloch_wigner_ne_zero : bloch_wigner_4_1 ≠ 0

/-- **Formal shadow of the conjecture (`conj:b1-figure-8-row-theorem`): stated, not
    proved.** The two conjuncts are the fields `depth_eq_2` and `bloch_wigner_ne_zero`
    of `B1Figure8RowContext`, which has no instance. Until 2026-12-15 this was a
    theorem that returned those two fields and so derived nothing; it is now the
    proposition it stated (owner card "Fix all 30 in batches now"; old text in
    fsh-guts/retired-lean/vacuous-batch4/). -/
-- Ref: [leitner2026] quantum-observable-universe/appendix-surreals/b1-figure-8-row-theorem.md
def b1_figure_8_row [ctx : B1Figure8RowContext R] : Prop :=
  ctx.depth_4_1 = 2 ∧ ctx.bloch_wigner_4_1 ≠ 0

end QOU.AppendixSurreals.B1Figure8RowTheorem
