import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:standard-part-qou-universe",
  renamedFrom: ["prop:standard-part-of-universe"],
  title: "Standard part of a surreal weight universe: loss of non-symmetric braiding at $q = 1$ and preservation away from $\\pm 1$",
  lean: { ref: "qou:QOU.StandardPartOfUniverse.standard_part_of_universe", validation: "not_checked" },
  proofs: ["prf:standard-part-qou-universe"],
  uses: [
    "meqou-foundations:prop:weight-model",
    "meqou-foundations:def:quantum-observable-universe",
    "prop:infinitesimal-axiom-collapse",
  ],
  cites: ["robinson1966"],
  tags: ["surreal-numbers", "standard-part", "categorical", "braiding"],
});
