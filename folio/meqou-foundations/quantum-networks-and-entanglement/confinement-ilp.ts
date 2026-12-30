import { definition } from "../../schema/builders";

export default definition({
  label: "def:confinement-ilp",
  defines: ["confinement-ilp", "ilp-feasible-set", "ilp-ground-state"],
  lean: { ref: "qou:QOU.PreTranscription.ConfinementConeILP.Feasible" },
  title: "The confinement ILP",
  uses: [],
  tags: ["ilp", "confinement", "dual-cone", "lattice-points", "ground-state", "pre-transcription"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner taps 2026-12-18: a dedicated ILP section (\"we also need a dedicated section (not chapter) on the ILP problem ... it needs call-out and specific attention as so much depends on it\"), placed in Braid interactions after networks (card \"Braid interactions, after networks\"). Lean: `QOU/PreTranscription/ConfinementConeILP.lean` (`Feasible`); ground-state reading per owner ruling 2026-12-04 (docs/coordination/owner-rulings.md).",
    },
  ],
});
