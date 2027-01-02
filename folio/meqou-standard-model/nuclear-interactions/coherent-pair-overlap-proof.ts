import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coherent-pair-overlap",
  of: "prop:coherent-pair-overlap",
  title: "Proof: Adding a pair to a shell of $\\Omega$ pair orbitals: the squared overlap is $k(\\Omega - k + 1)$",
  uses: ["prop:coherent-pair-overlap"],
  lean: { ref: "qou:QOU.Nuclear.AlphaSeniorityPreformation.coherent_pair_overlap_sq_commRing" },
});
