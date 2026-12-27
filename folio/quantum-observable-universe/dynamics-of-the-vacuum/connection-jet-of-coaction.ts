import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:connection-jet-of-coaction",
  title: "The connection defect is the jet of the coaction defect",
  tags: ["coaction", "connection", "first-order-calculus", "jet", "ring-level", "pre-transcription"],
  cites: ["woronowicz1989", "beggs-majid2020"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2CoactionDefect.connection_jet_of_coaction",
    validation: "leanok",
  },
  uses: ["lem:coaction-defect-composition", "def:quantum-universe"],
  proofs: ["prf:connection-jet-of-coaction"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Owner card 2026-12-11 (thread tap), verbatim option: \"Add to 13449 as a proposition\", answering Carl's question \"and it is jet of frame coaction?\". Lean QOU/PreTranscription/T2CoactionDefect.lean, section Jet: jetConnection_eq_sub_unit ([MonoidalPreadditive C]), defect_counit, connection_defect_eq_jet, composition rule via defect_comp; bundled connection_jet_of_coaction. Axioms [propext].",
    },
  ],
});
