import { remark } from "../../schema/builders";

export default remark({
  label: "rem:su3-colour-commutant-and-cp-framing-arithmetic",
  title: "Commutant count, the $N = 3$ Markov parameter, and the framing dichotomy",
  lean: {
    ref: "qou:QOU.EightfoldWay.Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.single_t29_bar_asymmetric_vs_balanced_3x3_singlet_cp_even",
  },
  uses: ["thm:garside-amphichirality-and-strong-cp-vanishing", "prop:k4-transported-colour-braid-no-go"],
  tags: ["eightfold-way", "colour", "strong-cp", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers Su3ColourK0K4LevelThreeChannelAndStrongCpFraming (Sections 1–3, arithmetic parts). The commutant statement is a decide fact on small integers. Named classes ColorSectorCPEvenPremise and StrongCpSmallnessResidualPremise have no instance. No claim that the physical θ̄ vanishes. Sorry-free; strict ordered commutative ring with q·q⁻¹ = 1, 1 < q." },
  ],
});
