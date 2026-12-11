import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:pre-transcription-functor-boundary-spine",
  title: "Pre-transcription functor-boundary spine across stages T0, T1, and T2",
  cites: [
    "bruguieres2000",
    "bressler-nest-tsygan2002a",
    "bressler-gorokhovsky-nest-tsygan2007",
    "bruguieres-virelizier2008",
    "bressler-gorokhovsky-nest-tsygan2008",
    "bruguieres-natale2011",
  ],
  tags: [
    "functor-boundary",
    "pre-transcription",
    "braided-category",
    "gerbe-obstruction",
    "dirac-operator",
    "hecke-wedge",
  ],
  proofs: ["prf:pre-transcription-functor-boundary-spine"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2BraidedPreFibre.pre_transcription_functor_boundary_spine",
    validation: "leanok",
  },
  uses: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Milestone qou-5vkl / epic qou-pt00 / bean qou-pt01: master pre-fibre spine theorem QOU.PreTranscription.T2BraidedPreFibre.pre_transcription_functor_boundary_spine (0 sorry, 0 custom axioms, 0 classical, 0 Real imports, 0 Matrix, 0 ModuleCat, 0 Field).",
    },
  ],
});
