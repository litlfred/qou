import { remark } from "../../schema/builders";

export default remark({
  label: "rem:casimir-epsilon-vacuum-weight-question",
  title: "Reading: the three-dimensional Casimir value and the missing weight",
  tags: ["casimir", "regularisation", "reading", "open-problem", "surreal-numbers"],
  uses: ["prop:casimir-epsilon-vacuum", "rem:vacuum-epsilon"],
  cites: ["casimir1948"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former `conj:casimir-epsilon-vacuum` under the owner's card of 2027-01-01 (\"A Yes, one rule (Recommended)\"). The former conjecture asked for a weight \"fixed by the axiom and not chosen to fit\", which is not a mathematical condition; the two candidate weights and their different answers are recorded here." },
  ],
});
