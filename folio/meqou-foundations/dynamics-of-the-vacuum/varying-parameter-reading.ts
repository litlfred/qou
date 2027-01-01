import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:varying-parameter-reading",
  title: "A frame-independent reading sees only the average of a varying parameter",
  tags: ["coaction", "haar-integral", "varying-parameter", "frame-independence", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2VaryingParameterReading.varying_parameter_reading",
    validation: "leanok",
  },
  uses: ["def:quantum-universe", "def:aether-parameter", "def:quantum-planck-constant"],
  proofs: ["prf:varying-parameter-reading"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body:
        "Owner 2026-12-27 12:45Z, verbatim: \"more proper \"a non-constant q inside of a nucleous isn't directly\"\" (the last word, 'observable', completed by the coordinator). Owner card, verbatim option: \"Add it and fix the sentence\". The derivation gives no length scale, and it takes as input that the region is read as a whole by one frame-independent reading. Bean qou-geov.",
    },
  ],
});
