import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-radial-trace-log-premise",
  title: "Premise $P_f$ and the reading of the radial trace-log identities",
  interprets: "prop:mtower-radial-trace-log",
  uses: ["prop:mtower-radial-trace-log", "prop:mtower-verma-bar-and-framing-selection", "meqou-geometry-and-mass:def:mass-identity"],
  tags: ["mass-tower", "verma-module", "q-dilogarithm", "bar-involution", "open-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: SlotFockTrace.cost_union, SlotFockTrace.det_one_add_prodMap." },
    { kind: "status", date: "2026-12-11", body: "Moved here verbatim from the statement of `prop:mtower-radial-trace-log` by the result-completeness drain (owner standing rule 2026-12-11, rule 3: claims beyond the proved items move to a remark). The bar covariance of the Markov trace at convention D and of the Jones–Wenzl projectors is formalised elsewhere (`QOU/MassTheory/MTower/BarCovariance.lean`, `QOU.MTower.JonesWenzlBar.bar_jw`); the premise $P_f$ and the Verma/log-det form of the radial factor remain assumptions." },
  ],
});
