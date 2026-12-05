import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-relations-as-structure-laws",
  title: "Braid relations as structure laws",
  interprets: "prop:braid-action-tensor",
  uses: ["prop:braid-action-tensor"],
  lean: { ref: "qou:QOU.Core.BraidCounit.mixedBraid_iff_mul",
    validation: "not_checked",
  },
  tags: ["braid-group", "braided-monoidal", "yang-baxter", "leibniz", "hopf-frobenius", "weak-hopf"],
});
