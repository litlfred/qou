import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-curve-modulo-primes",
  of: "prop:brings-curve-modulo-primes",
  title: "Proof: Bring's curve degenerates completely at the prime 2 and at no other prime",
  uses: ["prop:brings-curve-modulo-primes"],
  cites: ["silverman2009", "silverman1994", "sga7-ix", "serre-tate1968", "raynaud1970"],
  lean: { ref: "qou:QOU.MassTheory.BringTwoAdicReduction.bring_two_adic_totallyDegenerate" },
});
