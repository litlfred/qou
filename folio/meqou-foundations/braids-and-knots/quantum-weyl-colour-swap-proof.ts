import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-weyl-colour-swap",
  title: "Proof that the quantum Weyl colour swap commutes with the braiding and fixes the singlet",
  uses: ["prop:quantum-weyl-colour-swap", "prop:colour-relabel-singlet"],
  cites: ["lusztig1993"],
});
