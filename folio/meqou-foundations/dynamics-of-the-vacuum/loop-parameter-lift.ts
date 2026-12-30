import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:loop-parameter-lift",
  title: "Lifting a loop value to a parameter, and the branch points",
  tags: ["aether-parameter", "ground-ring", "pre-transcription", "branch-point"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2LoopParameterLift.loop_parameter_lift",
    validation: "not_checked",
  },
  uses: ["def:categorical-trace", "def:aether-parameter", "rem:q-generic-ground-ring"],
  proofs: ["prf:loop-parameter-lift"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Loop-value convention changed to d = q + q^{-1} (owner tap 2026-12-18 23:21Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa, \"Yes, all four, one PR each\"): the quadratic is now t^2 - d t + 1 and the classical branch point is d = 2. Earlier notes use the old Kauffman sign d = -(q + q^{-1})." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"q(x) lift of d(x) as proposition\"; owner: \"add tracking beans... see if provable or resoanable conjecture. if so add to main paper.\" Proved at stage T2 (QOU.PreTranscription.T2LoopParameterLift). Gives the algebraic reason behind bean qou-v1jg (a q-gradient interface forced through q = 1): at the branch point d = -2 a moving loop value has no first-order lift. Tracking bean qou-k4lp." },
  ],
});
