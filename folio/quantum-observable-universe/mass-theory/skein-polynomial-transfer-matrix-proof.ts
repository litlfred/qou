import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-polynomial-transfer-matrix",
  title: "Proof of the nuclear Skein polynomial as a transfer matrix product in $q$",
  uses: ["prop:skein-polynomial-transfer-matrix"],
});
