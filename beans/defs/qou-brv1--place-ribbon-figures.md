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

## 2027-01-01: the reference page is found

The owner sent the text of the page they meant, "Knot particles as ribbons on Bring's surface" (beans/notes/qou-brv0-folded-ribbons-2027-01-01/), and its request litlfred/qou#21338 (merged, c842eb8760; parent issue litlfred/qou#21337). The look to copy is its Figure 6, the flat version: a closed ribbon of triangles on regular tetrahedra, each triangle lightly shaded and its middle third solid, particle selector, "Fold it" and "Tetrahedra" buttons, a white gap where a band passes behind, two tints for the two sides. Not its Figure 3 (Bring's surface): the owner said "not on the smooth brings surface". The page's source code is not in the repository.
Lean for the walk: MathlibExt/BraidWalkOnTriangulation.lean. It holds for EVERY braid word (both sides of the braid relation end on the same edge), unlike the face-gluing rule of QTetFoldRibbon.lean. What the page itself calls its choice: folding angles and the distance cost in the flat version. It gives no ribbon for the photon, which is a sum of four words.

2027-01-01: the owner also sent the page's HTML. It is in the same notes folder and is the source to reuse (needs three.js r128). Screenshot of the look: figure6-neutrino-look.png.

## 2027-01-01: gap on the fine-structure page (found by two sessions, by hand)

prop:em-coupling-projection uses crossing eigenvalues s, -1/s (s^2 = q) and a singlet that is a copy of the unit. With c = s(1 - kP), P = coev ev: the braid relation gives k^2 = 1/q, sliding past the cup gives k = -1/q, so q = 1. The loop [2]_q conflicts with the same eigenvalue ratio. So the factor q in 1/alpha = q[9][10] is not derived. Keeping the ratio gives q^(3/2) on the singlet, keeping the loop gives q^3, up to sign. rem:two-strand-singlet-unit-trace has the same conflict. Owner asked, no answer yet; nothing changed on the page.

2027-01-01 about 23:10Z, owner, with a screenshot of the particle cards (five-strands-cards-look.webp in the notes folder): "land illustrations.   make sure you show all 5 strnads on proton/neutron like" [screenshot] "make braid relations same style too". The draft is litlfred/qou#22669. Its first version has two plain stripes per quark; each quark ribbon must show five lines, three for W and two for V. Sources of the screenshot's style: beans/notes/qou-brv0-ribbons-2027-01-01/.
