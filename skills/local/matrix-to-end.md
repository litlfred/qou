---
name: matrix-to-end
description: Strangler technique (owner 2026-12-12): restate Lean Matrix statements over Module.End / LinearMap.trace / LinearMap.det, keep entry literals in a thin concrete file; applicability test, shard procedure, ranking.
---

# Matrix to End

Owner, 2026-12-12: *"change all lean Matrix uses to End() uses where possible"*,
*"do properly, systematically; part of general strangulation guidance"*, and
*"strangler processes use the graph detangle skills … to determine where to
optimize"*. A `Matrix` fixes a basis, so it is a post-transcription (T4)
coordinate realisation. The basis-free form is `Module.End R M` (T3), or a plain
`Monoid`/`Ring` statement (T0/T2) when no module structure is needed.
Ratchet: `scripts/matrix-use-ratchet.py` (registered in `scripts/lean-qa.py` as
`matrix-use`, strict; baseline `docs/audits/matrix-use-baseline.json`, drain-only).

## 1. Applicability test (per declaration, not per file)

Ask, in order. Stop at the first yes.

1. **Does the statement use only multiplication, powers, words, conjugation?**
   Make it a statement in an arbitrary `Monoid`/`Ring` `A` (T0/T2). A matrix is
   then an instance. Example below.
2. **Does it use trace, det, rank, kernel, image, eigenvalue, (anti)symmetry?**
   State it for `f : Module.End R M` with `[Module.Free R M] [Module.Finite R M]`
   over a commutative ring (T3): `LinearMap.trace R M`, `LinearMap.det`,
   `LinearMap.trace_conj'`, `LinearMap.trace_mul_comm`.
3. **Does it index entries (`A i j`), name specific entries, or use `!![…]`,
   `Fin.sum_univ_three`, `det_fin_three`, `fin_cases`?** It is a coordinate
   statement. Leave it concrete; keep it in a thin file, and derive its
   structural consequences from the generic lemma via `Matrix.toLin'` /
   `Matrix.toLinAlgEquiv` and `LinearMap.toMatrix`.
4. **Is it a Mathlib-facing result about matrices themselves** (Cauchy–Binet,
   Gram nondegeneracy, rank minors, `MathlibExt/`)? Matrix is the subject: leave it.

"Where possible" means 1 and 2. 3 and 4 stay, and are not failures.

## 2. API

`Module.End R M`, `LinearMap.trace R M`, `LinearMap.det`, `LinearEquiv.conj`,
`LinearMap.trace_conj'`, `Matrix.toLin'`, `Matrix.toLinAlgEquiv`,
`LinearMap.toMatrix`, `Matrix.trace_toLin'`-style bridges
(`LinearMap.trace_eq_matrix_trace`). Over a commutative ring: no `Field`, no
`Matrix.nonsing_inv` (use `LinearEquiv`/units); keep `q` a unit as in the
corpus (owner 2026-12-07: no fractions). `Module.Free` + `Module.Finite`
replace `Field` for trace/det.

## 3. Worked example: NucleonWeightSpace{Traces,SecondOrder,TwoTerm}

**What the entry proofs assume (read from the three files, 2026-12-12).** The
base ring is already general: every statement is over `[CommRing R]` with no
`Field`, no `Invertible 2`/`3`, no characteristic hypothesis, and `q⁻¹` is
`Ring.inverse q`. So the gain of the End form is **not** the base ring, and it
works for the vacuum ring `End(𝟙)` as it stands. What the entries do assume is a
**module**: the weight space is `Fin 3 → R`, i.e. free of rank 3 with a chosen
basis, and the generators are written in that basis. Hypotheses, per file:

| hypothesis | where | needed for |
|---|---|---|
| `[CommRing R]` | all three | entries, products, `Matrix.det`, `trace` |
| `IsUnit q` | Traces, SecondOrder, TwoTerm | `Ring.mul_inverse_cancel`: `q * q⁻¹ = 1` in every entry identity (`P A = B P`, `A A⁻¹ = 1`, sector relations) |
| `IsUnit (q^2 + 1)` | trace theorems only (`trace_word_eq`, `trace_FEn_eq_EFp`, `trace_Kn_word`) | `det P = -(q^2+1) q⁻⁴` is a unit, so `P` is invertible and conjugation preserves trace. The intertwining identities themselves need only `IsUnit q`. |
| free of rank 3, basis `e₁e₁e₂, e₁e₂e₁, e₂e₁e₁` | all | the entries define the operators; the proofs are `fin_cases` over this basis |

