import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pointed-witt-glue-aligns-orientations",
  renamedFrom: ["prop:hypercharge-glue-aligns-orientations"],
  title: "Witt glue aligns the orientations of its three factors",
  uses: [
    "prop:pointed-witt-glue-sign-blindness",
    "prop:levi-grading-sign-is-bring-orientation",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.glue_orientations_iff",
  },
  proofs: ["prf:pointed-witt-glue-aligns-orientations"],
  tags: ["brings-surface", "witt-group", "orientation-twist", "braided-fusion"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-05",
      body: "Sorry-free (`HyperchargeWittOrientation.lean`: `su3_order_gt_two`, `su2_order_gt_two`, `glue_orientations_iff`, `glue_common_orientation`). Two relative orientation bits fixed; the common global orientation and the sign of the Levi grading stay open.",
    },
  ],
});
