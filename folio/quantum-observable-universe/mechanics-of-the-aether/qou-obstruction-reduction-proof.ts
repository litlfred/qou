import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-obstruction-reduction-sketch",
  sketch: true,
  of: "conj:qou-obstruction-reduction",
  renamedFrom: ["prf:qou-obstruction-reduction", "rem:qou-obstruction-reduction-sketch"],
  title: "Conditional on the Wigner-axiom inputs: the obstruction is a single integer $\\chi_A$",
  uses: ["conj:qou-obstruction-reduction", "thm:whitehead-lemmas"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Status (bean qou-skf0 triage, 2026-12-18): Steps 1 to 3 are cited facts (observability gives HH^0 = 0; Brown-Zhang twisted duality; Whitehead). Parts (a) and (b) follow from the four listed inputs in one step each. The missing step is the Wigner axiom itself (`conj:wigner-axiom`), which supplies those inputs." },
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:qou-obstruction-reduction` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
  citedSteps: [{ cite: "brown-zhang-2008" }, { cite: "cartan1956" }],
});
