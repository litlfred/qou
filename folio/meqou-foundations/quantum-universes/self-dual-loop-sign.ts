import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:self-dual-loop-sign",
  title: "The loop of a rank-two self-duality: rescaling invariance and the snake sign",
  tags: ["self-dual", "snake-sign", "loop-value", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2SelfDualLoopSign.self_dual_loop_every_item",
    validation: "not_checked",
  },
  uses: ["def:snake-identity", "def:categorical-trace", "ex:universal-temperley-lieb-vacuum-ring"],
  proofs: ["prf:self-dual-loop-sign"],
  cites: ["kauffman-lins1994"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PreTranscription.T2SelfDualLoopSign.self_dual_loop_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim: \"Yes, with Lean (Recommended)\". Sign corrected by the analyst (2×2 hand computation): ν = −1 (symplectic snake) gives +(A² + A⁻²), ν = 1 gives Kauffman's −(A² + A⁻²). The snake sign does not single out a pivotal structure; changing the pivotal structure by the parity character flips it." },
  ],
});
