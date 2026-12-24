import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nilpotent-jordan-form-over-a-ring",
  title: "Proof: the Jordan form of a nilpotent endomorphism over any ring",
  of: "prop:nilpotent-jordan-form-over-a-ring",
  uses: ["prop:nilpotent-jordan-form-over-a-ring"],
  cites: ["szigeti2007jordan"],
});
