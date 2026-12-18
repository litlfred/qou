import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-dilog-convergence-scope",
  title: "Scope of the quantum-dilogarithm convergence: large values near the unit circle",
  interprets: "prop:quantum-dilog-convergence",
  uses: ["prop:quantum-dilog-convergence", "ident:mass-endomorphism-tower"],
  tags: ["quantum-dilogarithm", "convergence", "scope"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved verbatim from the scope note after the end of prf:quantum-dilog-convergence in the fix round of the result-completeness drain (independent review: numerical values do not belong in a proof). The values quoted here are numerical evaluations, not part of the proof.",
    },
  ],
});
