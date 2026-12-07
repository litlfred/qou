import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Reworded to the owner rulings of 2026-12-07: crossing reversal is parity P, word reversal is time reversal T, braid inversion is PT. The former reading \"time reversal corresponds to chirality reversal\" is withdrawn; the barrier is a barrier against chirality reversal, which on the palindromic electron word is braid inversion. Title reworded accordingly; the label is kept so links survive. No number and no E_flip statement changed. Left for the owner: the composite-fermion item 1 (the Borromean word is conjugate to its mirror, `borromean_isConj_mirror`, so the mirror does not separate the proton class), the neutrino row (its closure is the amphichiral unknot; only the framing changes sign), and the trefoil-first wording for the electron.", see: "docs/audits/2026-12-07-antiparticle-cp-image.md" },
  ],
  label: "rem:time-reversal-energy-barrier",
  title: "Chirality reversal requires infinite energy in the observable sector",
  interprets: "prop:antiparticle-crossing-reversal",
  uses: [
    "rem:pair-creation-energy",
    "conj:p-from-braid-mirror",
    "prop:t-from-trace-cyclicity",
  ],
  tags: [
    "time-reversal", "parity", "chirality-reversal", "energy-barrier", "topological-protection",
    "electron", "proton", "neutron", "feynman-stueckelberg",
  ],
});
