import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rosso-jones-hecke-canonical-bilinear-form",
  title: "Proof of prop:rosso-jones-hecke-canonical-bilinear-form",
  proves: "prop:rosso-jones-hecke-canonical-bilinear-form",
  tags: ["rosso-jones", "markov-trace", "bilinear-form", "hecke-algebra"],
  cites: ["rosso-jones1993", "jones1987"],
  uses: ["prop:rosso-jones-hecke-canonical-bilinear-form", "rem:markov-z-reconciliation", "meqou-foundations:thm:jones-markov-trace", "prop:markov-trace-recursive-reducer"],
});
