import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-q-connection-gauge-inheritance",
  renamedFrom: ["conj:categorical-q-connection-gauge-inheritance"],
  title: "When the categorical $q$-connection inherits the gauge freedom of its base connection",
  lean: { ref: "qou:QOU.QConnectionGauge.FormBimodule.gauge_inheritance", validation: "not_checked" },
  uses: ["def:categorical-connection", "def:categorical-q-connection", "prop:categorical-q-connection-unique", "prop:categorical-connection-unique"],
  proofs: ["prf:categorical-q-connection-gauge-inheritance"],
  tags: ["q-connection", "gauge"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-3ovr; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). Lean: `QOU.QConnectionGauge.FormBimodule.gauge_inheritance`; without centrality of $\\varTheta_A$ the unconditional statement is false, `QOU.QConnectionGauge.inheritance_fails`. The commutative case is also `MathlibExt.QConnectionGauge.gauge_inheritance` (bean qou-wlqv)." },
  ],
});
