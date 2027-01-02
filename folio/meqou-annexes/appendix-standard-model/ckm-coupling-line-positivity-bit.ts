import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-coupling-line-positivity-bit",
  title: "Labelled weak strands, a positivity bit and an orientation mark exactly one coupling line",
  tracking: ["qou-juqp"],
  lean: {
    ref: "qou:QOU.StandardModel.CkmCouplingLinePositivity.marks_one_line",
    validation: "leanok",
  },
  uses: [
    "conj:ckm-three-plus-one-lines",
    "rem:ckm-coupling-line-stabiliser",
  ],
  cites: ["freedman-gukelberger-hastings-trebst-troyer-wang2012"],
  proofs: ["prf:ckm-coupling-line-positivity-bit"],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "flavor",
    "brings-surface",
    "generations",
    "galois",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Added on owner card 2026-12-28 05:40:51Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgPQVBH4bKoMhxSZdfUpsqCp), verbatim option \"Prove the reduction, keep open\" on \"Sharpen the CKM coupling-line premise to one positivity bit?\"; docs/coordination/owner-rulings.md. Lean: `QOU/StandardModel/CkmCouplingLinePositivity.lean` (`trace_sum`, `trace_prod`, `trace_galois_swap`, `exactly_one_trace_positive`, `positivity_not_galois_invariant`, `marks_one_line`, `swap_and_reverse_fix_line`, `swap_moves_line`, `no_positivity_leaves_two`, `no_orientation_leaves_two`, `no_labels_leaves_two`, `galois_moves_line`, `galois_orbit_full`), sorry-free, axioms propext, Classical.choice, Quot.sound. Bean qou-juqp stays open: why the coupling exponent is the one with positive real part is not derived.",
    },
  ],
});
