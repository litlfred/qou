import { proof } from "../../schema/builders";

export default proof({
  label: "prf:contact-distribution-rank-arithmetic",
  of: "prop:contact-distribution-rank-arithmetic",
  title: "Proof of the contact dimension and complex rank arithmetic",
  uses: ["prop:contact-distribution-rank-arithmetic"],
  lean: { ref: "qou:QOU.Eightfold.ContactDistributionRank.m_s_fails_either_reading" },
});
