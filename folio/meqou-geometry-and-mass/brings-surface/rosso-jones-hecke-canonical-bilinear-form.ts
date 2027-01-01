import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rosso-jones-hecke-canonical-bilinear-form",
  renamedFrom: ["prop:rj-canonical-inner-product"],
  title: "Canonical Rosso--Jones bilinear form on $R(H_r(q))$ and two-row non-degeneracy",
  lean: {
    ref: "qou:QOU.SchurWeyl.RossoJonesForm.canonical_bilinear_form",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:jones-markov-trace", "prop:cohomological-embedding"],
  proofs: ["prf:rosso-jones-hecke-canonical-bilinear-form"],
  cites: ["rosso-jones1993", "wenzl1988", "jones1987"],
  tags: ["rosso-jones", "markov-trace", "bilinear-form", "hecke-algebra"],
});
