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
      kind: "status",
      date: "2026-12-25",
      body: "Owner card 2026-12-25 18:04Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMAftGM2L4nYqUsha91ZCFaB, \"Caveat + flag old odd-ladder block\"): the S5 order agreement (\"a separate observation\" in the statement) is numerical only: realising the Milnor monodromy by an automorphism of Bring's surface fails for k = 2, 3 (Lean EvenLadderMonodromyFixedPoints), so it is not a second derivation. Kept here rather than in the statement text so the block's narrative/Lean agreement review stays fresh. Owner card 18:04Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXdiCVyefxsrVNXcPBh91h7, \"Reword N5 + key results, PR\"): the N5 generation cutoff now cites this proposition and its null-homologous premise. Failed routes recorded on bean qou-xtcl.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "Conditional statement, by owner ruling 2026-12-04 (card: *Conditional theorem, keep attacking*). The premise that each lepton component stays null-homologous on the aether is a named hypothesis (Lean class SeparatingEssentialGenerationBridge, no instance), not derived. The counting itself is proved. Bean qou-x4qm.",
    },
  ],
});
