import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chebyshev-torus-coefficients-values",
  title: "Values of the Chebyshev crossing coefficients at the aether deformation parameter",
  interprets: "meqou-standard-model:def:chebyshev-torus-coefficients",
  tags: ["torus-knot", "chebyshev"],
  uses: [
    "meqou-standard-model:def:chebyshev-torus-coefficients",
  ],
});
