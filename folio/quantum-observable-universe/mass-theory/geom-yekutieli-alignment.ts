import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "conj:geom-yekutieli-alignment",
  title:
    "Geometric invariant $\\mathrm{Geom}(K)$ as rigid dualizing evaluation",
  lean: { ref: "qou:QOU.BraidsAndKnots.geom_yekutieli_alignment",
    validation: "not_checked",
  },
  uses: [
    "conj:topological-mass-formula",
    "prop:yekutieli-lifting",
    "conj:hyperbolic-volume-transcendence",
  ],
  cites: ["yekutieli2010", "yekutieli-zhang1999-auslander-dualizing"],
  tags: [
    "rigid-dualizing",
    "yekutieli",
    "frobenius-pairing",
    "self-duality",
    "thurston-geometrization",
    "volume-conjecture",
    "chern-simons",
  ],
});
