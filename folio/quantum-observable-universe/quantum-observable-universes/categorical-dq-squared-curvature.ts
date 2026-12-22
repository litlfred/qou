import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-dq-squared-curvature",
  renamedFrom: ["conj:categorical-dq-squared-curvature"],
  title: "The two components of $d_q^2$ and its non-vanishing",
  lean: { ref: "qou:QOU.DqSquaredCurvature.dq_squared_components", validation: "not_checked" },
  uses: ["prop:categorical-dq-squared", "prop:categorical-dq-squared-horizontal", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-dq-squared-curvature"],
  tags: ["exterior-derivative", "deformation", "curvature"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-vor4; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). The conjectured single-term form $q^{-1}(1-q^{-1})\\,\\omega_V \\wedge [\\xi, \\alpha]$ is false in general and is replaced by the two-component formula. Lean: `QOU.DqSquaredCurvature.dq_squared_components`; counterexample to the single-term form: `QOU.DqSquaredCurvature.single_term_form_fails`, formalised for integer polynomial coefficients and integer $p = q^{-1}$; the text computes it for general $q$." },
  ],
});
