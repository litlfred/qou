import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:joined-nucleons-sixteen",
  title: "A joined pair of nucleons has at least sixteen crossings",
  lean: { ref: "qou:QOU.JoiningCost.two_nucleons" },
  uses: ["prop:joining-cost", "thm:borromean-word-minimal"],
  proofs: ["prf:joined-nucleons-sixteen"],
  tags: ["key-result", "crossing-number", "joining", "nucleon-bond"],
});
