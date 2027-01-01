import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:even-twist-action-convexity",
  title: "The trace of an even twist is convex in the twist",
  lean: {
    ref: "qou:QOU.ParticleInteractions.EvenTwistActionConvexity.even_twist_action_convexity",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:categorical-action",
    "thm:ew-triplet-far-commuting-minimal",
  ],
  proofs: ["prf:even-twist-action-convexity"],
  tags: ["electroweak", "torus-link", "hecke-algebra", "trace", "least-action", "convexity", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-evtw. lean.ref now names one theorem that states every item, in the sidecar file; no sorry, standard axioms only." },
  ],
});
