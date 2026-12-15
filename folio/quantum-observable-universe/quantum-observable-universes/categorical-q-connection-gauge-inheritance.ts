import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Commutative case proved (bean qou-wlqv, owner card 2026-12-15 \"Strengthen seven weak Lean proofs\"): MathlibExt.QConnectionGauge.gauge_inheritance, for a commutative R-algebra A, an A-module of one-forms, an A-linear contraction and any scalar q^{-1}, shows that if two connection terms differ by a derivation then their q-deformations differ by the derivation q^{-1}\\delta + (1 - q^{-1})(\\iota_\\xi\\delta)\\Theta_A; nablaQ_sub records the affine dependence on the connection. The noncommutative case stays open." },
  ],
  label: "conj:categorical-q-connection-gauge-inheritance",
  title: "The categorical $q$-connection inherits the gauge freedom of its base connection",
  uses: [
    "def:categorical-q-connection",
    "prop:categorical-q-connection-unique",
    "prop:categorical-connection-unique",
  ],
  tracking: ["qou-3ovr"],
  tags: ["q-connection", "gauge", "conditional"],
});
