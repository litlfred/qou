import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-commutator-of-meetings",
  title: "The bond of two nucleons is a commutator of two meetings",
  lean: { ref: "qou:QOU.BondCommutator.bond_two_meetings" },
  uses: ["prop:photon-vertex-cube-commutator", "def:categorical-time"],
  proofs: ["prf:bond-commutator-of-meetings"],
  tags: ["key-result", "nucleon-bond", "pure-braid", "commutator", "borromean"],
});
