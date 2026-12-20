# Round-trip blind audit, pass 5 (2026-12-19)

Bean `qou-zqno` (RT-1, epic `qou-ncxf`). Previous pass:
[pass 4](2026-12-19-roundtrip-blind-audit-rt1-pass4.md), with links back to
passes 1 to 3.

This pass **records findings and fixes no block.** One fix is included: a fix
to the sampler (§4). Restatements, kind changes and moves of `lean.ref` are
owner decisions (§5).

## 1. Method

- Sampler: `scripts/roundtrip-blind-sample.py 60` on `main` `3368248bd4`.
- Population: 849, in sha256(label) order.
- Selection: the next 10 labels not audited in passes 1 to 4 (81 audited so far).
- Legs:
  - RT-1 A: Lean → English, blind.
  - RT-1 B: English → Lean, blind, run on the 7 packets that were complete.
- Adjudication is mine, against the real files. It is not blind.

Three packets were cut short by a sampler bug (§4). I re-extracted them after
the fix and ran leg A again on the full statements.

## 2. Sample and verdicts

| # | label | leg-A flags (after re-run) | verdict |
|---|---|---|---|
| P01 | `prop:collision-gap-threshold` | opaque-helpers, possibly vacuous (1, 6a) | **faithful** to all five `.md` items. The "iff ≤ gap" clauses are least-element facts and are meant as such. |
| P02 | `prop:loop-parameter-lift` | conclusion-in-hypothesis (conjuncts 1, 2) | **faithful.** Items 1 and 2 are one-line consequences, as the `.md` presents them; items 3 and 4 have real content. |
| P03 | `prop:color-su3-from-g2` | none | **faithful to its scope note.** The `.md` says only the Sym² singlet step and the complex type of the colour triple are proved, and the headline is the first of these. |
| P04 | `prop:phi-b-unitary-bar-odd` | opaque-helpers, redundant 4th conjunct | **faithful.** The `.md` itself calls item 3 "equivalently". The Lean takes any ring endomorphism, which is more general than the `.md`'s involution. |
| P05 | `prop:pivotal-structures-torsor` | opaque-helpers | **faithful** |
| P06 | `prop:murphy-basis` | vacuous | **referenced statement is true by construction** (F1) |
| P07 | `prop:high-energy-impact-folding-rebound` | opaque-helpers, vacuous, conclusion-in-hypothesis, finite-case | **omnibus statement with filler conjuncts** (F2) |
| P08 | `thm:markov-moves-trace-identities` | opaque-helpers | **faithful** |
| P09 | `prop:strange-ratio-from-kaon-pion-core` | conclusion-in-hypothesis | **faithful.** The conclusion is substitution and cancellation (F3, note only). |
| P10 | `prop:categorical-hodge-star-unique` | none | **faithful** |

Leg B rebuilt the shape of each of the 7 complete packets. Where it diverged,
the cause was a helper whose definition leg A could not see (`IsSigmaUnitary`,
`qTrRight`, the pivotal data). None of these divergences is a defect of the
block.

## 3. Findings

**F1. P06: `murphyBasisT` is a `Module.Basis`, so the referenced theorem holds by construction.**
`murphyBasisT` is defined as `murphyBasis.map (algEquiv …).symm`
(`BraidKnotOctonion/MurphyBasisCanonical.lean:58`). The referenced theorem,
"linearly independent and spanning", is therefore the two fields every basis
carries. The mathematics the `.md` states is that the Murphy elements
`m_st = T*_{d(s)} x_λ T_{d(t)}` form a basis. That content lives in two
places:

- the construction of `MurphyBasis.murphyBasis`;
- `murphyBasis_apply` (`BraidKnotOctonion/MurphyBasis.lean:137`), which
  identifies the basis vectors.

Neither is the referenced declaration. Nothing is unproved. The reference
points at the wrapper rather than at the content. Severity: medium. A reader
who follows `lean.ref` sees a tautology.

**F2. P07: an 86-conjunct omnibus statement, with filler conjuncts.**
The statement holds about 30 sub-statements. Among them:

- `(R_tail + R_unfold) − (R_tail + R_fold) = R_unfold − R_fold` (a ring identity);
- the Hecke quadratic relation re-expanded as `T² = stepTwo • T + 1` from `(T − q)(T + qinv) = 0`;
- concrete conductances on one `unitK4Net`.

These sit beside substantive ones: network-quotient monotonicity, the
Laplacian pull-back, and the Frobenius fold-energy bounds. The `.md` is
correspondingly long. The fillers are not false. They make the block's claim
hard to read, and they inflate what "proved" covers. Severity: medium. This is
an exposition and Lean-shape issue.

**F3. P09: the conclusion is an algebraic rearrangement (note only).**
Substitute the three GMOR equalities, then cancel `B`. The physics is in the
hypotheses, and the `.md` labels these honestly: GMOR is "external physics",
and the core-equals-QCD-ratio identification is "named here". So this is
consistent with the no-fitting and no-measured-values rules. No action.

## 4. Sampler fix (included in this PR)

`scripts/roundtrip-blind-sample.py` cut the statement at the first `:=` that
was not inside `let` or `have`. A named argument such as `murphyBasisT (n := n)`
also contains `:=`, so P01, P06 and P07 were truncated:

| packet | characters before | characters after |
|---|---|---|
| P01 | 1150 | 1865 |
| P06 | 77 | 157 |
| P07 | 4751 | 12655 |

The fix skips any `:=` at bracket depth above 0, counting `( [ { ⟨` against
`) ] } ⟩`. I checked the pass-4 sample, and none of its 10 statements was
affected.

## 5. Owner decisions (none taken here)

| finding | options | my recommendation |
|---|---|---|
| F1 (P06) | (a) repoint `lean.ref` at a statement that names the elements, e.g. `murphyBasis_apply` together with the basis; (b) leave as is | (a). It is cheap and the content already exists. |
| F2 (P07) | (a) split the block into its separate propositions; (b) drop the filler conjuncts from the headline statement; (c) leave as is | (b) now; (a) the next time the block is edited. |
| F3 | none | none |

If nothing is decided, nothing changes; this document and bean `qou-zqno`
hold the record.

## 6. Running totals

Pass 5 audited 10 blocks:

- 8 are faithful, some with minor notes;
- 2 have medium findings: P06 (the theorem holds by construction) and P07 (filler conjuncts).

Across passes 1 to 5, 91 of 849 labels have now been audited.
