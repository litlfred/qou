import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quotient-atom-almost-every-power",
  title: "Term count of the quotient atom for almost every crossing power",
  proofs: ["prf:quotient-atom-almost-every-power"],
  lean: { ref: "qou:QOU.Molecular.QuotientAtom.finite_exceptional_powers", validation: "not_checked" },
  tracking: ["qou-cj07"],
  uses: ["conj:shell-closure-nf-term-count"],
  tags: ["normal-form", "hecke-algebra", "quotient-ideal"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New result (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ). Bean qou-cj07.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
  ],
});
