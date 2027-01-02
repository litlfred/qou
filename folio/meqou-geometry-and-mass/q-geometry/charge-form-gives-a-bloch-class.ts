import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charge-form-gives-a-bloch-class",
  title: "A symmetric form on charged lines gives an element of the Bloch group",
  lean: { ref: "qou:QOU.Archimedean.ChargeFormBloch.charge_form_bloch_statement" },
  proofs: ["prf:charge-form-gives-a-bloch-class"],
  uses: [
    "cor:figure-eight-bloch-class",
    "thm:five-two-complement",
    "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class",
    "meqou-foundations:prop:pre-archimedean-five-two-bloch-class",
    "prop:pre-archimedean-pretzel-237-bloch-class",
    "prop:bloch-class-of-twist-knots",
  ],
  cites: ["nahm2007"],
  tags: ["bloch-group", "nahm-equation", "gluing-equations", "figure-eight-knot", "five-two-knot", "pretzel-knot"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (\"One general section, plus two fixes\"). Lean, sorry-free, standard axioms: `QOU/MassTheory/ChargeFormBloch.lean`; (a) `smul_chargeClass_mem`, (b) `wedge_eq_zero_iff`, (c) `fig8_case`, `fiveTwo_case`, `pretzel_case`. The version with logarithms, in the extended Bloch group over any commutative ring, is `QOU.Core.ChargeForm.Point.extClass_mem`. `QOU.Core.ChargeForm.diagram` attaches a charge form to a link diagram; the page does not use it." },
  ],
});
