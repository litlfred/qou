import { definition } from "../../schema/builders";

export default definition({
  label: "def:charged-lepton-braids",
  title: "The braids of the charged leptons",
  defines: ["charged-lepton-braid"],
  tags: ["lepton", "braid", "body"],
  uses: ["meqou-foundations:def:bodies-by-turns", "def:standard-model", "meqou-annexes:rem:lepton-word-gauge-ledger", "def:electron-knot", "def:muon"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The words are those of def:electron-knot, def:muon and the tau page." },
  ],
});
