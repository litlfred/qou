import { proof } from "../../schema/builders";

export default proof({
  label: "prf:demazure-standard-columns",
  title: "Proof that Demazure characters are sums over standard column sequences",
  uses: ["prop:demazure-standard-columns"],
  citedSteps: [{ cite: "bjorner-brenti2005" }],
});