**Basis-free form.** For an R-module `M` with `[Module.Free R M] [Module.Finite R M]`
(no field, no rank assumption for the trace lemma), operators `a₁ a₂ b₁ b₂ : Module.End R M`
and `p : M ≃ₗ[R] M` with `p ∘ aᵢ = bᵢ ∘ p`: `LinearMap.trace R M (wordM a₁ a₂ w) =
LinearMap.trace R M (wordM b₁ b₂ w)` by `LinearMap.trace_conj'`. The induction in
`intertwine_word` uses only associativity and is a statement in any `Monoid`
(`QOU/Core/BraidWordIntertwine.lean`, T0, no ring). The entry tables (`A₁ … P`,
`FEp`, the `V³` insertions) are concrete realisations on `M = Fin 3 → R`
(case 3 stays `Matrix`); the structural theorem is then proved once and the
concrete file instantiates it with `Matrix.toLin'` and
`LinearMap.trace_eq_matrix_trace`. **The gain is that the structural theorem holds
for every free finite module over every commutative ring, in particular a
weight space of any rank and a module over `End(𝟙)`, with the unit hypotheses as
the only arithmetic input; it is not shorter proofs.** An honest limit: the
equalities for these specific operators are identities between explicit
entries; they cannot be stated without the basis unless the operators are
first constructed from the braid generator on a tensor power, which is a
separate derivation.

## 4. Shard procedure (one PR per shard)

1. `python3 scripts/strangler-rank.py matrix --top 40`: ranking by graph position
   (below). Take the top module that is not case 4.
2. Classify each declaration with §1. Write the generic statements into a new
   Core module at the lowest stage they fit (T0/T2 preferred: the
   pre-transcription audit flags a NEW module at T3 or above, so a T3 End
   module needs an existing tracked T3 home, or a `Strangler-admit:` line
   naming the reason).
3. Re-derive the concrete statements from the generic ones; delete the
   duplicated induction or computation.
4. `scripts/lean-direct-cone.sh -k <Module>` on the file and its direct
   importers (never `lake build`).
5. `python3 scripts/matrix-use-ratchet.py --shrink`, then the other `--shrink`
   modes that moved; `scripts/strangler-ratchet-diff.py --base origin/main` must
   be clean. Never raise a baseline.
6. PR body states which declarations were case 1, 2, 3, 4 and the count change.

## 5. Where to optimise: graph-detangle ranking

`scripts/strangler-rank.py` follows the detangler skills
(`scripts/lean-kg-detangler.py`, process `Process_GraphDetanglement`;
`detangler-integration-watcher`): import graph from header imports, modules
unreachable from `QOU.lean` dropped (work there unblocks nothing built),
module-level import cycles must be 0 (a cycle makes downstream counts
meaningless), then rank ratchet hits by transitive downstream count with the
ratchet's own count as the tie-break. Use it for every ratchet
(`strangler-rank.py classical` etc.), not only this one. Directory-level mutual
back-edges (detangler `top_mutual_directory_back_edge_pairs`) mark cut points: a
module on one is worth more than its downstream count says.

## 6. Inventory (matrix-use baseline at creation, 2026-12-12)

1351 files, 33379 `Matrix` tokens, 1968 `!![` literals. By group
(`python3 scripts/matrix-use-ratchet.py --groups` for the live table):

| group | files | Matrix | `!![` |
|---|---:|---:|---:|
| HeckeTemperleyLieb (Tier-B package) | 109 | 6237 | 43 |
| QOU/Core | 77 | 5420 | 203 |
| QOU/MassTheory | 163 | 4072 | 279 |
| BraidKnotOctonion (Tier-B package) | 195 | 3250 | 95 |
| QOU/Nuclear | 105 | 3222 | 411 |
| QOU/BraidsAndKnots | 95 | 2358 | 171 |
| QOU/Transcendental | 219 | 1493 | 28 |
| QOU/StandardModel | 53 | 1399 | 125 |
| QOU/Confinement | 56 | 1353 | 251 |
| MathlibExt (Tier-A) | 79 | 1284 | 57 |
| content-block siblings | 71 | 742 | 66 |
| QOU/BringsSurface | 30 | 539 | 59 |
| other groups | 209 | 2012 | 180 |

The three largest single files are the HeckeH4WedderburnMul{A,B,C} tables
(about 1350 tokens each): concrete coordinate tables, case 3.
