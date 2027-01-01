# The next Lean files for `MathlibContrib`: Hecke algebras, braids, quantum groups

Survey for epic `qou-tcvs`, 2027-01-01, on main at `750f032f55c`. One row for each file is in
[`2027-01-01-mathlibcontrib-next-batches.tsv`](2027-01-01-mathlibcontrib-next-batches.tsv):
batch, class, family, lines, importers in qou, pages that cite it, open requests that touch it,
the edit it needs, and the path the placement plan gives it.

## Decision

Owner, 2027-01-01: move the 75 files of batch 1; later files lose the `QOU` name, one subject at a
time, with the page links updated in the same request; the owner approves each batch. See
[`owner-rulings.md`](../coordination/owner-rulings.md). Batches 1b and later are a proposal. They
wait for the reading of the chapters in PR #22647, which may change them.

## Result

Classes: **a**, the file needs no edit; **b**, it needs a new namespace or a change of wording;
**c**, it stays. A file of class a in a later batch waits for a file it imports or for its subject.

| batch | files | lines | files cited by a page |
|---|---:|---:|---:|
| 1, ready now | 75 | 23,465 | 0 |
| 1b, after #22525, #22528, #22544 | 10 | 2,982 | 0 |
| 2, O_q(SL_k) | 126 | 33,155 | 15 |
| 3, Young tableaux, Littlewood-Richardson, Schur-Weyl | 142 | 43,425 | 2 |
| 4, Coxeter, Hecke, seminormal forms | 437 | 121,909 | 25 |
| 5, Ocneanu/Markov trace | 193 | 46,717 | 10 |
| 6, Temperley-Lieb | 180 | 62,997 | 11 |
| 7, braids | 214 | 58,407 | 7 |
| class b under `QOU/`, no batch yet | 661 | 113,162 | 49 |
| stays | 525 | 163,587 | 72 |

The batches include the files outside these subjects that must move with them.

Checked for the 75 files: they compile at their present paths, with no `sorry`; their 5,051 constants
use only `propext`, `Classical.choice` and `Quot.sound`; no declaration has the full name of one in
`MathlibContrib` or Mathlib. On main at `5522235c480` none of the 75 had changed, and no open request
touched them. Not checked: compiling them at their new paths.

## How the files were sorted

By script: import headers, with import shims followed to the package, and a search for the model's
words in code and docstrings. The words were not read by eye in each file. Three things to know:

- `scripts/lean-placement-plan.py` holds back many files wrongly. It reads Lean's `universe u` as
  the model's word, `AME` inside "parameter", and `q0` inside hypothesis names such as `hq0`.
- Class b assumes small word edits in five files that hold many others: `QIntegerCanonical`,
  `HookProductMonoidBridge`, `QHookDimensionDiagram`, `FundamentalStrand`, `GeneratedByStrands`.
- Pages were matched through `lean.ref`. A page whose own `.lean` file imports one of these modules
  is not listed.

For batch 1, `DualQuasiBialgebra` stays together in `QuantumAlgebra` (the plan splits it between two
folders), and `KauffmanBracketThirdMove` needs a path set by hand.

## Candidates from the solitons session

Reported 2027-01-01 by the session that owns these files, and not sorted or checked here. None is in
batch 1. The first three are not final until their draft requests land.

| file | note |
|---|---|
| `MathlibExt/BogomolnyReduction` (draft #22658) | imports Mathlib only; pages cite `flat_of_bogomolny`, `circleBundle_dual_iff` |
| `MathlibExt/PowerSumConeRoots` (draft #22658) | imports Mathlib only; a page cites `cone_iff_prod` |
| `QOU/BraidsAndKnots/FibreCoamenability` (draft #22652) | moves with the next file; a page cites `fibreRanks_growth_dichotomy` |
| `QOU/BraidsAndKnots/FibreRankMinimality` | imports only `FibreRankGrowth`, already in the package |
| `QOU/BraidsAndKnots/MaximalTorusWeightCompletenessAndSl3ModularN46` | imports Mathlib only |
| `QOU/BraidsAndKnots/FibreRankTwoAndE0Closure` | needs splitting; `thm:aether-coend-growth-and-tl-trace` relies on it |
| `QOU/Core/DimensionalReduction` (draft #22658), `QOU/BraidsAndKnots/FibreCoamenabilityDischarge` | probably stay |

## The Hecke algebras

The owner's ruling of 2026-12-07 stands: two canonical presentations, both already in the package,
`QOU.MathlibExt.IwahoriHecke.HeckeAlgebra R q M` (any Coxeter matrix) and
`QOU.SchurWeyl.Hecke R q qi n` (type A, two parameters). The bridges `HeckeGoldmanIwahoriEquiv`,
`CoxeterCarrierEquiv`, `HeckeIwahoriConventionBridge` and `HeckeTypeAInstance` are class b.
`HeckeModelsBridge` stays while it imports `QOU.MassTheory.HeckeSectorRep`.

## Literature

None was needed: this note sorts existing files and proves nothing new.
