import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fundamental-object-simple-observable-quotient",
  lean: {
    ref: "qou:QOU.StandardModel.fundamental_object_simple_observable_quotient",
    validation: "leanok",
  },
  title:
    "The transcription of the endomorphisms of the fundamental object is a character, and simplicity is faithfulness",
  uses: [
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "def:quantum-universe",
    "thm:braiding-naturality-simplicity-and-euler-divided-powers",
    "thm:fundamental-object-simple",
  ],
  cites: ["reshetikhin-turaev1990"],
  proofs: ["prf:fundamental-object-simple-observable-quotient"],
  tags: ["fundamental-object", "braiding", "schur-simplicity", "transcription"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.fundamental_object_simple_observable_quotient. Axioms propext, Classical.choice, Quot.sound at most. Issue #21160." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Narrative for `QOU/StandardModel/N68ChiralityTranscribedSimplicity.lean` (owner, 2026-12-17, verbatim: 'add narrative for lean'). Items map to `dj_chirality_iff` (1), `transcribed_endo_braiding_natural`, `n68_transcribed_simplicity_of_chirality`, `transcriptionCharacter`, `transcription_eq_scalar_character`, `transcriptionCharacter_surjective` (2), `observational_quotient_is_scalar` (3), `n68_iff_transcription_faithful` (4), `snakeRetract_whiskerLeft`, `faithful_on_end_of_faithful_on_end_tensor` (5), `n68_jet_counterexample` (6). 0 sorry; axioms propext, Quot.sound. Former named choice N68 was retired on this basis (PR 15411). Record: docs/audits/2026-12-17-n68-chirality-observable-quotient.md.",
    },
  ],
});
