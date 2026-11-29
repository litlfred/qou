import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skew-poisson-from-group",
  title: "Proof of Proposition 6.2.5",
  of: "prop:skew-poisson-from-group",
  uses: ["prop:skew-poisson-from-group"],
  cites: ["leitner2005"],
});
