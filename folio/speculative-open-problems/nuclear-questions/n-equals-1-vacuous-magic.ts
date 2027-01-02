import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:n-equals-1-vacuous-magic",
  renamedFrom: ["meqou-standard-model:prop:n-equals-1-vacuous-magic"],
  title: "Vacuous primality at $n = 1$",
  lean: {
    ref: "qou:QOU.Interactions.AlgebraicPrimality.one_isAlgebraicallyPrime",
    validation: "trivial",
  },
  uses: ["def:algebraic-primality"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-22", body: "The statement holds vacuously: 1 has no decomposition into two or more positive parts, so the Lean proof is a length bound and omega. Marked trivial after a hand check of the RT-3 blind-audit flag (owner card 2026-12-22, bean qou-da6d)." },
  ],
  tags: [
    "magic-numbers",
    "primality",
    "base-case",
    "vacuous-truth",
    "proved",
  ],
});
