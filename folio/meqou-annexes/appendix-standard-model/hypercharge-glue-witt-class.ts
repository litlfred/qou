import { proposition } from "../../schema/builders";

/**
 * The Z/6 centre glue of SU(3)_1 x SU(2)_1 x U(1) as an isotropic-subgroup (Witt-class)
 * condition: forces Y_Q = +-1/6 modulo 1 and the U(1) level mod 12, quotient SU(5)_1 of Witt order
 * two, and is blind to the sign of Y.
 */
export default proposition({
  label: "prop:hypercharge-glue-witt-class",
  title: "The hypercharge glue as a Witt-class condition is blind to the sign of hypercharge",
  uses: [
    "meqou-geometry-and-mass:prop:pointed-witt-glue-sign-blindness",
    "conj:sm-hypercharge-invariant",
    "prop:braid-chirality-blind-to-hypercharge-sign",
    "prop:hypercharge-sign-is-bring-orientation",
  ],
  cites: ["dgno2010", "etingof-gelaki-nikshych-ostrik2015-tensor-categories"],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.hypercharge_glue_witt_class",
  },
  tags: ["appendix", "standard-model", "braided-fusion", "witt-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.HyperchargeWitt.hypercharge_glue_witt_class. Axioms propext, Classical.choice, Quot.sound at most. Issue #21150." },
    {
      kind: "status",
      date: "2026-12-04",
      body:
        "Sorry-free (`HyperchargeWittClass.lean`): glue_iff, glue_exists_iff_level, " +
        "perp_eq_span, quotient_form, su5_witt_order_two, glue_sign_blind. Sources: DGNO " +
        "arXiv 0906.0620; DMNO arXiv 1009.2117. Named choices: level one for SU(3), SU(2); " +
        "n = 30 Y. Sign of Y stays open (bean qou-h0zz, epic qou-n24q).",
    },
  ],
});
