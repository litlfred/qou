import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-generations-even-ladder",
  lean: { ref: "qou:QOU.BringsSurface.EvenLadderEssentialCurves.three_generations_even_ladder" },
  title: "Three generations on the even lepton ladder, conditional on null-homologous components",
  tags: ["leptons", "generations", "s5", "torus-link", "conditional", "key-result"],
  uses: [
    "def:brings-surface",
    "prop:s5-equivariant-torus-knots",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "Conditional statement, by owner ruling 2026-12-04 (card: *Conditional theorem, keep attacking*). The premise that each lepton component stays null-homologous on the aether is a named hypothesis (Lean class SeparatingEssentialGenerationBridge, no instance), not derived. The counting itself is proved. Bean qou-x4qm.",
    },
  ],
});
