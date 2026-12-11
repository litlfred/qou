import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-prefix-causal-site",
  title: "Proof that prefixes of traces form a causal site",
  uses: ["prop:trace-prefix-causal-site"],
  cites: ["cartier-foata1969", "diekert1990", "diekert-rozenberg1995", "birkhoff1937", "nielsen-plotkin-winskel1981"],
});
