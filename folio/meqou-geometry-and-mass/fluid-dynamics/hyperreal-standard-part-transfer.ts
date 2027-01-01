import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperreal-standard-part-transfer",
  renamedFrom: ["thm:hyperreal-limit-transfer"],
  title: "Hyperreal standard-part limit transfer and order preservation on $\\mathbb{R}^*$",
  lean: { ref: "qou:QOU.AppendixSurreals.HyperrealTransfer.hyperreal_limit_transfer", validation: "leanok" },
  proofs: ["prf:hyperreal-standard-part-transfer"],
  uses: [],
  cites: ["robinson1966", "conway1976"],
  tags: ["hyperreals", "standard-part", "nonstandard-analysis", "limit-transfer"],
});
