import { definition } from "../../schema/builders";

export default definition({
  label: "def:confined-particle",
  defines: ["confined-particle"],
  title: "Confined particle",
  lean: { ref: "qou:QOU.BraidsAndKnots.ConfinedParticle",
    validation: "not_checked",
  },
  uses: [
    // Confinement is per-block Frobenius positivity, constraint (1) of this SDP.
    "prop:confinement-sdp",
  ],
  tags: [
    "confinement",
    "particle",
    "markov-class",
    "groebner-shirshov",
    "naming",
  ],
});
