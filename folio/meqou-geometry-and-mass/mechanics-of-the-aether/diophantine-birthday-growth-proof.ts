import { proof } from "../../schema/builders";

export default proof({
  label: "prf:diophantine-birthday-growth",
  title: "Proof of birthday-value collapse and Diophantine sign-trajectory separation",
  of: "thm:diophantine-birthday-growth",
  uses: ["thm:diophantine-birthday-growth"],
});
