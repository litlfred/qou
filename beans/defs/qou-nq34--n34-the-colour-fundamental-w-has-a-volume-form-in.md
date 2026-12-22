---
# qou-nq34
$schema: bean/1.0.0
title: "N34: The colour fundamental $W$ has a volume form in degree three, $\\Lambda^3 W \\cong \\mathbf 1$, and is…"
status: todo
type: task
priority: normal
tags:
    - named-choices
    - decision-log
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-11T16:30:00Z
parent: qou-nt12
blocked_by:
    - qou-nq46
---

Open question DR-1103 in the decision log (decisions/records/DR-1103.json): can named choice N34 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Colour, flavour and generations"). Rests on: N46. Changing or retiring the choice needs the owner's card.

## 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
The Hecke half of N34 is proved (commit e8fbafe6f81, branch claude/project-thread-fw5x6e, QOU/PreTranscription/T2ColourVolumeLine.lean, ring-first T2): at rank three, under the q-exterior relations (x_i^2 = 0, x_j x_i = -q x_i x_j), every cubic monomial is (-q)^inv times x0x1x2, so Lambda^3_q W is a line (FRT 1990 quantum exterior algebra). What N34 still chooses is narrower: that this line is the unit, i.e. the determinant character is trivial (SL_q(3) rather than GL_q(3)). Not a derivation of N34; no row change proposed. Overlap: draft PR 16619 (octonion model of the same datum) is separate and complementary.
