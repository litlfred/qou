import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-generations-even-ladder",
  lean: { ref: "qou:QOU.BringsSurface.EvenLadderEssentialCurves.three_generations_even_ladder" },
  title: "Three generations on the even lepton ladder, conditional on null-homologous components",
  tags: ["leptons", "generations", "s5", "torus-link", "conditional", "key-result"],
  uses: [
    "meqou-foundations:def:brings-surface",
    "meqou-geometry-and-mass:prop:s5-equivariant-torus-knots",
    "def:standard-model",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Named premise (owner tap 2026-12-26 16:26:15Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3ZNonocJNDc5tRp4yyLsa7, \"Yes, name it; audit-note PR\"): colour acts on the lepton components through their weak labels. Given that, every S3 x S2-equivariant map from the Lambda^2 V channel (colour trivial, weak swap -1) to H_1(Sigma_4) ~ 2(W (x) sgn) is zero, so the components are null-homologous and k <= 3, with no Seifert-surface premise. Colour data alone cannot supply it (ColourWeightToH1NoGo, PR 19871). Audit docs/audits/2026-12-26-generations-weak-label-premise.md. No change to the statement.",
    },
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
