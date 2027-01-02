import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-filling-equivalent-orbitals",
  title: "Proof of Aufbau and Hund for equivalent orbitals",
  of: "prop:shell-filling-equivalent-orbitals",
  uses: ["prop:shell-filling-equivalent-orbitals", "prop:shell-filling-exchange"],
});
