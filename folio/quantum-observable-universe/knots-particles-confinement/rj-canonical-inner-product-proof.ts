import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rj-canonical-inner-product",
  title: "Proof of Canonical bilinear form on $R(H_r(q))$ via Schur orthogonality",
  uses: ["prop:rj-canonical-inner-product", "rem:markov-z-reconciliation", "thm:jones-markov-trace", "prop:markov-trace-recursive-reducer"],
  cites: ["rosso-jones1993", "jones1987"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The product formula for the full twist in terms of Jucys-Murphy elements is proved in the text (Lean: gamma_pow_act, TorusFullTwist); uniqueness of the Markov trace links to the recursive reducer.",
    },
  ],
});
