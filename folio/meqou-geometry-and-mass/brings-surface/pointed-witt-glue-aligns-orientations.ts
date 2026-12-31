import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pointed-witt-glue-aligns-orientations",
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
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:hypercharge-glue-aligns-orientations`) under bean `qou-axp1` Tranche A3. Machine-checked sorry-free in `QOU/StandardModel/HyperchargeWittOrientation.lean` (`glue_orientations_iff`, `su3_order_gt_two`, `su2_order_gt_two`, `glue_common_orientation`).",
    },
  ],
});
