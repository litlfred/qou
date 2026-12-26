import { remark } from "../../schema/builders";

export default remark({
  label: "rem:body-asymptotics-catalog",
  title:
    "Catalog: body-paper analytic bounds in surreal $\\ordw$-form",
  interprets: "rem:conway-normal-form",
  uses: [
    "rem:hecke-convergence-bound",
    "conj:hoefsmit-scattering-pipeline",
    "prop:jet-tower-convergence",
    "rem:unified-iterative-correction",
    "conj:feynman-classical-limit",
    "prf:mobius-energy",
    "def:surreal-blowup-calculus",
    "rem:calculus-up-to-epsilon",
    "prop:universal-braid-branching",
    "rem:mass-endomorphism-jet-tower",
  ],
  tags: [
    "surreal-numbers",
    "asymptotic",
    "valuation",
    "leading-exponent",
    "back-reference",
    "catalog",
    "big-o",
  ],
});
