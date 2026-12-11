import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Owner card 2026-12-11 (\"Apply all\"): conjecture voice (no inner Proposition, argument marked heuristic); Part 3 mirror ratio corrected to -1 in the torus regime; the Lean placeholder class GeomYekutieliAlignmentContext (its fields assumed the conclusion) retired to fsh-guts and lean.ref removed. Bean qou-cxac tracks defining the rigid dualizing evaluation on knot complements." },
  ],
  label: "conj:geom-yekutieli-alignment",
  title:
    "Geometric invariant $\\mathrm{Geom}(K)$ as rigid dualizing evaluation",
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
