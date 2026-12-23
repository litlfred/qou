---
# qou-wym2
title: Prove cited result arxiv-math-0006111v2#theorem:1 (biane2000) in Lean
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:21Z
updated_at: 2026-12-23T17:55:21Z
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
