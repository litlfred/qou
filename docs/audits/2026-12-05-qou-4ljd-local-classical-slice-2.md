# qou-4ljd slice 2: the 35 stratum-changing local-classical declarations (2026-12-05)

Input: the 35 declarations listed in
[`2026-12-03-constructive-strata-axioms-classical-noncomputable.md`](2026-12-03-constructive-strata-axioms-classical-noncomputable.md) §3,
whose stratum would drop if their own classical use went. Checked one by one with
`#print axioms` appended to the source file, lean-direct (`-DautoImplicit=false -s 65536`),
against the restored cache on main `0a74aa44e`.

## Moved off `Classical.choice` (proof-only, statements unchanged)

| Declaration | File | What was classical | Fix | Axioms after |
|---|---|---|---|---|
| `QOU.Machinery.MarkovInductive.tr_finset_sum` | `HeckeTemperleyLieb/MarkovCosetLift.lean` | `classical` for `Finset.induction` | `Finset.cons_induction` | `[propext, Quot.sound]` |
| `QOU.IwahoriHecke.JonesNormalForm.dprod_push` | `HeckeTemperleyLieb/JonesNormalForm.lean` | `omega` closing a non-arithmetic goal | `exact absurd h (by omega)` | `[propext, Quot.sound]` |
| `QOU.Mass.BraidedStrands.strand_far` | `QOU/MassTheory/BraidedStrands.lean` | `omega` closing a non-arithmetic goal | `exact absurd hij (by omega)` | `[propext, Quot.sound]` |
| `QOU.MathlibExt.ConvexOn.sum` | `ToricConicOpt/ConcaveOnSum.lean` | `classical` for `Finset.induction_on` | `Finset.cons_induction` | `[propext, Quot.sound]` |
| `QOU.MathlibExt.ConcaveOn.sum` | same | same | same | `[propext, Quot.sound]` |
| `QOU.QBeta.HabiroEvaluationTrichotomy.qPoch_eq_zero_of_pow_eq_one` | `QCalculus/HabiroEvaluationTrichotomy.lean` | `omega` closing a non-arithmetic goal | `exact absurd hn (by omega)` | `[propext, Quot.sound]` |
| `MvPolynomial.exists_preimage_sum` | `MathlibExt/RothAlgebraicInteger.lean` | `classical` for `Finset.induction` | `Finset.cons_induction` | `[propext, Quot.sound]` |

New pattern found: **`omega` used to close a goal that is not arithmetic** (it proves it
from contradictory hypotheses) reaches `Classical.choice`; `omega` on an arithmetic goal or
on `False` does not. `exact absurd h (by omega)` keeps the proof constructive. The
2026-12-03 census did not name this pattern; it may account for more of the 536
declarations whose stratum "does not move".

## Not moved: the classical use is real

| Declaration(s) | Why it stays | What would move it (owner call, statement change) |
|---|---|---|
| `reaches_cycle_of_descent`, `reaches_of_descent_of_forward` (QCollatz), `reaches_of_block_descent` | `by_cases x = target` on an arbitrary type; the conclusion is not intuitionistically provable without it | add `[DecidableEq α]` |
| `no_nonterminal_block_fixed_of_descent`, `reaches_terminal_within_blocks` | double negation on the `IsTerminal` field of a structure | a `Decidable` field on `SkeinFiltrationDescent` |
| `opposite_polarity` | `¬B → A` from `¬z ↔ B` is classical logic | none (it is a statement of classical logic) |
| `exists_descent_of_halts`, `not_polyObservable_or_not_horizon_cost` | case split on halting / poly-observability, which are undecidable predicates | none |
| `algebraic_filter_classification` | excluded middle is the content ("exactly one of fermionic or bosonic") | `[DecidableEq OneForm]` in the context class |
| `q0_value_arbitrary_on_gate`, `splitFam`, `parityCount`, `center_pi_componentwise` | need `DecidableEq` on a type variable (`if z = q0`, `if i = v`, `if x = t`, `Pi.single`) | add `[DecidableEq _]` |
| `charSupp`, `entangledSupp` | `Finset.filter` on `≠` in a general ring | `[DecidableEq R]` |
| `demoA`, `demoB` | `if ∃ j, ν = …` in a field: undecidable | none |
| `growSeq` | `Classical.choose` on `∃ q ∈ S`, `S : Set ℕ` | `[DecidablePred (· ∈ S)]` and `Nat.find` |
| `cellOf` (×2) | `h.choose` on `∃ c ∈ μ.cells` | a definition rewrite (decidable search over the finite cell set) |
| `instDecEqSYT` | deliberately `Classical.decEq`: a second instance would break the `Fintype.card` reindexing (see the file comment) | keep |
| 3 `opaque … := Classical.ofNonempty` carriers | must stay opaque (2026-12-03 note) | keep |
| `chained_linearLayout_adj_succ` | `by_contra` on `G.Adj` with the `DecidableRel` instance omitted (`omit … in`) | keep the instance |
| `rescaleAt` | no longer in the tree | — |

So of 32 real candidates (35 minus 3 opaque carriers), **7 moved** by proof-only edits, and
24 need either a statement change (an added decidability hypothesis, an owner call under
ASK-FIRST) or are classical by content. One is gone from the tree.

## Side observation

`QOU/MassTheory/LinearLayoutNoBulk.lean` failed lean-direct at line 288 against the
restored cache, and compiles once `scripts/lean-direct-cone.sh
QOU.MassTheory.LinearLayoutNoBulk` rebuilds its stale cone (5 modules). So it was cache
drift, not a red file on main.
