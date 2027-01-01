import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-polynomial-sign",
  title: "Proof of the sign of the nuclear Skein polynomial",
  uses: ["prop:skein-polynomial-sign", "prop:skein-polynomial-transfer-matrix"],
});
