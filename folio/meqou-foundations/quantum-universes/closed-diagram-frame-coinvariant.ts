import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:closed-diagram-frame-coinvariant",
  title: "Closed diagrams are frame-coinvariant",
  tags: ["frame-coaction", "closed-diagram", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0FrameCoinvariance.closed_frame_coinvariant",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe", "prop:closed-diagram-observer-independence"],
  proofs: ["prf:closed-diagram-frame-coinvariant"],
  cites: ["lyubashenko1995", "majid1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer removed from the closing paragraph (the later block rem:frame-vs-framing already ties the frame to prop:coend-ribbon-functional): \" (the right-coaction form is in [the ribbon-functional proposition](#prop:coend-ribbon-functional))\"" },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Corollary: closed diagrams frame-coinvariant (Recommended)\". Lean: QOU.PreTranscription.T0FrameCoinvariance.closed_frame_coinvariant (stage T0, any monoidal category, no Hopf or Haar structure used; 0 sorry)." },
  ],
});
