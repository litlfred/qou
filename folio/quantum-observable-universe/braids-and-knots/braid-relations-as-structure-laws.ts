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
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean declarations: `QOU.Core.BraidLeibniz.leibnizBraid_braid_iff`, `shelfBraid_braid_iff`, `lie_leibnizBraided`; `QOU.Core.BraidCounit.sigmaMu_braid_iff_assoc`, `mixedBraid_iff_mul`, `not_mixedBraided_of_blocks`; `QOU.Core.BlockWeakCounit.weak_counit_forces_unit_weights`." },
  ],
});
