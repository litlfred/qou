import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-spectator-free-bond",
  title: "For $q > 0$, only $q = 1$ lets a bond rule ignore the nucleons in between",
  lean: { ref: "qou:QOU.Nuclear.SpectatorFreeBond.no_rule" },
  uses: ["meqou-annexes:prop:sm-isospin-from-strands"],
  proofs: ["prf:no-spectator-free-bond"],
  tracking: ["qou-6ldx"],
  tags: ["nuclear-binding", "temperley-lieb", "no-go"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, `QOU/Nuclear/SpectatorFreeBond.lean`: item 1 is `no_rule` (linked), item 2 is `rule_at_one`, item 3 is `cup_cup` and `cup_sum`. That bonds with the spin symmetry act on the plane of states of total spin zero, and that a pair of strands and the other pair have the same bond there, is explained on the page and not part of the Lean. Bean qou-6ldx. Audit docs/audits/2027-01-02-no-spectator-free-bond.md." },
  ],
});
