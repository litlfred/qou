import { proof } from "../../schema/builders";

export default proof({
  label: "prf:form-b-two-loop-exclusive",
  of: "prop:form-b-two-loop-exclusive",
  title: "Proof that Form B and the two-loop conjecture exclude each other",
  uses: ["prop:form-b-two-loop-exclusive"],
});
