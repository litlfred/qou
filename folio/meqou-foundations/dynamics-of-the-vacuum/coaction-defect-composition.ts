import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:coaction-defect-composition",
  title: "The coaction defect of a composite",
  tags: ["coaction", "comodule", "colinear", "leibniz", "ring-level", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2CoactionDefect.coaction_defect_composition",
    validation: "leanok",
  },
  uses: ["def:quantum-universe"],
  proofs: ["prf:coaction-defect-composition"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Dirac follow-up (d) of handover bean qou-h0v1: the telescoping lemma Def(f≫g) = f≫Def(g) + Def(f)≫(1⊗g), checked correct in #13361 and kept heuristic there. Lean QOU/PreTranscription/T2CoactionDefect.lean ([Preadditive C] [MonoidalCategory C], no coaction axioms).",
    },
  ],
});
