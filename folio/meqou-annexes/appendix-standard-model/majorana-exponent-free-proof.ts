import { proof } from "../../schema/builders";

export default proof({
  label: "prf:majorana-exponent-free",
  of: "prop:majorana-exponent-free",
  title: "Proof that the exponent is free",
  uses: ["def:majorana-condensate-scale"],
  lean: { ref: "qou:QOU.StandardModel.MajoranaExponentOrder.majorana_exponent_free" },
});
