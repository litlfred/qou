---
# qou-wym2
$schema: bean/1.0.0
title: Prove cited result arxiv-math-0006111v2#theorem:1 (biane2000) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:21Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-5vkl
---

Cited result `arxiv-math-0006111v2#theorem:1` (biane2000) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/Observations/BianeConcentration.lean`
Declarations: `QOU.Observations.BianeConcentration.BianeTheorem1`

Statement as extracted (may be garbled by PDF extraction): Let the sequence (cl)l≥1 and the integer n be given, then there exists a constant K, such that for all δ ≥0, every ψ ∈Fn c,δ is (δ + q−1)1/2-supported by the set of Young diagrams λ ∈Yq satisfying |ml

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-0006111v2#theorem:1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

## 2026-12-23

Claimed by session https://claude.ai/code/session_01Qmmkt5rQBsdk5N7WYx8fWh. The theorem is already proved on main: `bianeTheorem1 : BianeTheorem1` in `QOU/Transcendental/Observations/BianeConcentration/MomentsConcentrate.lean` (PR #17653, merged 2026-12-22, 880bf95098). Compiled here from the sources on main: no error, axioms propext, Classical.choice, Quot.sound.

The audit says "stated" because the theorem's doc comment lacks the `Cited result:` line. With that line added, `cited-result-audit.py` reports **proved** (run on main plus the patch). The patch is `/mnt/project-files/cited-results-biane-neumann/biane-links.patch`, comments only, passed to lane 3 for its branch claude/lane3-cited-links-1798047062. Close this when that lands.

### Statement check against the source (2026-12-23, rule in round5/README.md)

Read against Biane, arXiv math/0006111v2, Definition 1.3 and pp. 2 to 4. **No free quantities**: the diagram's character, the length, the moments, the class F and the weights p are all defined in Lean, and c, n, δ, q, ψ are quantified as in the paper. Three differences in form:
- c is indexed from 0, not 1. Taking c 0 = 1 gives the paper's class for l ≥ 1.
- p is any expansion of ψ in characters with nonnegative weights of sum 1, where the paper takes the one from Fourier analysis.
- The transition measure is defined by Kerov's product formula, not by the paper's equation (1.1). I did not find a Lean proof that the two agree. This one matters for Theorem 1, whose moments use it.


2026-12-23 lane 3: the Kerov-vs-(1.1) gap is addressed by lane 2's proof (https://github.com/litlfred/qou/issues/18566), awaiting an independent reading. Leave open until it merges.


## 2026-12-27T14:20:00Z (thread "Drain stability beans, slice 5 of 5")
Closed. On main 801f7d798f, `cited-result-audit.py` reports biane2000 Theorem 1 as **proved** (`bianeTheorem1`, MomentsConcentrate.lean, carries the `Cited result:` line). The Kerov-vs-(1.1) gap is closed by PR #18582 (merged 2026-12-24, issue #18566 closed as completed, independent reading passed). Both conditions this bean set are met.
