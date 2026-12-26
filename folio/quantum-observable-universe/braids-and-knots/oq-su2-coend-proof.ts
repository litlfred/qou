import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oq-su2-coend",
  title: "Proof that $\\mathcal{O}_q(SU(2))$ is the coend of the fundamental representation",
  uses: ["prop:oq-su2-coend", "prop:matrix-coefficient-coproducts"],
});
