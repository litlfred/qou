import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bar-parity-split",
  renamedFrom: ["conj:bar-parity-split"],
  title: "A common element with prescribed even and odd parts exists exactly when the two targets are even and odd",
  lean: {
    ref: "qou:QOU.Foundations.BarParitySplit.parity_split_identity_readout_iff",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:lem:bar-involution-parity-decomposition",
  ],
  tags: ["bar-parity", "involution", "parity-decomposition"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:bar-parity-split -> prop:bar-parity-split under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"); `renamedFrom` kept; the earlier text and author notes are in the Recycle Bin at fsh-guts/retired-readings/conjecture-relabel-2027-01-01/. The former statement left the readout maps free; with free readouts it holds for every element (Lean `parity_split_arbitrary_readout`), so it asserted nothing. This block now states the identity-readout criterion, proved in Lean; the reading about the binding trace and the Q_β residue is rem:bar-parity-split-reading. Earlier history (2026-11-15 demotion from a proposition, option (a); honest negative for the ruled element, bean qou-hlx8, audit docs/audits/2026-11-15-bar-parity-split-gap-routes.md; decay half reduced to the hypothesis IsospinMirrorNucleon, owner cards 2026-12-11) is in the bin copy of this file. Bean qou-cjl3; evidence docs/audits/2027-01-01-conjecture-lot-ntable-worker.md." },
  ],
});
