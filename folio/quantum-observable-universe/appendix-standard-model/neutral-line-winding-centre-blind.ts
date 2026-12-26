import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutral-line-winding-centre-blind",
  title: "The level-one hypercharge glue holds at winding w exactly when w is plus or minus one mod six, so winding five glues without a neutral line",
  lean: { ref: "qou:QOU.StandardModel.NeutralLineWindingCentreBlind.five_glues_without_neutral_line" },
  uses: ["prop:hypercharge-glue-witt-class"],
  tags: ["hypercharge", "witt-class", "neutral-line", "centre"],
  proofs: ["prf:neutral-line-winding-centre-blind"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers NeutralLineWindingCentreBlind. Integer and ZMod arithmetic. . Sorry-free, no measured value." },
  ],
});
