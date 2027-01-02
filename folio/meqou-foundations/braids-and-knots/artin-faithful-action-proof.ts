import { proof } from "../../schema/builders";

export default proof({
  label: "prf:artin-faithful-action",
  title: "Proof of Artin's theorem by combing",
  of: "prop:artin-faithful-action",
  uses: ["prop:artin-faithful-action"],
});
