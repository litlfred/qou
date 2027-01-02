import { remark } from "../../schema/builders";

export default remark({
  label: "rem:standard-model-consequences",
  title: "What the axioms give at once",
  tags: ["axioms", "generation", "identification"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "prop:strength-of-the-line", "meqou-foundations:def:bound-to-a-line", "prop:sm-constituents-complete", "prop:sm-three-generations-complete", "prop:sm-charge", "cor:sm-flavour-weight", "meqou-foundations:prop:exterior-states-of-a-sum", "meqou-foundations:def:strand-degree", "meqou-foundations:def:strand-force", "meqou-foundations:def:independent-strands", "meqou-foundations:def:elementary-strand"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Moved word for word from def:standard-model, which keeps only the term, the setting, the conditions and the notation (owner card answer 2027-01-01, relayed by the swarm manager). No change of mathematics." },
  ],
});
