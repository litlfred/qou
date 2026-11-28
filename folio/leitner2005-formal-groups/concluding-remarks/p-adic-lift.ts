import { prose } from "../../schema/builders";

export default prose({
  label: "p-adic-lift",
  title: "Lifting to $\\mathbb{Z}_p$",
  uses: ["def:skew-poisson", "rem:multiplicative-basis-setup"],
  cites: ["leitner2005", "lazard1975", "dieudonne1973"],
});
