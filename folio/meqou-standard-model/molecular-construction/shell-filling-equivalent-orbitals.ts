import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-filling-equivalent-orbitals",
  title: "Aufbau and Hund for equivalent orbitals",
  proofs: ["prf:shell-filling-equivalent-orbitals"],
  lean: { ref: "qou:QOU.Molecular.ShellFillingExchange.equivalent_orbitals", validation: "not_checked" },
  tracking: ["qou-vs2i"],
  uses: ["prop:shell-filling-exchange", "conj:shell-filling-cost-separation", "conj:shell-filling-pairing-gap"],
  tags: ["aufbau", "hund", "shell-filling", "electron-configuration"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New result: the two shell-filling conjectures reduced to signs when the orbitals of a shell are equivalent (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ). Bean qou-vs2i.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
  ],
});
