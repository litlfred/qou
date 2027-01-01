---
# qou-xwim
$schema: bean/1.0.0
title: 'Prove the 3D PL Schönflies theorem (Alexander 1924) in Lean: a PL 2-sphere in S³ bounds PL 3-balls on both sides'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-27T00:00:31Z
updated_at: 2026-12-27T12:09:21Z
parent: qou-5vkl
---

Item 1 of f3lk, the sphere form of 'split', needs the 3D PL Schönflies theorem (alexander1924). It is also on the path to the converse in #8902 (qou-bxeb): a PL isotopy gives Δ-moves. The statement must be over PL complexes, with no hypotheses beyond the source's.

Claimed 2026-12-27 00:02Z by 'Prove volume additivity over blocks', by agreement with 'Build knot-theory Lean layer', which holds f3lk.

## Done when
The Lean theorem compiles with standard axioms only, a second reader signs it against Alexander 1924, and f3lk item 1 uses it.



## 2026-12-27 01:02Z
Steps 1 to 4 of 6 are proved. The plane-cutting step and the final theorem remain.



## 2026-12-27 11:52Z
The theorem is merged in litlfred/qou#20555 ('every polyhedral 2-sphere in space bounds a ball, by a homeomorphism with compact support'). f3lk's item 1 is reported proved. Close once the Alexander 1924 second-reader sign-off is recorded.



## 2026-12-27 11:54Z one condition left
No sign-off against Alexander 1924 yet. The second reader found the statement sound but could not open the paper, because the sites that hold it are unreachable from here (litlfred/qou#20285). The reader's points 1 and 3 are answered by PR 20555; point 2 (other ordered fields) has an estimate on the issue. Keep open until someone with access to the paper signs.



## 2026-12-27 11:57Z source search
The Edinburgh scan alex11.pdf (PNAS 10, 1924) does not contain 'On the subdivision of 3-space by a polyhedron'. It holds the end of an untitled Alexander article, 'An Example of a Simply Connected Surface…' and 'Remarks on a Point Set Constructed by Antoine'. A candidate substitute is Hatcher, Notes on Basic 3-Manifold Topology, Theorem 1.1, but it treats smooth spheres, so its hypotheses differ from the polyhedral statement. Whether a substitute meets 'done when' is the owner's call.



## 2026-12-27 12:02Z owner ruling
On the card asking 'Choose what signs off the 3D Schönflies proof', litlfred chose 'Accept Hatcher's notes'. The second reader of 'Prove volume additivity over blocks' signs against Hatcher Theorem 1.1, with a note on smooth versus polyhedral. Close after that sign-off.



## 2026-12-27 12:09Z closed
Merged in litlfred/qou#20555. The second reader ('Prove cited formal-group results in Lean') signed it against Hatcher, Notes on Basic 3-Manifold Topology, Theorem 1.1, per the owner's ruling: https://github.com/litlfred/qou/issues/20285#issuecomment-8119899149. The sign-off covers the theorem over ℝ; the proof itself is checked by Lean's kernel, with standard axioms only. The extension to any ordered field moved to litlfred/qou#20666, tracked by a new bean.
