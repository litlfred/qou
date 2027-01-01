import { proof } from "../../schema/builders";

export default proof({
  label: "prf:general-tower-riemann-weyl-lovelock-exhaustion",
  proves: "thm:general-tower-riemann-weyl-lovelock-exhaustion",
  title:
    "General-tower Riemann--Weyl--Ricci decomposition and Lovelock uniqueness",
  uses: [
    "thm:general-tower-riemann-weyl-lovelock-exhaustion",
  ],
  tags: [
    "curvature",
    "weyl-tensor",
    "lovelock",
    "dimension-selection",
  ],
});
