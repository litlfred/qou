import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-obstruction-reduction-sketch",
  sketch: true,
  of: "conj:qou-obstruction-reduction",
  renamedFrom: ["prf:qou-obstruction-reduction", "rem:qou-obstruction-reduction-sketch"],
  title: "Conditional on the Wigner-axiom inputs: the obstruction is a single integer $\\chi_A$",
  uses: ["conj:qou-obstruction-reduction"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:qou-obstruction-reduction` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
