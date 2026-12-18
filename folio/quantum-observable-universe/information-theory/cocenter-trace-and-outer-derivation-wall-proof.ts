import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cocenter-trace-and-outer-derivation-wall",
  of: "prop:cocenter-trace-and-outer-derivation-wall",
  title:
    "Proof of Hochschild cocenter factorisation, conjugation quantifier blindness, and outer-derivation criterion",
  uses: [
    "prop:cocenter-trace-and-outer-derivation-wall",
    "prop:block-rigidity",
  ],
  cites: ["weibel1994", "geckpfeiffer2000", "jones1987"],
});
