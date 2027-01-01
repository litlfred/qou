import { remark } from "../../schema/builders";

export default remark({
  label: "rem:inter-shell-operator-remark",
  title: "Reading of the inter-shell operator",
  interprets: "meqou-standard-model:def:inter-shell-operator",
  tags: ["shell", "torus-knot"],
  uses: [
    "meqou-standard-model:def:inter-shell-operator",
    "meqou-standard-model:def:chebyshev-torus-coefficients",
  ],
});
