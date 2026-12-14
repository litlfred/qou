import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-dq-squared-curvature",
  tracking: ["qou-vor4"],
  title: "Curvature form and non-vanishing of $d_q^2$",
  uses: [
    "prop:categorical-dq-squared",
    "def:categorical-q-ext-deriv",
    "def:categorical-reeb",
  ],
  tags: ["exterior-derivative", "deformation", "curvature"],
});
