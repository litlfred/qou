# Round-trip blind audit, pass 4 (2026-12-19)

Bean `qou-zqno` (RT-1, epic `qou-ncxf`). Earlier passes:
[pass 1](2026-11-20-roundtrip-blind-audit-pass1.md),
[pass 2](2026-11-21-roundtrip-blind-audit-pass2.md),
[pass 3](2026-11-22-roundtrip-blind-audit-pass3.md).

This pass **records findings and fixes no block.** Any restatement, honest
`sorry`, kind change or added Lean is an owner decision (AGENTS.md, "ask the
owner before changing things"). Those decisions are listed in §4.

## 1. Method

- Sampler: `scripts/roundtrip-blind-sample.py 60`, on `main` `3368248bd4`.
- Population: **849** eligible provable blocks. Pass 3 counted 408, so the
  pass-3 offsets do not carry over; the population has roughly doubled.
- Order: sha256(label).
- Selection: the first 10 labels not already audited in passes 1 to 3
  (71 labels).
- Skipped as `decl-not-found`: `prop:huygens-q-geodesic-caustic-and-belt-folding`.
  This is a `lean.ref` defect of the `qou-5d0x` class.

Two blind legs. Each was a separate agent that saw only its own packet file:

| leg | input | output |
|---|---|---|
| RT-1 A | the Lean statement plus in-scope definitions, comments stripped, declaration renamed `thm` | an English statement plus shape flags |
| RT-1 B | leg A's English only | a Lean statement written from scratch |

I did the adjudication against the real files. It is **not** blind. A leg-A
flag is a finding only once I have confirmed it in the source.

## 2. Sample and verdicts

| # | label | leg-A flags | verdict |
|---|---|---|---|
| P01 | `prop:electrical-braid-relation` | none | **faithful** |
| P02 | `prop:gram-inverse-active-pairing-under-stationarity` | vacuous, weak-ring | **faithful, one tautological conjunct** (F1) |
| P03 | `prop:q-exp-entire` | opaque-helpers | **faithful** |
| P04 | `prop:first-step-causal-glide-and-spiroid-opening` | opaque-helpers, weak-ring | **faithful**; the ring flag is cosmetic (F5) |
| P05 | `prop:phase-boundary-variety` | none | **faithful** |
| P06 | `prop:braid-closure-geometry` | opaque-helpers, conclusion-in-hypothesis, finite-case | **genus relation assumed, not derived** (F2) |
| P07 | `prop:weak-spectral-completeness` | none | **headline covers 2 of 3 items** (F3) |
| P08 | `thm:weinberg-dim5-rg-and-chiral-ckm-alpha` | none | **faithful** (algebraic identities over a generic ring) |
| P09 | `prop:lepton-connector-monodromy` | opaque-helpers | **headline covers 1 of 7 items** (F3) |
| P10 | `prop:kirchhoff-tellegen-ckm-light-binding` | opaque-helpers, conclusion-in-hypothesis | **faithful, one tautological conjunct** (F4) |

The opaque-helper flags (P03, P04, P06, P09, P10) are artefacts of the packet,
which strips definitions that live outside the declaration's own section. I
checked each one at its definition:

- **P03:** `qExpTerm q x n = x^n / [n]_q!`, using the balanced `[n]_q`
  (`QOU/Core/QExpEntire.lean:38-48`). This matches the `.md`.
- **P09:** `ρ`, `R`, `L` and `e` are the concrete `SL₂(ℤ)` map and words the
  `.md` names.

Leg B, writing Lean from leg A's English, matched the original shape on every
packet whose helpers were in the packet: P01, P02, P05, P07. Its divergences
all trace to helpers leg A could not see: P04, P06, P08, P09, P10. So none of
them is a defect of the block.

## 3. Findings

**F1. P02, conjunct 2 is the definition of `activeSet`.**
`activeSet u := univ.filter (0 < u ·)`
(`QOU/Confinement/confinement_frobenius_reciprocity.lean:56`), so
"`i ∈ activeSet u ↔ 0 < u i`" is that definition unfolded. Conjuncts 1 and 3
are one-step substitutions from the hypotheses. The `.md` states the same
three items, so the Lean and the narrative agree. The point is that item 2 is
notation rather than a claim, and the block as a whole is a short lemma.
Severity: minor.

**F2. P06, the genus relation is assumed, not derived.**
Conjunct 4 is `∀ n L C g : ℤ, n − L = 2 − 2g − C → 2g = L − n − C + 2`, which is
a linear rearrangement of its own hypothesis. Conjunct 5 then uses the same
hypothesis for 3-strand words. The `.md` presents the Euler-characteristic
genus formula as part of what the proposition establishes. The Lean only
proves that the formula can be solved for `g` once it is assumed. The
permutation half (cycle lengths sum to `n`, lcm equals the order, signs do
not matter) has real content and is faithful. Severity: **major** for the
genus clause, because this is the conclusion-in-hypothesis pattern.

**F3. P07 and P09, `lean.ref` names a headline lemma that covers only some of the `.md` items.**
- **P07:** `weak_spectral_completeness` states items 1 and 2 (the equality,
  under the unit hypotheses) and that each `joint` lies in the carrier
  algebra. Item 3 is idempotence, orthogonality and summing to 1. It is proved
  in the same file (`joint_idempotent`, `joint_orthogonal`, `joint_sum_eq_one`,
  lines 167-181) but is not part of the referenced declaration.
- **P09:** the reference is `rho_tauR_einv_isConj_R3L`, which is item 3b
  alone. Items 1, 2, 3a, 4 and 6 are separate sorry-free theorems in
  `QOU/Observations/TauConnectorMonodromy.lean` (lines 56-119). Item 5 is the
  Floyd–Hatcher layering, and item 7 is the per-generation tetrahedron count.
  For those two I found no single declaration, so the audit could not confirm
  them.

Nothing here is false. The defect is coverage, the same class as pass 3's
partial-reference findings. Severity: minor for P07; for P09, **open** until
items 5 and 7 are located or found to be missing.

**F4. P10, the last conjunct is the product of its two hypotheses.**
`∀ g, 0 < g² → g² < 2 → 0 < g²(2 − g²)` holds by `mul_pos`. In the `.md`
it is the positivity step of a bound, so it is not misleading, but it adds no
content to the statement. Severity: minor.

**F5. P04, the ordered ring covers more than it needs to.**
Parts 1 to 3 are ring identities, but the whole statement takes an ordered
`L` because part 4 needs the order. The `.md` says "over any aether algebra".
Splitting the statement would make the generic part visible (AGENTS.md §7c).
Severity: cosmetic.

**No vacuity found in P01, P05 or P08.** P08 is long, but every conjunct is a
non-trivial polynomial identity or inequality over a generic `CommRing`.

## 4. Owner decisions (none taken here)

| finding | options | my recommendation |
|---|---|---|
| F2 (P06 genus) | (a) derive the Euler characteristic of the braid closure in Lean; (b) reword the `.md` so that the genus clause reads "given the Euler relation"; (c) leave as is | (b) now, and (a) as a bean. The `.md` should not claim more than the Lean proves. |
| F3 (P07, P09) | (a) point `lean.ref` at a conjunction of all items; (b) list the companion lemmas in the `.md`; (c) leave as is | (a) for P07, which is cheap since all the pieces exist. For P09, first locate items 5 and 7. |
| F1, F4, F5 | tidy-ups | Leave them; note them if the block is next edited. |

Default if nothing is decided: nothing changes, and this document plus bean
`qou-zqno` keep the record.

## 5. Running totals

Pass 4 audited 10 blocks: 6 faithful (some with minor notes), 2 major or open (P06 genus clause, P09 items 5 and 7), 2 partial-reference coverage notes. Cumulatively 81 of 849 eligible labels have been audited across passes 1 to 4.
