---
# qou-amvo
title: 'GAP: Form C two-loop defect needs an all-orders resummation premise (H-resum)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T12:36:01Z
updated_at: 2026-12-13T14:28:50Z
parent: qou-sm8w
---

GAP, open. The Form C two-loop defect delta = zeta(3) - Li3(q^-2) (FormCPinned) needs an all-orders resummation premise (H-resum).

Proved (Lean, unconditional, PR #14088): QOU.Archimedean.FormCDefectGerm.no_second_order_germ_log. delta has no second-order germ at q = 1, so no finite sum of terms analytic at q = 1 (finite graph, Habiro evaluation) equals it.

Open: which infinite sum produces delta. Candidates: the thermal winding sum (H-rate), Mellin order 2 (H-mellin), the planar CS genus-0 sum (Gopakumar-Vafa hep-th/9811131 3.1). A second free choice: Form C drops the polynomial part (pi^2/6)t - t^3/12; backup B1 keeps it.
Backups (reported only): C -0.024 ppb, B1 -0.448 ppb, B2 (Zagier L3) -0.338 ppb.
Audit: docs/audits/2026-12-13-formc-two-loop-coefficient.md. Issue #14086. Related: qou-aemx, qou-l4t2.
Do not close while the conjecture is open (rule 13a).

2026-12-13: H-resum reduces to one owner choice: (b1) massless first-order Bose line E=|p| [photon reading], (a1) transverse thermal circle, or (c1)+(c2). Fugacity half is corpus (def:reeb-thermal-circle). Not derivable from corpus definitions.


2026-12-13 (owner ruling, card tap 12:48Z): the linear dispersion is DERIVED from the corpus Dirac zero modes (FormCMasslessBoseLine.lean, sorry-free). The DiracZeroModeLine class is inhabited at w = q^-1, and it is equivalent to FormCPinned. c2 stays Conditional. Open: (1) the slot identification, (2) Bose statistics, (3) the continuum plane (the lattice fails exactly, by doubling; row 34/PR 14091). No corpus statement for backscatter/frame coaction was found. PR 14088.

2026-12-13 (later): frame coaction found in the QU axioms (dirac-operator-origin-remark: connection = first-order jet of the coaction via Woronowicz Λ¹ = A⁺/I); jet order 1 makes D first order, so E = w|k|. Premises: (1) slot identification and (2) Bose statistics remain; (3) continuum plane sharpened to the choice of (A, I). New block prop:kesten-fusion-gap (Lean QOU.FluidDynamics.KestenFusionGap, sorry-free): Schur bound, sharp half-line bound, gap [2]_q − 2 = (q−1)²/q > 0, equal to −Q_n (cited, part f of discrete quantum pressure); blind review pass. Form C Lean split one archimedean step per module; all 13 strangler ratchets clean. PR 14088 merges after 14108. c₂ stays Conditional.

2026-12-13 14:35Z: Kesten norm formalised (owner "formalize all"). Located cut with rate 2/(n+1), real supremum = 2 (QOU/Transcendental/Realisation/KestenNormRealisation.lean); Schur for every vector, ring-first. Commit 3cfe5e3ccf9, PR 14088. Still cited: numerical radius = operator norm; amenability equivalence; conj:fibre-preserves-fpdim stays open (PR 14108).
