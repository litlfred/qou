import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-coordinate-rings-noetherian",
  title: "Proof: Quantum affine spaces, quantum matrices and $\\mathcal{O}_q(\\mathrm{SL}_n)$ are Noetherian over a Noetherian ring",
  uses: ["prop:quantum-coordinate-rings-noetherian", "prop:uq-sl2-noetherian"],
});
