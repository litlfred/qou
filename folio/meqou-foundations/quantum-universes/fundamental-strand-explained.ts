import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fundamental-strand-explained",
  title: "What the conditions on a fundamental strand say",
  tags: ["fundamental-object", "axioms", "koszul"],
  interprets: "def:fundamental-object",
  cites: ["dubois-violette2007-multilinear"],
  uses: ["def:fundamental-object", "def:snake-identity", "cor:vacuum-ring"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Moved word for word from def:fundamental-object, which keeps only the term, the setting, the conditions and the notation (owner card answer 2027-01-01, relayed by the swarm manager). No change of mathematics. One sentence is not moved: that a strand of degree k >= 2 is the exact threshold at which Tannaka--Krein reconstruction becomes non-trivial; no theorem states it." },
  ],
});
