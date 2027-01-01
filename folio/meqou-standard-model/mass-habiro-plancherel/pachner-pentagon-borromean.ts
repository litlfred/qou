import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pachner-pentagon-borromean",
  renamedFrom: ["conj:pachner-pentagon-borromean"],
  title:
    "Pachner $2$–$3$ invariance of a $\\Phi_q$ state sum is the pentagon identity",
  provedIn: {
    cite: "andersen-kashaev2014",
    locator: "Andersen and Kashaev, arXiv:1109.6295, Sections 3-4: the state integral on shaped ideal triangulations is invariant under shaped 2-3 Pachner moves by the pentagon identity for Faddeev's quantum dilogarithm; first observed for the quantum dilogarithm as a 6j-symbol in Kashaev 1994",
  },
  uses: [
    "prop:faddeev-kashaev-pentagon-quantum-plane",
    "thm:borromean-complement",
    "prop:q-rogers-pentagon-archimedean",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
    "def:borromean-baryon",
    "prop:atom-word-exists",
  ],
  cites: [
    "pachner1991",
    "kashaev1994",
    "andersen-kashaev2014",
    "faddeev_kashaev1994",
    "kashaev1997",
    "turaev-viro1992",
    "neumann-zagier1985",
  ],
  tracking: ["qou-16nc", "qou-l71h", "qou-g5ue"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 17:48Z, verbatim option \"Open all of them\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF, \"Open the relabel PRs for the sorted knot conjectures, plus the kbr1 Lean PR?\"), under the Jan 1 rule (ruling PR #22398): conjecture to cited proposition. Clause (1), 2-3 invariance of a Phi_q state sum is the pentagon identity, is known (kashaev1994; andersen-kashaev2014 Sections 3-4). Clause (2), the -3/4 coefficient as the 2-octahedron versus 8-tetrahedron difference, is refuted (Pachner invariance makes the difference 0; audit M2) and is in the Recycle Bin. The vacuous Lean ref QOU.BraidsAndKnots.PachnerPentagonBorromean is dropped. Pre-edit text in fsh-guts retired-text/b9cj-knot-relabels-2027-01-01.",
    },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict INTENT-MISMATCH. Pachner invariance makes the difference between decompositions 0, which contradicts the claimed -3/4; the Lean is vacuous. Kept for the record; not to be reworked on its old basis.",
    },
  ],
  tags: [
    "tier:S",
    "pachner",
    "pentagon",
    "duality-d15",
    "borromean",
    "ideal-tetrahedron",
    "tv-rt-state-sum",
    "h4-closure-route",
    "quantum-dilogarithm",
  ],
});
