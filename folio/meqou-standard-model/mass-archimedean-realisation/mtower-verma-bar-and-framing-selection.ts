import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-verma-bar-and-framing-selection",
  lean: { ref: "qou:QOU.MTowerF10.RadialTraceLog.mtower_verma_bar_framing_statement", validation: "not_checked" },
  title: "Selection of the Verma weight and of the framing by bar invariance and Markov stabilisation",
  uses: [
    "prop:mtower-radial-trace-log",
    "meqou-geometry-and-mass:def:mass-identity"
  ],
  proofs: [
    "prf:mtower-verma-bar-and-framing-selection"
  ],
  tags: [
    "mass-tower",
    "verma-module",
    "bar-involution",
    "markov-trace"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 4 of `prop:mtower-radial-trace-log` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is `mtower_verma_bar_framing_statement`, a projection of `mtower_radial_trace_log` onto `verma_power_sum_hasSum`, `qint_bar`, `verma_coeff_real`, `verma_log_det_hasSum`, `verma_bar_iff`, `framing_iff` and `per_strand_bar_iff`; not checked by lean-direct (see the note on `prop:mtower-radial-trace-log`)."
    }
  ],
});
