import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-dq-squared-horizontal",
  renamedFrom: ["conj:categorical-dq-squared-horizontal"],
  title: "$d_q^2$ on horizontal forms through the Lie derivative along $\\xi$",
  lean: { ref: "qou:QOU.DqSquaredHorizontal.categorical_dq_squared_horizontal", validation: "not_checked" },
  uses: ["prop:categorical-dq-squared", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-dq-squared-horizontal"],
  tags: ["exterior-derivative", "deformation", "contact-projection"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-m3ui; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). Lean: `QOU.DqSquaredHorizontal.categorical_dq_squared_horizontal`." },
  ],
});
