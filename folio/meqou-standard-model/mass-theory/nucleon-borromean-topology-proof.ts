import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-borromean-topology",
  title: "Proof of nucleon Borromean topology",
  uses: ["lem:nucleon-borromean-topology", "meqou-geometry-and-mass:thm:closed-braid-simplicial-volume"],
});
