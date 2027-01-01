import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:antiparticle-crossing-reversal",
  lean: { ref: "qou:QOU.Torsion.AntiparticleMirror.antiparticle_crossing_reversal_items_1_3" },
  title: "Crossing reversal gives the mirror picture of the antiparticle",
  uses: ["def:knot-particle-generation", "meqou-foundations:def:writhe-character", "def:antiparticle", "def:crossing-energy", "def:electron-knot", "def:positron-knot", "meqou-annexes:rem:lepton-word-gauge-ledger"],
  tags: [
    "trefoil", "chirality", "electron", "positron",
    "antiparticle", "crossing-energy",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Items 1–3 are the statement and `antiparticle_crossing_reversal_items_1_3` proves them. The former item 4 (volume and topological mass of the mirror) and the electric-charge part of the scope paragraph moved to `rem:antiparticle-mirror-volume` (result-completeness standing rule 3); the mass step is conditional on `conj:topological-mass-formula`." },
    { kind: "refined-framing", date: "2026-12-07", body: "Reworded to the CP image (owner rulings 2026-12-07, approved on cards): the antiparticle is the mirror word (P) with the dual weights (C), and time reversal is word reversal, so braid inversion is their composite. Title names crossing reversal as the word part of the antiparticle; item 1 compares the mirror with braid inversion; the mirror word is the positron's word. No statement in the Lean sibling and no number changed. Record: docs/audits/2026-12-07-antiparticle-cp-image.md, Q2 rows 26-27." },
    { kind: "refined-framing", date: "2026-12-05", body: "Reworded to whole-weight Route A (owner tap \"Reword both blocks\", 2026-12-05): title now names crossing reversal as time reversal; item 2 speaks of the time-reversed hadron; the scope of item 3 says the mirror word is the time-reversed lepton and the antilepton charge sign comes from dualising (T3, B, Y). No statement in the Lean sibling and no number changed." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (whole weight (T3, B, Y) ↦ −(T3, B, Y), word unchanged; owner 09:52Z 2026-12-05 \"Whole weight (T3, B, Y)\"); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): relabelled the electron from the trefoil T_{2,3} to the word sigma_0 sigma_1 sigma_0 in B_3 (closure: Hopf link). Wording only; no number moved." },
  ],
});
