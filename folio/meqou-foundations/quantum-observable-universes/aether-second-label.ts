import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-second-label",
  title: "The two labels of the aether under an exchange",
  lean: { ref: "qou:QOU.Nuclear.AetherSecondLabel.opposite" },
  proofs: ["prf:aether-second-label"],
  uses: ["thm:aether-as-observer-colimit", "def:hecke-strand", "def:quantum-universe", "rem:internal-coend-reflection-equation-algebra"],
  tags: ["aether", "coend", "matrix-coefficient", "crossing", "mirror", "spin", "lean-proved"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean QOU/Nuclear/AetherSecondLabel.lean: item 1 is `opposite`, item 2 `only_opposite`, item 3 `word`, item 4 `not_same`. Bean qou-6ldx. Audit: docs/audits/2027-01-02-spin-from-the-action.md." },
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 22:04:50Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7cpKeVxxqrwFmpQYgANWFk), verbatim option \"Yes, reword and open\" on \"Reword the third part of N77, so spin's inverse crossing follows, and open a PR?\". The relation is now asked for maps of strands only. Before, it was asked for every linear map, which excluded O_q(SU(2)). The four conclusions are the same." },
  ],
});
