import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tannaka-krein-reconstruction",
  title: "Proof of Tannaka--Krein reconstruction of the quantum gauge group",
  uses: [
    "prop:tannaka-krein-reconstruction",
    "prop:braiding-eigenvalue-extraction",
    "def:quantum-observable-universe",
    "def:quantum-su2",
  ],
});
