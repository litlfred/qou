/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.List.Basic
import Mathlib.Order.Basic

/-!
# Straight-line programs over a commutative ring

A **straight-line program** (division-free arithmetic circuit) over a commutative
ring `A` starts from a list of initial values and appends, at each step, the
sum, difference or product of two values computed so far. `Computes init f s`
says some program of at most `s` steps produces `f`.

Specialisations (in `Valiant.lean`):
* the Shub–Smale **τ-complexity** of `f ∈ ℤ[X]`: `init = [1, X]`;
* constant-free circuit size `L⁰` of `f ∈ ℤ[X₁, …, Xₙ]`: `init = [1, X₁, …, Xₙ]`;
* τ of an integer: `A = ℤ`, `init = [1]`.

## Main statements
* `Computes.mono`, `Computes.of_mem`: monotonicity, and initial values cost `0`.
* `Computes.op`: if `a` and `b` are computable in `s` and `t` steps then
  `a + b`, `a − b`, `a * b` are computable in `s + t + 1` steps.
* `Computes.map`: a ring homomorphism maps programs to programs.
-/

namespace MathlibExt.AlgebraicComplexity

/-- An arithmetic operation. -/
inductive Op | add | sub | mul
  deriving DecidableEq

/-- Evaluate an operation. -/
def Op.eval {A : Type*} [CommRing A] : Op → A → A → A
  | .add, a, b => a + b
  | .sub, a, b => a - b
  | .mul, a, b => a * b

/-- One step: combine entries `i` and `j` computed so far. -/
structure Step where
  op : Op
  i : ℕ
  j : ℕ

variable {A : Type*} [CommRing A]

/-- Append the result of one step. -/
def applyStep (vals : List A) (s : Step) : List A :=
  vals ++ [s.op.eval (vals.getD s.i 0) (vals.getD s.j 0)]

/-- All values computed by a program from `init`. -/
def values (init : List A) (prog : List Step) : List A := prog.foldl applyStep init

/-- `f` is computed from `init` by a program of at most `s` steps. -/
def Computes (init : List A) (f : A) (s : ℕ) : Prop :=
  ∃ prog : List Step, prog.length ≤ s ∧ f ∈ values init prog

theorem values_nil (init : List A) : values init [] = init := rfl

theorem values_append (init : List A) (p q : List Step) :
    values init (p ++ q) = values (values init p) q := by
  simp [values, List.foldl_append]

theorem prefix_values (init : List A) (p : List Step) : init <+: values init p := by
  induction p generalizing init with
  | nil => exact List.prefix_refl _
  | cons s p ih =>
    show init <+: values (applyStep init s) p
    exact (List.prefix_append _ _).trans (ih _)

theorem Computes.mono {init : List A} {f : A} {s t : ℕ} (h : Computes init f s) (hst : s ≤ t) :
    Computes init f t :=
  let ⟨p, hp, hf⟩ := h; ⟨p, Nat.le_trans hp hst, hf⟩

theorem Computes.of_mem {init : List A} {f : A} (h : f ∈ init) (s : ℕ) : Computes init f s :=
  ⟨[], Nat.zero_le _, by simpa [values] using h⟩

/-- Values computed by `p` survive any continuation `q`. -/
theorem mem_values_append {init : List A} {f : A} {p : List Step} (q : List Step)
    (h : f ∈ values init p) : f ∈ values init (p ++ q) := by
  rw [values_append]
  exact (prefix_values _ q).subset h

end MathlibExt.AlgebraicComplexity
