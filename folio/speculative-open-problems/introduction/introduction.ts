import { chapter, section } from "../../schema/builders";

export default chapter({
  tabLabel: "I",
  title: "Introduction and the Causal--Logical Horizon Root (Rung 0)",
  label: "chap:speculative-intro",
  sections: [
    section({
      title: "Scope, epistemic boundary, and the six-rung hierarchy",
      label: "sec:speculative-scope",
      blocks: [
        "speculative-purpose",
        "speculative-scope-intro",
      ],
    }),
    section({
      title: "Local deformation field conventions and cross-paper references",
      label: "sec:aether-parameter",
      blocks: [
        "aether-parameter-conventions",
      ],
    }),
    section({
      title: "Rung 0: Causal writhe, Tarski decidability, Lawvere diagonalisation, and stratified consistency",
      label: "sec:logical-horizon-root",
      blocks: [
        "logical-horizon-root-intro",
        "causal-writhe-and-tarski-decidability",
        "graded-godel-consistency-reflection",
        "lacunary-qseries-logical-bridge",
      ],
    }),
  ],
});
