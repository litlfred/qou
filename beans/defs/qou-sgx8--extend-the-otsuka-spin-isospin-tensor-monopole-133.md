---
# qou-sgx8
$schema: bean/1.0.0
title: 'Extend the Otsuka spin-isospin tensor monopole (#13335) from A <= 56 to heavy closures Z = 64, N = 82 and N = 126'
status: todo
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - shell-evolution
    - unstaffed
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-10T15:00:00Z
targets:
    - 'prop:otsuka-monopole-tensor-iron-peak'
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** prop:otsuka-monopole-tensor-iron-peak (#13335) closed the A = 17..56 iron peak (56Fe -3.48 % -> +0.27 %) but is not applied to the 1h11/2(p) - 1h9/2(n) / 2f7/2(n) spin-orbit partner attraction across the rare-earth alpha island (148Sm, 152Gd, 154Dy) or at N = 126. There Q_alpha ~ 2.2 MeV turns a ~350 keV subshell-gap error into ~16 %.

**Done when.** The same zero-fit monopole law (no new constant) is evaluated on the heavy subshell pairs and re-scored as an ablation arm on 1,051 Q_alpha and 2,548 B.
