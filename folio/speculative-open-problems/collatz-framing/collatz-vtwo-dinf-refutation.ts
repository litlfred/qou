import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-vtwo-dinf-refutation",
  title: "Structural refutation of $[2]_q$-adic valuation descent on $D_\\infty$",
  interprets: "meqou-foundations:thm:q-affine-convergence",
  lean: {
    ref: "qou:QOU.Observations.collatz_vtwo_dinf_refutation",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.Observations.collatz_vtwo_dinf_refutation (descent_measure_pos_off_target, not_descent_of_vanishes_off_target, laurentTwoVal_qOdd, witnessP jumping v_[2] : 0 -> 7 on D_infty; bean qou-4atn, PR #6042), together with collatz_vtwo_obstruction, collatz_vtwo_domain_rescope, and collatz_vtwo_cycle_descent (beans qcz11..qcz14).",
    },
  ],
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "def:collatz-contact-boundary",
    "meqou-foundations:def:skein-two-q-adic-valuation",
  ],
  tags: ["collatz", "valuation-descent", "obstruction", "rung-1a"],
});
