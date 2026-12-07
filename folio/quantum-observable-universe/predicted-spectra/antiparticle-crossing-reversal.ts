import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:antiparticle-crossing-reversal",
  lean: { ref: "qou:QOU.LiftingDescent.antiparticle_crossing_reversal" },
  title: "Crossing reversal agrees with time reversal on traces",
  uses: ["def:knot-particle-generation", "def:coulomb-charge", "def:antiparticle", "def:crossing-energy", "def:electron-knot", "def:positron-knot", "rem:lepton-word-gauge-ledger"],
  tags: [
    "trefoil", "chirality", "electron", "positron",
    "antiparticle", "crossing-energy",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Items 3 and 4 reworded to match the definitions (owner card 2026-12-07, 'Draft all fixes as PRs'): Q = (n_+ - n_-)/2 is the coefficient of the symmetric weight, not the antisymmetric one; the mirror need not preserve the knot type (the trefoil is chiral), only the volume, via an orientation-reversing homeomorphism of complements." },
    { kind: "refined-framing", date: "2026-12-05", body: "Reworded to whole-weight Route A (owner tap \"Reword both blocks\", 2026-12-05): title now names crossing reversal as time reversal; item 2 speaks of the time-reversed hadron; the scope of item 3 says the mirror word is the time-reversed lepton and the antilepton charge sign comes from dualising (T3, B, Y). No statement in the Lean sibling and no number changed." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (whole weight (T3, B, Y) ↦ −(T3, B, Y), word unchanged; owner 09:52Z 2026-12-05 \"Whole weight (T3, B, Y)\"); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): relabelled the electron from the trefoil T_{2,3} to the word sigma_0 sigma_1 sigma_0 in B_3 (closure: Hopf link). Wording only; no number moved." },
  ],
});
