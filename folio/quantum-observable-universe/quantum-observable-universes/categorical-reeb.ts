import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. This block now defines the contact projections $\\pi_V = \\varTheta_A \\wedge \\iota_\\xi$, $\\pi_H = \\mathrm{id} - \\pi_V$. The first condition earlier read \"it generates vertical forms: $\\pi_V \\circ d = \\iota_\\xi d\\varTheta_A$\", with $\\pi_V$ taken from the weight decomposition; it now names that projection $\\mathrm{wt}_{\\neq 0}$, since reading it with the contact projection would define $\\xi$ through a projection built from $\\xi$." },
  ],
  label: "def:categorical-reeb",
  defines: ["categorical-reeb", "contact-projection"],
  title: "Categorical Reeb derivation",
  lean: { ref: "qou:QOU.CategoricalReeb",
    validation: "not_checked",
  },
  uses: ["def:weight-decomposition"],
  examples: ["ex:reeb-su2", "ex:connection-su2"],
  tags: ["reeb", "derivation"],
});
