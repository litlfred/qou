import { proof } from "../../schema/builders";

export default proof({
  label: "prf:volume-form-of-a-sum",
  title: "Proof that the volume form of a sum gives both laws and the crossing law",
  uses: ["thm:volume-form-of-a-sum", "thm:volume-form-stationary"],
});
