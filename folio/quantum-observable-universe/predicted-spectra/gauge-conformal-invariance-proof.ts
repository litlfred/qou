import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gauge-conformal-invariance",
  title: "Proof of Gauge conformal invariance",
  uses: ["thm:gauge-conformal-invariance", "def:transfer-matrix-operator"],
});
