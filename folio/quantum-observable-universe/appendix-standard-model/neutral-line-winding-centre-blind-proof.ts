import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutral-line-winding-centre-blind",
  of: "prop:neutral-line-winding-centre-blind",
  title: "Proof of the level-one hypercharge glue holds at winding w exactly when w is plus or minus one mod six, so winding five glues without a neutral line",
  lean: { ref: "qou:QOU.StandardModel.NeutralLineWindingCentreBlind.glue_at_winding_iff" },
  uses: ["prop:neutral-line-winding-centre-blind"],
});
