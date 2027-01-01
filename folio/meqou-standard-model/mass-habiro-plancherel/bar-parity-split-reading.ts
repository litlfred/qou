import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-parity-split-reading",
  interprets: "prop:bar-parity-split",
  title: "Reading: the binding trace and the $\\mathfrak{Q}_\\beta$ residue as the two parities of one element",
  uses: [
    "prop:bar-parity-split",
    "prop:sl2-prolongation-recurrence",
    "meqou-foundations:def:bar-involution",
    "meqou-geometry-and-mass:conj:binding-qbeta-complex-volume",
  ],
  tags: ["bar-parity", "beta-decay", "binding-energy", "fibre-level", "reading"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split off from the former conj:bar-parity-split under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"): the physical reading, with what is known against it, is kept here and marked as a reading. The statement that free readouts make the existence claim empty is Lean `QOU.Foundations.BarParitySplit.parity_split_arbitrary_readout`. Bean qou-cjl3." },
  ],
});
