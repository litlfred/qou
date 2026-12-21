import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:even-twist-action-convexity",
  title: "The trace of an even twist is convex in the twist",
  lean: {
    ref: "qou:QOU.ParticleInteractions.EvenTwistActionConvexity.even_twist_triple_excess",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-action",
    "thm:ew-triplet-far-commuting-minimal",
  ],
  proofs: ["prf:even-twist-action-convexity"],
  tags: ["electroweak", "torus-link", "hecke-algebra", "trace", "least-action", "convexity", "provable"],
});
