import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:pachner-pentagon-borromean",
  title:
    "Pachner $2$–$3$ move = Pentagon identity at Borromean ideal-tetrahedron decomposition",
  lean: {
    ref: "qou:BraidKnotOctonion.PachnerPentagonBorromean",
    validation: "not_checked",
  },
  uses: [
    "conj:pentagon-uv-commutation",
    "prop:q-rogers-pentagon-archimedean",
    "conj:quantum-dilogarithm-stratified",
    "def:quantum-dilogarithm-disambiguation",
    "def:borromean-baryon",
    "prop:atom-knot-exists",
    "conj:reeb-bundle-complement-equals-volume",
  ],
  cites: [
    "pachner1991",
    "adams1985hyperbolic",
    "faddeev_kashaev1994",
    "kashaev1997",
    "turaev-viro1992",
    "neumann-zagier1985",
  ],
  tracking: ["qou-16nc", "qou-l71h", "qou-g5ue"],
  authorNotes: [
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
    "axiom-class",
    "open-problem",
    "conditional-on-class",
    "quantum-dilogarithm",
  ],
});
