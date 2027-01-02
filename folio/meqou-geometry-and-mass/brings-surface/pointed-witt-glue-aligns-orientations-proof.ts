import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pointed-witt-glue-aligns-orientations",
  of: "prop:pointed-witt-glue-aligns-orientations",
  title: "Proof: Witt glue aligns the orientations of its three factors",
  uses: ["prop:pointed-witt-glue-aligns-orientations"],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.glue_orientations_iff",
  },
});
