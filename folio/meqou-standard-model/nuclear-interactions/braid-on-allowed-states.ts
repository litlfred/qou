import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-on-allowed-states",
  title: "On states that exclusion allows, a braid is seen only through its signed number of crossings",
  lean: { ref: "qou:QOU.Nuclear.AllowedExchange.allowed_word" },
  uses: ["meqou-annexes:prop:sm-isospin-from-strands"],
  proofs: ["prf:braid-on-allowed-states"],
  tracking: ["qou-6ldx"],
  tags: ["nuclear-binding", "braid-group", "exclusion", "no-go"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, `QOU/Nuclear/AllowedExchange.lean`: item 1 is `positive_exchange_eq`, item 2 is `allowed_word` (linked), item 3 is `one_place_does_as_well`. That exchanges on allowed states satisfy the conditions, and the example of three places, are explained on the page and not part of the Lean. Bean qou-6ldx. Audit docs/audits/2027-01-02-action-on-allowed-states.md." },
  ],
});
