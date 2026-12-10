import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uqsu4-casimir-from-full-twist",
  lean: {
    ref: "qou:QOU.Nuclear.UqSU4CasimirFromFullTwist.uqSU4_casimir_from_full_twist",
  },
  title:
    "The full twist pins the $U_q(\\mathfrak{su}_4)$ Casimir of a Young shape",
  uses: [
    "prop:alpha-shift-torus-knot",
    "prop:hoefsmit-seminormal-form",
    "prop:jucys-murphy-four-row-wigner-cusp",
  ],
  cites: [
    "wigner1937",
    "ram1997",
    "jimbo1986",
    "drinfeld1990",
    "reshetikhin-turaev1990",
  ],
  proofs: ["prf:uqsu4-casimir-from-full-twist"],
  tags: [
    "jucys-murphy",
    "full-twist",
    "wigner-su4",
    "casimir",
    "hecke-algebra",
    "seminormal-form",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-10",
      body: "Restates the A9 premise (`UqSU4CasimirOfYoungShape`, vacuous as stated: `QContentPowerSum.uqSU4_instance_twice_jm`) as the class `UqSU4CasimirOfFullTwist`, which ties the Casimir to the full-twist operator. Instance and uniqueness are proved over a commutative ring with `q` a unit in `QOU/Nuclear/UqSU4CasimirFromFullTwist.lean` (0 `sorry`, standard axioms, no `classical` tactic, no field binder). The operator half (the full-twist eigenvalue and its uniqueness on every seminormal block) is `seminormalRep_gamma_pow` and `seminormalRep_gamma_pow_exponent_unique` in `BraidKnotOctonion/AlphaShiftTorus/FullTwistValuation.lean`, under that file's existing field binder. Owner card 2026-12-10 \"D1 Wigner from full twist (Recommended)\"; bean qou-8d6i. The statement change awaits the owner's approval on the draft PR.",
    },
  ],
});
