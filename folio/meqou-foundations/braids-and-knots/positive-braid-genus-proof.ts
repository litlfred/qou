import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-braid-genus",
  of: "prop:positive-braid-genus",
  title: "Proof of the degree bound for the Conway polynomial and of the genus formulas",
  uses: ["prop:positive-braid-genus", "def:polygonal-link-type", "prop:alexander-theorem"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.genus_of_positive_braids_and_torus_links", validation: "leanok" },
});
