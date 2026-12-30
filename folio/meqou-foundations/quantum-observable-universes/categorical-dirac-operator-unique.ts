import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-dirac-operator-unique",
  renamedFrom: ["conj:categorical-dirac-operator-unique"],
  title: "Uniqueness of the categorical Dirac operator",
  lean: { ref: "qou:QOU.CategoricalDirac.unique_of_contraction", validation: "not_checked" },
  uses: ["prop:categorical-dirac-operator-exists", "def:categorical-dirac-operator"],
  proofs: ["prf:categorical-dirac-operator-unique"],
  tags: ["uniqueness", "dirac-operator"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-sq0y; owner card 2026-12-22, verbatim option \"Open one PR with both\"; issue #17194). The connection term is a hypothesis, because the definition does not construct it from the connection. Lean: `QOU.CategoricalDirac.unique_of_contraction`." },
  ],
});
