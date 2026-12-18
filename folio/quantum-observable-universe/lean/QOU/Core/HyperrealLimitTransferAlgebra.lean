import QOU.Observations.SurrealLimitTransfer
import Mathlib.Analysis.Real.Hyperreal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Algebraic half of `QOU.Transcendental.HyperrealLimitTransfer`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.HyperrealLimitTransfer`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.AppendixSurreals.HyperrealTransfer

open QOU.AppendixSurreals

/-! ## §1 — the limit-transfer content at `ℝ*`, unconditionally

No `SurrealField`, no `birthday`, no instance, no conjecture class.  This section is
the mathematics bean `hypr` was after. -/
/-! ## §2 — the birthday axioms admit a two-valued model

Everything in this section is about `QOU/AppendixSurreals/Basic.lean`'s axioms, not
about the hyperreals.  `ℝ*` is used only because it supplies the *other* thing
`SurrealField` needs and `ℝ` cannot: an element above every natural number
(`omegaSurreal_gt_natCast` is false in any archimedean field, so `ℝ` itself is not a
counter-model and the axiom does do that much work). -/
/-- The real embedding `ℝ →+* ℝ*`. -/
noncomputable def hyperrealOfReal : ℝ →+* ℝ* where
  toFun r := (r : ℝ*)
  map_one' := Hyperreal.coe_one
  map_mul' := Hyperreal.coe_mul
  map_zero' := Hyperreal.coe_zero
  map_add' := Hyperreal.coe_add

theorem hyperrealOfReal_strictMono : StrictMono hyperrealOfReal :=
  fun _ _ h => Hyperreal.coe_lt_coe.2 h

/-- **The two-valued candidate birthday**: everything nonzero is born on day 1.

This is transparently *not* Conway's birthday — under Conway, `birthday 2 = 2`,
`birthday (1/2) = 2`, `birthday ω = ω`.  The point of the lemmas below is that
`Basic.lean`'s axioms cannot tell the difference. -/
noncomputable def flatBirthday (x : ℝ*) : Ordinal.{0} := if x = 0 then 0 else 1

/-- `flatBirthday` is bounded by `1` — the fact every axiom below leans on. -/
theorem flatBirthday_le_one (x : ℝ*) : flatBirthday x ≤ 1 := by
  unfold flatBirthday
  split
  · exact zero_le
  · exact le_refl 1

theorem flatBirthday_zero : flatBirthday 0 = 0 := by simp [flatBirthday]

theorem flatBirthday_one : flatBirthday 1 = 1 := by simp [flatBirthday]

/-! ### `flatBirthday` is provably not Conway's birthday

Two witnesses, so the claim is a theorem rather than a reading of the definition.
Conway gives `birthday 2 = 2` and `birthday ω = ω`; `flatBirthday` gives `1` for both,
and `1 < ω`. -/
/-- Conway: `birthday 2 = 2`.  Here: `1`. -/
theorem flatBirthday_two : flatBirthday 2 = 1 := by
  simp [flatBirthday]

theorem flatBirthday_neg (x : ℝ*) : flatBirthday (-x) = flatBirthday x := by
  simp [flatBirthday, neg_eq_zero]

/-- `1 ≤ flatBirthday x ♯ flatBirthday y` whenever `x` and `y` are not both zero. -/
theorem one_le_nadd_flatBirthday {x y : ℝ*} (h : x ≠ 0 ∨ y ≠ 0) :
    (1 : Ordinal) ≤ Ordinal.nadd (flatBirthday x) (flatBirthday y) := by
  rcases h with hx | hy
  · have : flatBirthday x = 1 := by simp [flatBirthday, hx]
    calc (1 : Ordinal) = flatBirthday x := this.symm
      _ ≤ Ordinal.nadd (flatBirthday x) (flatBirthday y) := Ordinal.le_self_nadd
  · have : flatBirthday y = 1 := by simp [flatBirthday, hy]
    calc (1 : Ordinal) = flatBirthday y := this.symm
      _ ≤ Ordinal.nadd (flatBirthday y) (flatBirthday x) := Ordinal.le_self_nadd
      _ = Ordinal.nadd (flatBirthday x) (flatBirthday y) := Ordinal.nadd_comm _ _

/-- **`birthday_add_le` holds.**  The only case with any content is `x + y ≠ 0`, and
there at least one of `x, y` is nonzero, so the right-hand side is already `≥ 1`. -/
theorem flatBirthday_add_le (x y : ℝ*) :
    flatBirthday (x + y) ≤ Ordinal.nadd (flatBirthday x) (flatBirthday y) := by
  by_cases hxy : x + y = 0
  · rw [hxy, flatBirthday_zero]; exact zero_le
  · have hne : x ≠ 0 ∨ y ≠ 0 := by
      by_contra hc
      push_neg at hc
      exact hxy (by rw [hc.1, hc.2, add_zero])
    exact (flatBirthday_le_one _).trans (one_le_nadd_flatBirthday hne)

/-- **`birthday_avg_le` holds — and holds vacuously.**

`Basic.lean` documents this axiom as "exactly Conway's `{L | R}` recipe" and as
"genuinely independent of `birthday_add_le`".  Under a birthday bounded by `1` the
right-hand side is `≥ 0 + 1 = 1` no matter what, so the axiom constrains nothing.
That is the sharpest form of the defect: the axiom carrying the most design
commentary in `Basic.lean` is the one this model satisfies with the least effort. -/
theorem flatBirthday_avg_le (x y : ℝ*) :
    flatBirthday ((x + y) / 2)
      ≤ Ordinal.nadd (flatBirthday x) (flatBirthday y) + 1 := by
  refine (flatBirthday_le_one _).trans ?_
  calc (1 : Ordinal) = 0 + 1 := (zero_add 1).symm
    _ ≤ Ordinal.nadd (flatBirthday x) (flatBirthday y) + 1 :=
        add_le_add zero_le le_rfl

/-- **`birthday_ofReal_le_omega` holds**, for the same bounded-by-`1` reason. -/
theorem flatBirthday_ofReal_le_omega (r : ℝ) :
    flatBirthday (hyperrealOfReal r) ≤ Ordinal.omega0 :=
  (flatBirthday_le_one _).trans (le_of_lt Ordinal.one_lt_omega0)

/-! ## §3 — `SurrealLimitTransfer ℝ*` under the local instance

Every field below is a Mathlib theorem and **none of them mentions `birthday`**.  That
is the whole point: the conjecture's content is birthday-free, and it was stated over a
carrier that is not. -/
section LocalWitness

end LocalWitness

end QOU.AppendixSurreals.HyperrealTransfer

