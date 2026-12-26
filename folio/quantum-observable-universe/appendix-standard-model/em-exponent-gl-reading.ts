import { remark } from "../../schema/builders";

export default remark({
  label: "rem:em-exponent-gl-reading",
  title: "In the sl normalisation the Cartan form cannot see the colour part of the charge",
  lean: { ref: "qou:QOU.StandardModel.EmExponentAbelianShift.sl_kills_identity" },
  uses: ["prop:em-exponent-cartan-form"],
  tags: ["electromagnetism", "em-exponent", "normalisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers EmExponentAbelianShift.  Sorry-free." },
  ],
});
