import { proof } from "../../schema/builders";

export default proof({
  label: "prf:volume-form-stationary",
  title: "Proof that the volume form is a stationary action",
  uses: ["thm:volume-form-stationary", "def:fundamental-object"],
});
