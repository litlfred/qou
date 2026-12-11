import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-parameters-wedderburn",
  title: "Proof of the Wedderburn decomposition of $H_3(q)$",
  uses: ["prop:three-parameters-wedderburn", "rem:calibration-inputs"],
});
