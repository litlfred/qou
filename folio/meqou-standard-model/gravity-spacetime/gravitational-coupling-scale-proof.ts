import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gravitational-coupling-scale",
  title: "Proof that the gravitational coupling is a scale in contact dimension $3$",
  uses: ["prop:gravitational-coupling-scale"],
  citedSteps: [{ cite: "jerison-lee1987" }],
});
