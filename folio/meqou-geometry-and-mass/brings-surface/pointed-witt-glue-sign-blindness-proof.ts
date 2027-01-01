import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pointed-witt-glue-sign-blindness",
  of: "prop:pointed-witt-glue-sign-blindness",
  title: "Proof: Witt glue of (ℤ/3) × (ℤ/2) × (ℤ/30) has order two and is sign-blind",
  uses: ["prop:pointed-witt-glue-sign-blindness"],
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeWitt.hypercharge_glue_witt_class",
  },
});
