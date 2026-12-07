import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-self-duality",
  title: "Proof of self-duality of the algebraic layer",
  uses: [
    "thm:aether-self-duality",
    "def:rigid-dualizing-complex",
    "def:frobenius-pairing",
  ],
});
