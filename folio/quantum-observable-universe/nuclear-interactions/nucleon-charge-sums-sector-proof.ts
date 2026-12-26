import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-charge-sums-sector",
  of: "prop:nucleon-charge-sums-sector",
  title: "Proof: The squared charges and the pair charges of a nucleon depend only on its sector",
  uses: ["prop:nucleon-charge-sums-sector"],
  lean: { ref: "qou:QOU.Nuclear.NucleonChargeSumsSectorOnly.sumSq_eq" },
});
