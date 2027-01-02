import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-word-two-dim-character",
  title: "Two-dimensional character of the proton and neutron words in $H_3(q)$",
  proofs: ["prf:nucleon-word-two-dim-character"],
  lean: { ref: "qou:QOU.Confinement.TwoDimCharacter.two_dim_characters", validation: "not_checked" },
  tracking: ["qou-0ho8"],
  uses: ["prop:nucleon-word-characters"],
  tags: ["nucleon", "proton", "neutron", "hecke-characters", "borromean"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New result (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ); it corrects the former statement that chi_(2,1) has no comparable product form. Bean qou-0ho8.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
  ],
});
