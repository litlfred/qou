import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quotient-atom-almost-every-power",
  title: "Proof of Term count of the quotient atom for almost every crossing power",
  of: "prop:quotient-atom-almost-every-power",
  uses: ["prop:quotient-atom-almost-every-power", "conj:shell-closure-nf-term-count"],
});
