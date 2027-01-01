import { remark } from "../../schema/builders";

export default remark({
  label: "rem:jones-invariant-base-change",
  title: "Base-change commutativity of the Jones invariant over any commutative ring",
  lean: {
    ref: "qou:QOU.LinkCarrier.IsJones.eq_eval",
    validation: "leanok",
  },
  uses: [],
  cites: ["jones1987"],
  tags: ["jones-polynomial", "base-change", "ring-first"],
});
