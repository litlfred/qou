import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:weyl-centre-scalar",
  title: "Inner derivations of a commutative algebra vanish; an element commuting with a generating set is central",
  lean: { ref: "qou:QOU.Information.eq_algebraMap_of_commute_gen",
    validation: "not_checked",
  },
  uses: ["prop:cocenter-trace-and-outer-derivation-wall"],
  proofs: ["prf:weyl-centre-scalar"],
  tags: ["derivation", "inner-derivation", "centre", "weyl-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for an InformationTheory Lean module with no block (bean qou-fbit, epic qou-qm2d; owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM2h6iSGvSPCo2fXBen72Ejh). Module: lean/QOU/InformationTheory/WeylCentre.lean, no sorry and no axiom. Part 1 is innerDerivation_eq_zero and not_isInner_of_ne_zero; part 2 is mem_center_of_commute_gen; part 3 is eq_algebraMap_of_commute_gen." },
  ],
});
