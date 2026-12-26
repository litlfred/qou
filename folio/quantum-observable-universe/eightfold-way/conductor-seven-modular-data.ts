import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:conductor-seven-modular-data",
  title: "Explicit modular data at conductor seven",
  lean: { ref: "qou:QOU.EightfoldWay.ConductorSevenModular.psl27_relations" },
  uses: ["prop:primitive-braid-rep-conductor-seven", "prop:integer-spin-rank-three-levels"],
  cites: ["rowell-stong-wang2009"],
  tags: ["eightfold-way", "braid-group", "conductor", "modular-data", "psl27"],
  proofs: ["prf:conductor-seven-modular-data"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 6). Covers ConductorSevenModular. Hypotheses: commutative ring R, zeta with Phi_7(zeta) = 0, epsilon with delta*epsilon = 1 (delta = 1 + 2(zeta + zeta^2 + zeta^4)); 7 != 0 for the trace inequality; R a domain with 7 != 0 for the scalar commutant. No ring with these data is constructed in the module. Cited, not formalised: the Coxeter-Moser presentation of PSL(2,7), the Ng-Schauenburg congruence property, the identification with the rank-3 category (Rowell-Stong-Wang). Does not restate the hypothesis of prop:primitive-braid-rep-conductor-seven (under a separate fix). Sorry-free; any commutative ring." },
  ],
});
