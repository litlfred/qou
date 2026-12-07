import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-coefficient-is-hbar-q",
  title: "Proof that the Reeb coefficient of the Dirac operator is the quantum Planck constant",
  uses: ["prop:reeb-coefficient-is-hbar-q", "def:planck-time"],
});
