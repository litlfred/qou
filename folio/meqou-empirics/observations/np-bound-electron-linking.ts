import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:conj:decay-energy-scale",
  label: "rem:np-bound-electron-linking",
  title: "The neutron–proton difference from an electron bound to the nucleon",
  tags: ["beta-decay", "vacuum-ring", "linking-number", "interpretation"],
  uses: ["meqou-standard-model:conj:decay-energy-scale", "rem:np-split-galois-pairing", "meqou-standard-model:def:beta-decay-skein", "meqou-standard-model:def:electron-knot", "meqou-standard-model:prop:neutron-qvalue-symbolic", "meqou-foundations:def:fixed-strand-q-ilp"],
  lean: { ref: "qou:QOU.Nuclear.NPBoundElectronVacuumRing.loop_jet" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: NPElectronStabilisation.three_strand_electron, ratio_independent, NPBoundElectronMarkovRatios.clasp_ratio, loop_ratio. Former wording: Two couplings have clean ratios, derived in Lean from the Jimbo" },
    { kind: "note", date: "2026-12-18", body: "Owner request 2026-12-18 16:21Z \"lean prove, write up and add to corpus\", after the owner's choices to keep K in the density, to derive the per-state count, and to look for a unit free of ln 2. Preregistrations and probes: /mnt/project-files/np-conditional-2026-12-18/five-strand/ (PREREGISTRATION.md, PREREG-unit.md). Audit docs/audits/2026-12-18-np-bound-electron-vacuum-ring.md. The Markov ratios come from the exact probe; the Lean proves their vacuum-ring split and their first-order jets. Nothing is wired into production and no reading is adopted." },
    { kind: "note", date: "2026-12-25", body: "Restart after the Dec 19–24 merges. N26 (#14243) writes the nucleons as different H3 elements; the convention-D Markov difference is −h/(2q) times the γγ clasp ratio (QOU.Nuclear.NPCharacterClaspLink.markov_np_eq_clasp). The strand-creation sentence of def:beta-decay-skein (#17152) is the coevaluation that adds the electron strands." },
  ],
});
