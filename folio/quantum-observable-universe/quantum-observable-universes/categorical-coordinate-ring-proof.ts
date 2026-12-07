import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-coordinate-ring",
  title: "Proof of the categorical-coordinate ring $R[i, q^{\\pm 1}]$ of chart-transition data on $\\mathbb{P}_q(V)$",
  uses: ["prop:categorical-coordinate-ring", "rem:affine-chart-origin-of-i-and-q", "rem:braiding-unit-circle-convention", "rem:i-as-braiding-orientation"],
});
