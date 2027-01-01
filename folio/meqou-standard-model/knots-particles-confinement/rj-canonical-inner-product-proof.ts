import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rj-canonical-inner-product",
  title: "Proof of Canonical bilinear form on $R(H_r(q))$ via Schur orthogonality",
  uses: ["prop:rj-canonical-inner-product", "meqou-geometry-and-mass:rem:markov-z-reconciliation", "meqou-foundations:thm:jones-markov-trace", "meqou-geometry-and-mass:prop:markov-trace-recursive-reducer"],
  cites: ["rosso-jones1993", "jones1987"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "The Adams-operation reading of the signs is proved: `QOU.SchurWeyl.PowerSumHooks.powerSum_eq_hooks` (BraidKnotOctonion/PowerSumHooks.lean), the power sum as the signed sum of the hook Schur functions, over every commutative ring and for every number of variables. In Lean it is the broken rim hook rule at `a = b = 1` and the empty partition.",
    },
    {
      kind: "note",
      date: "2026-12-23",
      body: "The product formula for the full twist in terms of Jucys-Murphy elements is proved in the text (Lean: gamma_pow_act, TorusFullTwist); uniqueness of the Markov trace links to the recursive reducer.",
    },
  ],
});
