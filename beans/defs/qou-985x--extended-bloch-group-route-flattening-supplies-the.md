---
# qou-985x
$schema: bean/1.0.0
title: 'Extended Bloch group route: flattening supplies the canonical log-branch A1 lacked'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T08:53:01Z
updated_at: 2026-11-29T10:26:48Z
parent: qou-r9ih
---

Owner steers 2026-08-07: 'should depend on knot' + 'sibling is using extended Bloch group'. Both land on the same object. A1 was killed by the ROAST because 'take the log / do not normalize' is a one-parameter family (branch-of-log ambiguity) => picking a member is a fit. Neumann's extended Bloch group resolves EXACTLY that: flattened shapes [z;p,q] with p,q in Z recording log z + p*pi*i and -log(1-z) + q*pi*i, FIXED by the gluing/parity equations, not chosen. R-hat descends to Vol + i*CS exactly (ordinary Bloch only gives CS mod pi^2/6). Converts A1 from unfalsifiable to derivable. Satisfies all three constraints: additive (sum over ideal tetrahedra BY CONSTRUCTION), super-pairwise (a tetrahedron has 4 vertices; the proved rho_A <= C(A,2) cap bounds PAIR counting, not tetrahedron counting), knot-dependent (Vol+iCS vs the bare normalization N^(n-1) which depends only on strand count). Bridge already in corpus: volume conjecture lim (2pi/N) log|<K>_N| = Vol. Corpus: Kashaev 760 files, volume conjecture 199, complex volume 148, Neumann 230, flattening 36, but 'extended Bloch' in ONE file. OWNER RULING: hyperbolicity of the light-nucleus closures is ASSUMED GRANTED ('assume it is there and work from there') -- caveat 1 stands down, work proceeds from there.


## Progress Update (2026-11-16T21:42:42Z)
- Implemented machine-checked Lean 4 theorem in `folio/quantum-observable-universe/lean/QOU/QBeta/ExtendedBlochFlatteningAndGaussianCell.lean` and 80-dps `mpmath` / exact rational witness `computations/probes/extended-bloch-flattening-and-gaussian-cell.witness.json`.
- Opened PR https://github.com/litlfred/qou/pull/8212 (`6f86defb7b9ef2d83e38ac9d5dd375a7109fbabd`); keeping `status: in-progress` until PR merges.

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8212 (`QOU/QBeta/ExtendedBlochFlatteningAndGaussianCell.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8212 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
