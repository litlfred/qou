import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-lichnerowicz",
  title: "Proof of Categorical Lichnerowicz: $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac{1}{4}\\,\\mathrm{Sc}_q$",
  uses: ["prop:categorical-lichnerowicz"],
  cites: ["lichnerowicz1963"],
});
