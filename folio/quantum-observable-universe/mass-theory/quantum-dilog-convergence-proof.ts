import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-dilog-convergence",
  title: "Proof of Convergence of the quantum dilogarithm $\\Phi_q$ on $\\lvert z\\rvert < q$",
  uses: ["prop:quantum-dilog-convergence"],
});
