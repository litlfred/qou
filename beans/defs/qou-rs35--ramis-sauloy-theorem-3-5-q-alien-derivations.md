---
# qou-rs35
$schema: bean/1.0.0
title: 'Ramis-Sauloy, Theorem 3.5: the q-alien derivations lie in the Stokes Lie algebra'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:45:00Z
updated_at: 2026-12-27T11:58:00Z
parent: qou-sfms
---

Claim `arxiv-math-0611521v1#theorem:3.5`, cited in `MathlibExt/QAlienBridgeEquation.lean`. Proposition 2.5 of the same paper, the unique summation in the direction c, is on main (`QDiffSummation`, bean qou-rs25). Missing: the summation for a tensor product and its functoriality (Lemma 3.1), the dependence on c (meromorphic, with poles on the singular directions), and the residue of the logarithm of the Stokes operator.

Plan: the family of residues, over all objects with integral slopes, commutes with all morphisms, satisfies the Leibniz rule for tensor products, and is strictly triangular for the slope filtration.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when

- [x] A Lean theorem states the result with no `sorry` and no new axioms.
- [x] The cited-result audit lists the claim as proved.

2026-12-27: proved in Lean, `MathlibExt.QAlien.QModule.ramis_sauloy_theorem_3_5`, axioms propext, Classical.choice, Quot.sound. It includes Lemma 3.1 (both parts), existence of the summations and of tensor products, and meromorphy in the direction. Repository checks and an owner card are next.

2026-12-27 06:20Z: proof complete, commit 2a4e7e86bd on the unpushed branch claude/cited-results-ramis-sauloy-3-5; patch in /mnt/project-files/cited-results/ramis-sauloy-3-5/. The audit reports arxiv-math-0611521v1#theorem:3.5 as proved; axioms propext, Classical.choice, Quot.sound. Ratchets and preflight are running; then an owner card.

2026-12-27: Ramis-Sauloy Thm 3.5 proved on commit 52aacb8b49 (base 9e9172ede1), split to one analytic theorem per module; 16 ratchets clean, KG-UPDATE PASS, paper-preflight pass, deletion guard OK, audit rung proved. Patch /mnt/project-files/cited-results/ramis-sauloy-3-5/. Owner card posted; not pushed before the tap.
- 2026-12-27. Owner card tap 10:56Z "Open it, merge when checks pass". PR 20564 opened, head 9d27d2ebcc9a10536d5888cca042f5cac46de439 (DR-3384).
- 2026-12-27: PR #20564 merged (4dbdabf39b); head 9d27d2ebcc is an ancestor of main. The cited-result audit on main 3c12f9a249 (with the next local proof on top) lists `arxiv-math-0611521v1#theorem:3.5` as proved. Closed.
