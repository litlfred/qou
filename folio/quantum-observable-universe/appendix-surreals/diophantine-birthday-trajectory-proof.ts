import { proof } from "../../schema/builders";

export default proof({
  label: "prf:diophantine-birthday-trajectory",
  of: "thm:diophantine-birthday-trajectory",
  title: "Proof of the birthday-trajectory separation",
  uses: ["thm:diophantine-birthday-trajectory"],
});
