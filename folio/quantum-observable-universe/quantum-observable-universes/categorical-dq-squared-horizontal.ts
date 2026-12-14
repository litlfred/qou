import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-dq-squared-horizontal",
  title: "$d_q^2$ on horizontal forms through the Lie derivative along $\\xi$",
  uses: ["prop:categorical-dq-squared", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  tracking: ["qou-m3ui"],
  tags: ["exterior-derivative", "deformation", "contact-projection"],
});
