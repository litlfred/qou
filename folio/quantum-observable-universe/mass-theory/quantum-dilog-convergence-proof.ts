import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Non-vanishing paragraph replaced by a positivity argument (owner card tap 2026-12-11, \"All 9 (Recommended)\"): positive factors, summable logarithms, product $= \\exp(\\sum\\log) > 0$ (Lean `quantumDilog_converges_pos`)." },
  ],
  label: "prf:quantum-dilog-convergence",
  title: "Proof of Convergence of the quantum dilogarithm $\\Phi_q$ on $\\lvert z\\rvert < q$",
  uses: ["prop:quantum-dilog-convergence"],
});
