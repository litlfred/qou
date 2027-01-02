import { remark } from "../../schema/builders";

export default remark({
  label: "rem:body-asymptotics-catalog",
  title:
    "Catalog: body-paper analytic bounds in surreal $\\ordw$-form",
  interprets: "rem:conway-normal-form",
  uses: [
    "meqou-standard-model:rem:hecke-convergence-bound",
    "meqou-standard-model:rem:hoefsmit-scattering-pipeline",
    "meqou-standard-model:prop:jet-tower-convergence",
    "meqou-standard-model:rem:unified-iterative-correction",
    "meqou-standard-model:conj:feynman-classical-limit",
    "meqou-geometry-and-mass:prf:mobius-energy",
    "meqou-foundations:def:surreal-named-blowup-calculus",
    "rem:calculus-up-to-epsilon",
    "meqou-geometry-and-mass:prop:universal-braid-branching",
    "meqou-standard-model:rem:mass-endomorphism-jet-tower",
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
