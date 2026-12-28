import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-filtration-bridge-general-argument",
  interprets: "conj:two-filtration-bridge-general",
  title: "Argument for two filtration bridge general (not a proof)",
  uses: ["conj:two-filtration-bridge-general", "prop:chern-simons-orientation", "thm:complex-volume-rogers"],
  cites: ["neumann2004"],
});
