import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:decay-energy-scale",
  label: "rem:np-bound-electron-linking",
  title: "The neutron–proton difference from an electron bound to the nucleon",
  tags: ["beta-decay", "vacuum-ring", "linking-number", "interpretation"],
  uses: ["conj:decay-energy-scale", "rem:np-split-galois-pairing", "def:beta-decay-skein", "def:electron-knot"],
  lean: { ref: "qou:QOU.Nuclear.NPBoundElectronVacuumRing.loop_jet" },
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Owner request 2026-12-18 16:21Z \"lean prove, write up and add to corpus\", after the owner's choices to keep K in the density, to derive the per-state count, and to look for a unit free of ln 2. Preregistrations and probes: /mnt/project-files/np-conditional-2026-12-18/five-strand/ (PREREGISTRATION.md, PREREG-unit.md). Audit docs/audits/2026-12-18-np-bound-electron-vacuum-ring.md. The Markov ratios come from the exact probe; the Lean proves their vacuum-ring split and their first-order jets. Nothing is wired into production and no reading is adopted." },
  ],
});
