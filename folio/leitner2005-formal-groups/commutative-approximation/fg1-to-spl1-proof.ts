import { proof } from "../../schema/builders";

export default proof({
  label: "prf:morphism-to-skew-poisson",
  title: "Proof of Proposition 6.3.3",
  of: "prop:morphism-to-skew-poisson",
  uses: ["prop:morphism-to-skew-poisson", "prop:change-of-coordinates"],
  cites: ["leitner2005"],
});
