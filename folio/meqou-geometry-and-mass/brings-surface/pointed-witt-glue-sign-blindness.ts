import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pointed-witt-glue-sign-blindness",
  title: "Witt glue of (ℤ/3) × (ℤ/2) × (ℤ/30) has order two and is sign-blind",
  uses: ["prop:levi-grading-sign-is-bring-orientation"],
  cites: ["dgno2010", "etingof-gelaki-nikshych-ostrik2015-tensor-categories"],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.hypercharge_glue_witt_class",
  },
  proofs: ["prf:pointed-witt-glue-sign-blindness"],
  tags: ["brings-surface", "witt-group", "braided-fusion", "levi-grading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:hypercharge-glue-witt-class`) under bean `qou-axp1` Tranche A3. Machine-checked sorry-free in `MathlibContrib.Data.Int.HyperchargeWittClass` (re-exported via `QOU.StandardModel.HyperchargeWittClass`, `hypercharge_glue_witt_class`).",
    },
  ],
});
