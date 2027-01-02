import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-colour-strand-module",
  title: "Which strand modules can carry the colour algebra",
  interprets: "prop:sm-colour-stabilizer-action",
  tracking: ["qou-z4wf"],
  uses: ["prop:sm-colour-stabilizer-action", "rem:sm-gauge-truncation", "meqou-foundations:def:gauge-action-groupoid", "meqou-standard-model:def:nuclear-isospin", "meqou-standard-model:def:labelled-mass-trace", "meqou-standard-model:def:standard-model"],
  cites: ["kuperberg1996spiders"],
  tags: ["appendix", "standard-model", "color"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Text moved from the former conj:sm-colour-stabilizer-action (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ). Neither tensor-product reading is adopted (owner card 2026-12-18). Bean qou-z4wf.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
  ],
});
