import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-filtration-bridge-general-argument",
  interprets: "conj:two-filtration-bridge-general",
  title: "Argument for two filtration bridge general (not a proof)",
  uses: ["conj:two-filtration-bridge-general", "meqou-geometry-and-mass:prop:hyperbolic-cs-orientation-sign", "meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume"],
});
