import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skew-poisson-integration",
  title: "Proof of Integration of skewed-Poisson structures",
  uses: ["prop:skew-poisson-integration"],
  citedSteps: [{ cite: "leitner2005" }],
});
