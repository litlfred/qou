import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jsj-decomposition-linearity",
  title: "Proof of JSJ additivity of nucleon braids",
  uses: ["prop:jsj-decomposition-linearity"],
  cites: ["birman1974", "thurston1978", "gromov1982", "soma1981"],
  lean: { ref: "qou:QOU.BraidsKnots.JSJ_volume_additivity" },
});
