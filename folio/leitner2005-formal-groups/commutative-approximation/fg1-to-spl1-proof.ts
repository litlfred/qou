import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:morphism-to-skew-poisson",
  title: "Proof of Proposition 6.3.3",
  of: "prop:morphism-to-skew-poisson",
  uses: ["prop:morphism-to-skew-poisson", "prop:change-of-coordinates"],
  cites: ["leitner2005"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the step left to an analogy with Proposition 6.3.1 is written out (reduction to letters, then a case split on the subgroup indices)." },
  ],
});
