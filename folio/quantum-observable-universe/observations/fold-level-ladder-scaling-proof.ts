import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fold-level-ladder-scaling",
  title: "Proof of the fold-level ladder scaling identities",
  uses: ["prop:fold-level-ladder-scaling", "conj:pauli-ladder-fermi-spacing"],
});
