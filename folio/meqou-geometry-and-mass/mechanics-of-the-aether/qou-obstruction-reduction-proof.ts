import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-obstruction-reduction-sketch",
  of: "prop:qou-obstruction-reduction",
  renamedFrom: ["prf:qou-obstruction-reduction", "rem:qou-obstruction-reduction-sketch"],
  title: "The obstruction reduces to the integer $\\chi_A$",
  uses: ["prop:qou-obstruction-reduction", "thm:whitehead-lemmas"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "A proof again (owner card 2027-01-01): the statement is `prop:qou-obstruction-reduction`, whose four hypotheses are explicit. Parts (a) and (b) are proved from them; Steps 1 to 3 are cited background and are not used in the proof. The label keeps its `-sketch` suffix to avoid a second rename." },
    { kind: "status", date: "2026-12-18", body: "Status (bean qou-skf0 triage, 2026-12-18): Steps 1 to 3 are cited facts (observability gives HH^0 = 0; Brown-Zhang twisted duality; Whitehead). Parts (a) and (b) follow from the four listed inputs in one step each. The missing step is the Wigner axiom itself (`conj:wigner-axiom`), which supplies those inputs." },
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:qou-obstruction-reduction` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
  citedSteps: [{ cite: "brown-zhang-2008" }, { cite: "cartan1956" }],
});
