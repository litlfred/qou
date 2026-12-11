import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qou-obstruction-reduction-sketch",
  renamedFrom: ["prf:qou-obstruction-reduction"],
  interprets: "conj:qou-obstruction-reduction",
  title: "Argument sketch for Conditional on the Wigner-axiom inputs: the obstruction is a single integer $\\chi_A$",
  uses: ["conj:qou-obstruction-reduction"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:qou-obstruction-reduction` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
