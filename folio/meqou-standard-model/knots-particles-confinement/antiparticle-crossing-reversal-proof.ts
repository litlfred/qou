import { proof } from "../../schema/builders";

export default proof({
  label: "prf:antiparticle-crossing-reversal",
  title: "Proof of crossing reversal, braid inversion and the antiparticle",
  uses: [
    "prop:antiparticle-crossing-reversal",
    "def:crossing-energy",
    "meqou-foundations:def:writhe-character",
    "def:antiparticle",
    "def:categorical-proton",
    "meqou-geometry-and-mass:prop:t-from-trace-cyclicity",
    "def:vacuum-volume-scale",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Formal check of items 1 to 3: `QOU.Torsion.AntiparticleMirror.antiparticle_crossing_reversal_items_1_3`." },
  ],
});
