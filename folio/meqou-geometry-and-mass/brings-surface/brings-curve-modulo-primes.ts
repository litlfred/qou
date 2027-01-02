import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brings-curve-modulo-primes",
  title: "Bring's curve degenerates completely at the prime 2 and at no other prime",
  lean: { ref: "qou:QOU.MassTheory.BringTwoAdicReduction.bring_two_adic_totallyDegenerate" },
  proofs: ["prf:brings-curve-modulo-primes"],
  uses: ["meqou-foundations:def:brings-surface", "thm:klein-and-bring-elliptic-quotient-j-invariants", "prop:quartic-family-through-brings-curve"],
  cites: ["deligne-mumford1969", "riera-rodriguez-1992"],
  tags: ["bring", "reduction", "elliptic-curve", "arithmetic"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 3). Conditional in Lean: the four facts of the proof, the isogeny with a product of four elliptic curves, the value j = -25/2 for each of them, and the genus of the stable fibre are fields of structures (SplitReduction, RaynaudBridge) that the theorem takes as hypotheses. From them Lean proves (a) in bring_two_adic_totallyDegenerate and (b) for the prime 5 in bring_five_adic_b1_eq_zero; the same Lean argument, b1_eq_zero_of_forall_nonneg, covers every prime with non-negative valuation, but the valuation at the other primes is not stated in Lean. hypotheses_consistent shows that the hypotheses can hold together." },
  ],
});
