import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alexander-values-of-closed-three-braids",
  of: "prop:alexander-values-of-closed-three-braids",
  title: "Proof: The Alexander polynomial at $t = i$ of a knot that is a closed three-strand braid",
  uses: ["prop:alexander-values-of-closed-three-braids"],
  lean: { ref: "qou:QOU.LinkCarrier.conway_three_braid_knot_cases" },
});
