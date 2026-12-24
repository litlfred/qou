import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dq-square-varying-parameter",
  title: "The square of d_q with a varying graded-central parameter",
  tags: ["dirac", "q-exterior-derivative", "varying-parameter", "graded-centrality", "ring-level", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2DqVaryingParameter.dq_square_varying_parameter",
    validation: "leanok",
  },
  uses: [
    "def:aether-parameter",
    "prop:categorical-dq-squared",
    "conj:categorical-dq-squared-curvature",
    "prop:dirac-square-varying-parameter",
  ],
  proofs: ["prf:dq-square-varying-parameter"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Dirac follow-ups (a) and (b) of handover bean qou-h0v1: the graded-centrality hypothesis for d_q with a varying parameter, and the curvature form of d_q². Lean QOU/PreTranscription/T2DqVaryingParameter.lean: items 1–2 are ring identities in E (noncomm_ring); items 3–4 are stated in a ring Ω of forms with d : Ω →+ Ω, Leibniz at q̂ and q̂⁻¹, d 1 = 0 and centrality of q̂ against dq̂ and Θ. Agrees with the handover's d(T_q da) = −q⁻²dq∧π_H da + (q⁻¹ − 1)d(π_H da), since d π_V d = −d π_H d.",
    },
  ],
});
