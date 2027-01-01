---
# qou-brv1
$schema: bean/1.0.0
title: 'Place the ribbon figures in the paper, where each relation and particle is introduced'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T12:28:27Z
updated_at: 2027-01-01T12:28:27Z
parent: qou-brv0
---

Ask the owner where: a figure at each definition, or one interactive companion page linked from them. Follow the live-simulator snapshot rule of qou-ftm4.

**2027-01-01, state and owner's request.** None of the ribbon drawings is in the paper. Sources and the three finished pages are saved in `beans/notes/qou-brv0-ribbons-2027-01-01/` (`pages.tgz`); before today they existed only in a session container. On main the book has older figures: braid closures (electron, muon, tau, figure-eight, operator products) and the fibre of Bring's surface. Draft #22582 draws cap, cup and the charge-line Stokes theorem on tetrahedra; no page uses it.
Owner, verbatim: "did you upadte all braid drwaings (cap, cup, phton, dirac etc )to use ribbons on a tetrahedra when tehre is a crossing. tehre is existing folding illustation that uses the middle third of the triangle as opaque-ish part of ribbon..." Answer given: no, not done.
To do: every crossing in the pages (relations, cap, cup, pairing and duals, Dirac operator, Stokes, photon, particles) is drawn as one folded tetrahedron; the ribbon is the middle third of each triangle, nearly opaque, the rest of the triangle faint. No crossing, no tetrahedron. Start from the existing folding simulators (`simulators/hadron_fold_stepper.html`, `q_tetrahedra.html`, `bring_braids_3d/`) and `QTetFoldRibbon.lean`; use the same language as #22582.

**Owner's cards, 2027-01-01:** redraw "B All at once"; place "A Both (Recommended)": a still picture at each definition, with a link to an interactive page that shows the same drawing.
