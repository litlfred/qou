import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:commutator-second-order",
  title: "A commutator of meetings departs from the identity in second order",
  lean: { ref: "qou:QOU.BondCommutator.commutator_sub_one" },
  uses: [],
  proofs: ["prf:commutator-second-order"],
  tags: ["commutator", "curvature"],
});
