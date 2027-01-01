import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-dilog-convergence",
  title: "Proof of Convergence of the quantum dilogarithm $\\Phi_q$ on $\\lvert z\\rvert < q$",
  uses: ["prop:quantum-dilog-convergence"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"; that is discussed in [the scope of the convergence result](#rem:quantum-dilog-convergence-scope).\" (the scope remark follows this proof)." },
  ],
});
