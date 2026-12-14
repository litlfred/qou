import { proof } from "../../schema/builders";

export default proof({
  label: "prf:calibration-lengths",
  title: "Proof of the three calibration lengths",
  uses: ["prop:calibration-lengths"],
});
