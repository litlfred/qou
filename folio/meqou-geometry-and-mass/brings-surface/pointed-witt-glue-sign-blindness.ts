import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pointed-witt-glue-sign-blindness",
  renamedFrom: ["prop:hypercharge-glue-witt-class"],
  title: "Witt glue of (ℤ/3) × (ℤ/2) × (ℤ/30) has order two and is sign-blind",
  uses: [
    "prop:levi-grading-sign-is-bring-orientation",
    "meqou-foundations:prop:unit-tangent-lift-blind-to-levi-sign",
  ],
  cites: ["dgno2010", "etingof-gelaki-nikshych-ostrik2015-tensor-categories"],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.hypercharge_glue_witt_class",
  },
  proofs: ["prf:pointed-witt-glue-sign-blindness"],
  tags: ["brings-surface", "witt-group", "braided-fusion", "levi-grading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.HyperchargeWitt.hypercharge_glue_witt_class. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-12-04",
      body: "Sorry-free (`HyperchargeWittClass.lean`): glue_iff, glue_exists_iff_level, perp_eq_span, quotient_form, su5_witt_order_two, glue_sign_blind. Named choices: level one on Z/3 and Z/2 factors and n = 30 Y; sign of Y stays open.",
    },
  ],
});
