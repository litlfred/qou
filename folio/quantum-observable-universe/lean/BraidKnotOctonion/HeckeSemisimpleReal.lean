import BraidKnotOctonion.HeckeSemisimpleGeneral

/-!
# QOU.SchurWeyl.HeckeSemisimpleReal — the `ℝ` specialisations of the semisimplicity result

Split out of `QOU/SchurWeyl/HeckeSemisimpleGeneral.lean` (bean `qou-j377`).

That file is now generic: `isSemisimpleRing_hecke_generic` holds over any
`[Field K] [CharZero K]` with `q` not a root of unity.  What is collected here is everything
that is genuinely about `ℝ`:

* `isSemisimpleRing_hecke` — the same statement in the hypothesis shape the substrate uses,
  `q ≠ 0` and `q ^ 2 ≠ 1`.  **Over `ℝ`, and only over `ℝ`, that pair already says `q` is not
  a root of unity** (`GenericParameter.ofSqNeOne`); over a general field it fails at a
  primitive fourth root of unity, which is why the generic statement carries the criterion
  directly rather than this pair.
* `isSemisimpleRing_hecke_of_one_lt`, `counting_faithfulness_of_one_lt` — the `1 < q` forms, which are
  ordered-field statements by construction.

§7c asks that a generic development and its archimedean specialisation not share a file, and
here the split also marks exactly where the mathematics changes.
-/

namespace QOU.SchurWeyl

/-- **The `ℝ` specialisation**, in the hypothesis shape the substrate uses.

Over `ℝ` — and only over `ℝ` — `q ≠ 0` together with `q ^ 2 ≠ 1` already says `q` is not a
root of unity, which is what `QOU.SchurWeyl.GenericParameter.ofSqNeOne` supplies.  Over a
general field that implication fails at a primitive fourth root of unity, so the generic
statement above carries the criterion directly. -/
theorem isSemisimpleRing_hecke (q : ℝ) (hq0 : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (n : ℕ) :
    IsSemisimpleRing (Hecke ℝ q q⁻¹ n) :=
  isSemisimpleRing_hecke_generic q hq0 (QOU.SchurWeyl.GenericParameter.ofSqNeOne hq0 hq2) n

/-- **The substrate discharges semisimplicity at every rank (sorry-free).**

    For any real `q > 1` — in particular the substrate `q₀ ≈ 1.10998` —
    `QOU.SchurWeyl.Hecke ℝ q q⁻¹ n` is semisimple at every rank.  This is the
    shape in which the substrate parameter discharges the semisimplicity leg of
    the `P ≠ NP`-in-QOU counting argument, with no cited class and no `sorry`.

    The carrier is named explicitly rather than called "the Iwahori–Hecke
    algebra", because this file's scope section distinguishes it from
    `QOU.Hecke.IwahoriHecke`, and the informal name would read as a claim about
    that one. -/
theorem isSemisimpleRing_hecke_of_one_lt {q : ℝ} (hq : 1 < q) (n : ℕ) :
    IsSemisimpleRing (Hecke ℝ q q⁻¹ n) := by
  refine isSemisimpleRing_hecke q (by positivity) ?_ n
  have h1 : 1 < q ^ 2 := by nlinarith
  exact ne_of_gt h1

/-- **For real `q > 1` exact Jones evaluation is not polynomial-time, if `FP ≠ #P`.** The semisimplicity
of all Hecke algebras is proved (`isSemisimpleRing_hecke_of_one_lt`). The hardness statement
(`PNeqNpEquivalence.JonesComplexityCitations`, a cited theorem for algebraic `q`) and `FP ≠ #P` are
hypotheses. Nothing here bears on
`P ≠ NP`: the step from counting to decision is not available. Over a commutative ring:
`SemisimpleCriterion.counting_faithfulness_hecke`. -/
theorem counting_faithfulness_of_one_lt {q : ℝ} (hq : 1 < q) {JonesInFP FPeqSharpP PeqNP : Prop}
    [C : PNeqNpEquivalence.JonesComplexityCitations
      (∀ n, IsSemisimpleRing (Hecke ℝ q q⁻¹ n)) JonesInFP FPeqSharpP PeqNP]
    (hFP : ¬FPeqSharpP) : ¬JonesInFP :=
  fun hJ => hFP (C.jvw_sharp_p_hard (isSemisimpleRing_hecke_of_one_lt hq) hJ)

end QOU.SchurWeyl
