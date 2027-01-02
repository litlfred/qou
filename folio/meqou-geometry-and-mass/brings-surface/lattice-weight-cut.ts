import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:lattice-weight-cut",
  title: "The cut at dimension four from the error order of the lattice action",
  lean: { ref: "qou:QOU.PreTranscription.LatticeWeightCut.lattice_weight_cut" },
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-annexes:prop:qou-flat-d4-operator-exhaustion"],
  cites: ["giedt2007", "weisz2010", "reisz1988"],
  proofs: ["prf:lattice-weight-cut"],
  tags: ["brings-surface", "a4-lattice", "power-counting", "effective-action", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap 2026-12-26 21:39:04Z, option \"Add clause, retire N63\" on \"Retire N63 by adding one clause to N64?\". Tree level only: loop corrections are not proved, and the comparison is coupling by coupling with the operator list given." },
  ],
});
