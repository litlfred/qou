import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:composite-crossing-parity",
  renamedFrom: ["conj:composite-crossing-parity"],
  title: "The composite crossing number has the parity of the atomic number",
  tracking: ["qou-rfp0", "qou-3nva"],
  tags: [
    "crossing-parity",
    "crossing-number",
    "composite-atom",
  ],
  lean: { ref: "qou:QOU.Information.crossing_parity_eq_Z",
    validation: "leanok",
  },
  uses: [
    "def:borromean-quark",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:composite-crossing-parity -> prop:composite-crossing-parity under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"); `renamedFrom` kept; the earlier text and notes are in the Recycle Bin at fsh-guts/retired-readings/conjecture-relabel-2027-01-01/. The block now states what its Lean proves, the parity of the crossing count; the former statement (one Hecke decomposition determines nuclear shell structure and phase behaviour) is rem:composite-crossing-parity-reading, marked as a reading, with the decomposition cited as quantum Schur–Weyl duality. Former title: \"Sublimation from shell-filling representation theory\". The 2026-11-28 conjecture audit (chunk C, docs/audits/2026-11-28-conjecture-audit-C.md) had already found the mismatch. Bean qou-cjl3; evidence docs/audits/2027-01-01-conjecture-lot-ntable-worker.md." },
  ],
});
