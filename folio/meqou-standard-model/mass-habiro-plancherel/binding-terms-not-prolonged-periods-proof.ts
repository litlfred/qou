import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-terms-not-prolonged-periods",
  title: "Proof that the binding terms are not prolonged periods of a finite-rank operator",
  uses: ["prop:binding-terms-not-prolonged-periods", "prop:prolonged-periods-fixed-depth"],
});
