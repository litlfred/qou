import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:lr-tensor-character-bridge",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.lr_tensor_character_bridge",
    validation: "not_checked",
  },
  title:
    "LR comultiplication bridge for tensor-product braids (trivial-interface, k-factor specialisation)",
  tags: ["hecke-algebra", "littlewood-richardson", "symmetric-functions",
         "markov-trace", "compute-bridge", "atomic-physics-specialisation"],
  uses: [
    "prop:hecke-branching-trace-decomposition",
    "prop:wenzl-bridge-applicability-qou",
    "def:canonical-braid-interface-composition",
  ],
  cites: ["wenzl1988", "macdonald1995", "geckpfeiffer2000", "ram1991"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling takes the sum-over-copies as its hypothesis and derives the displayed form, so the two claims are kept apart." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `lr_tensor_character_bridge` derives the displayed Littlewood–Richardson factorisation from the assumed sum-over-copies decomposition of the tensor character (a class field); that decomposition, the restriction of $V_\\nu$ along the parabolic chain, is not formalised." },
  ],
});
