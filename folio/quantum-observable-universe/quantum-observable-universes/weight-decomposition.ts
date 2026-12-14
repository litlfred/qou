import { definition } from "../../schema/builders";

export default definition({
  label: "def:weight-decomposition",
  defines: ["weight-decomposition"],
  title: "Weight decomposition",
  lean: { ref: "qou:QOU.WeightDecomposition",
    validation: "not_checked",
  },
  uses: [
    "def:maximal-torus",
    "def:higher-forms",
  ],
  examples: ["ex:weight-decomposition-def-su2"],
  tags: ["weight", "decomposition"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/weight-decomposition-0.svg", blockIndex: 0, hash: "43cbf0afa71b" },
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"The weight projections are distinct from the contact projections $\\pi_H$ and $\\pi_V = \\varTheta_A \\wedge \\iota_\\xi$ of the [categorical Reeb derivation](#def:categorical-reeb).\" (forward link; def:categorical-reeb now links back to the weight projections.)" },
  ],
});
