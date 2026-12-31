import { proposition } from "../../schema/builders";

/**
 * The Z/6 glue forces the orientations of SU(3)_1, SU(2)_1 and U(1) to agree (their Witt
 * classes have order above two); the common orientation and the sign of Y stay free.
 */
export default proposition({
  label: "prop:hypercharge-glue-aligns-orientations",
  title: "The hypercharge glue aligns the orientations of its three factors",
  uses: [
    "meqou-geometry-and-mass:prop:pointed-witt-glue-aligns-orientations",
    "prop:hypercharge-glue-witt-class",
    "prop:hypercharge-sign-is-bring-orientation",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.glue_orientations_iff",
  },
  tags: ["appendix", "standard-model", "braided-fusion", "witt-group"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-05",
      body:
        "Sorry-free (`HyperchargeWittOrientation.lean`): su3_order_gt_two, " +
        "su2_order_gt_two, glue_orientations_iff, glue_common_orientation. Two relative " +
        "orientation bits fixed; the common orientation and the sign of Y stay open " +
        "(bean qou-h0zz, epic qou-n24q). No sign adopted.",
    },
  ],
});
