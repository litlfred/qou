---
# qou-0v3h
$schema: bean/1.0.0
title: Prove cited result arxiv-math-0006111v2#theorem:2 (no reference key) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:33Z
updated_at: 2026-12-27T14:15:00Z
parent: qou-5vkl
---

Cited result `arxiv-math-0006111v2#theorem:2` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/Observations/BianeConcentration.lean`
Declarations: `QOU.Observations.BianeConcentration.BianeTheorem2`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-0006111v2#theorem:2` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

## 2026-12-23

Claimed by session https://claude.ai/code/session_01Qmmkt5rQBsdk5N7WYx8fWh. The theorem is already proved on main: `bianeTheorem2 : BianeTheorem2` in `QOU/Transcendental/Observations/BianeConcentration/CharactersConcentrate.lean` (PR #17653, merged 2026-12-22, 880bf95098). Compiled here from the sources on main: no error, axioms propext, Classical.choice, Quot.sound.

The audit says "stated" because the theorem's doc comment lacks the `Cited result:` line. With that line added, `cited-result-audit.py` reports **proved** (run on main plus the patch). The patch is `/mnt/project-files/cited-results-biane-neumann/biane-links.patch`, comments only, passed to lane 3 for its branch claude/lane3-cited-links-1798047062. Close this when that lands.

### Statement check against the source (2026-12-23, rule in round5/README.md)

Read against Biane, arXiv math/0006111v2, Definition 1.3 and pp. 2 to 4. **No free quantities**: the diagram's character, the length, the moments, the class F and the weights p are all defined in Lean, and c, n, δ, q, ψ are quantified as in the paper. Three differences in form:
- c is indexed from 0, not 1. Taking c 0 = 1 gives the paper's class for l ≥ 1.
- p is any expansion of ψ in characters with nonnegative weights of sum 1, where the paper takes the one from Fourier analysis.
- The transition measure is defined by Kerov's product formula, not by the paper's equation (1.1). I did not find a Lean proof that the two agree. Theorem 2 does not use the measure. Its range, |ρ| = l ≤ n/2, matches the paper.


2026-12-23 lane 3: the Kerov-vs-(1.1) gap is addressed by lane 2's proof (https://github.com/litlfred/qou/issues/18566), awaiting an independent reading. Leave open until it merges.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

## 2026-12-27 14:30Z completed
`cited-result-audit.py` (folio-assistant-sci, run on main 801f7d798f) reports `arxiv-math-0006111v2#theorem:2` as **proved**. The Kerov-vs-(1.1) gap is closed on main by PR #18582 (`equation_iff_eq_transitionMeasure`, no sorry). Both Done-when items hold.
