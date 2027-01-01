import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:trm-hopf-sigma1-sq-closed-form",
  label: "rem:trm-hopf-sigma1-sq-context",
  title: "The Hopf-link trace at $q_0$ and the $\\mathfrak{Q}_\\beta$ factorisation",
  uses: ["prop:trm-hopf-sigma1-sq-closed-form"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:trm-hopf-sigma1-sq-closed-form (owner standing rule 2026-12-11, rule 3: unproved trailing claims become a remark): the value at q_0, the equivalent forms, the Q_beta factorisation comparison and the epsilon-expansion coefficients, none of which the Lean formalises.",
    },
  ],
  tags: ["markov-trace", "hopf-braid"],
});
