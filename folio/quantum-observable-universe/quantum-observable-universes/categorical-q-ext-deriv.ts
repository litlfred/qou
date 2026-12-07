import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. The definition earlier did not say which projection $\\pi_V$ is; it now names the contact projection of the categorical Reeb derivation." },
  ],
  label: "def:categorical-q-ext-deriv",
  defines: ["categorical-q-ext-deriv"],
  title: "Categorical $q$-deformed exterior derivative",
  tags: ["exterior-derivative", "deformation"],
  lean: { ref: "qou:QOU.CategoricalQExtDeriv",
    validation: "leanok",
  },
  uses: [
    "def:categorical-connection",
    "def:categorical-reeb",
    "def:aether-parameter",
    "prop:positive-definite-dagger",
  ],
  examples: ["ex:q-ext-deriv", "ex:q-lie-bracket", "ex:q-connection", "ex:q-reeb-vector-field", "ex:q-reeb-flow", "ex:q-torsion-leaf"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-q-ext-deriv-0.svg", blockIndex: 0, hash: "1098849523c8" },
  ],

});
