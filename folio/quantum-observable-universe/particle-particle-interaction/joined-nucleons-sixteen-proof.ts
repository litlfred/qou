import { proof } from "../../schema/builders";

export default proof({
  label: "prf:joined-nucleons-sixteen",
  of: "thm:joined-nucleons-sixteen",
  title: "A joined pair of nucleons has at least sixteen crossings",
  uses: ["thm:joined-nucleons-sixteen", "prop:joining-cost", "thm:borromean-word-minimal"],
  lean: { ref: "qou:QOU.JoiningCost.two_nucleons" },
});
