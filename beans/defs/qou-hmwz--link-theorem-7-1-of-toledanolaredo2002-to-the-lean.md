---
# qou-hmwz
$schema: bean/1.0.0
title: Link Theorem 7.1 of toledanolaredo2002 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-27T14:15:00Z
parent: qou-5vkl
targets:
    - 'prop:colour-tube-monodromy-quantum-weyl'
---

**2 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:colour-tube-monodromy-quantum-weyl`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-math-0205185v1#theorem:7.1` in `library/arxiv-math-0205185v1/candidates.json`.

Lean that cites it and looks like it: `casimir_quantumWeyl` in `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/CasimirQuantumWeyl.lean`. This was matched by name and reference only. It has no `Cited result: arxiv-math-0205185v1#theorem:7.1` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/CasimirQuantumWeyl.lean:22`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/CasimirQuantumWeylBraid.lean:9`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/CasimirTwist.lean:18`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/FormalHalfTurn.lean:24`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/FormalWeyl.lean:18`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/JointMonodromy.lean:18`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/ModuleFormal.lean:16`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/ModuleWeyl.lean:13`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/NumericMonodromy.lean:14`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/PolynomialFormal.lean:19`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/PolynomialWeyl.lean:19`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/QuantumWeylMonodromy.lean:21`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `arxiv-math-0205185v1#theorem:7.1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Does not match, not tagged. Theorem 7.1 of Toledano Laredo 2002 is Kohno–Drinfeld: the KZ monodromy on V^⊗n[[h]] is equivalent to the R-matrix action of B_n. casimir_quantumWeyl proves the paper's own Casimir-connection / quantum Weyl group theorem, a different result. The Kohno–Drinfeld theorem is not in the Lean.

R5-N1, 2026-12-24: the mismatch came from the citation key, not from the proof. The Lean files cited the wrong paper: they prove Theorem 7.1 of "A Kohno-Drinfeld theorem for quantum Weyl groups" (arXiv math/0009181, key toledano-laredo2000), and PR 18606, merged 2026-12-24, corrected the key and proved that theorem in full (`toledano_laredo_orbit`, `arxiv-math-0009181v3#theorem:7.1`). The claim `arxiv-math-0205185v1#theorem:7.1` is a different result, and no Lean file on main cites it any more.

## 2026-12-27 14:15Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" (unparented qou-5vkl beans, third fifth by id), session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-27 — completed (thread "Drain stability beans, slice 3 of 5")
Checked on origin/main 801f7d798f. Nothing cites `arxiv-math-0205185v1#theorem:7.1` any more: `scripts/library-claim-citation-audit.py --json` has no row for it, no `.lean`, `.ts` or `.md` under `folio/` cites `toledanolaredo2002`, and the target block `prop:colour-tube-monodromy-quantum-weyl` now cites `toledano-laredo2000` (Theorem 7.1 of arXiv math/0009181). That theorem is proved in full: `KZHolonomy.toledano_laredo_orbit` (`ToledanoLaredoOrbit.lean:44`), audit rung `proved`, carrying `Cited result: arxiv-math-0009181v3#theorem:7.1` (PR 18606). The bean's premise was a wrong citation key; nothing is left to link.
