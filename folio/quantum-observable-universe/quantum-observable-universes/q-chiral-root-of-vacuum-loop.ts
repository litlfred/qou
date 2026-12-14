import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-chiral-root-of-vacuum-loop",
  title: "The parameter q as a chiral root of the vacuum loop",
  tags: ["vacuum-ring", "aether-parameter", "chirality", "mirror", "frame-coaction"],
  interprets: "prop:loop-parameter-lift",
  lean: {
    ref: "qou:QOU.PreTranscription.T2ChiralLoopRoot.root_inv_root",
    validation: "not_checked",
  },
  uses: ["cor:vacuum-ring", "prop:loop-parameter-lift", "cor:closed-diagram-frame-coinvariant", "rem:frame-vs-framing"],
  cites: ["kassel1995", "turaev1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-13", body: "Owner card 2026-12-13 17:20:56Z, verbatim option: \"Yes, remark + Lean\". Lean: QOU.PreTranscription.T2ChiralLoopRoot (root_inv_root, hecke_from_root, loop_mirror_invariant, eigen_ratio_rescale), sorry-free, ring-first." },
  ],
});
