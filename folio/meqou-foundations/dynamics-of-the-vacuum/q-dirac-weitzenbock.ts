import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-dirac-weitzenbock",
  title: "Weitzenböck form of the square of d_q + δ",
  tags: ["dirac", "laplacian", "curvature", "weitzenbock", "varying-parameter", "ring-level", "pre-transcription"],
  cites: ["lichnerowicz1963", "schrodinger1932"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2DqVaryingParameter.q_dirac_weitzenbock",
    validation: "leanok",
  },
  uses: [
    "prop:dq-square-varying-parameter",
    "def:odd-dirac-operator",
    "thm:odd-dirac-square-laplacian",
    "meqou-geometry-and-mass:conj:categorical-lichnerowicz",
  ],
  proofs: ["prf:q-dirac-weitzenbock"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Dirac follow-up (b) of handover bean qou-h0v1: curvature/Lichnerowicz form of (𝒟^q)², read as the odd Dirac operator d_q + δ on forms (the degree-0 operator 𝒟_∇ is prop:dirac-square-varying-parameter). Lean QOU/PreTranscription/T2DqVaryingParameter.lean q_dirac_weitzenbock (dirac_q_weitzenbock, dirac_q_odd, curvature_even): ring identities, noncomm_ring.",
    },
  ],
});
