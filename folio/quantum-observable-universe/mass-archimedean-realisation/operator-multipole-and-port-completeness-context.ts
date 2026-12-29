import { remark } from "../../schema/builders";

export default remark({
  label: "rem:operator-multipole-and-port-completeness-context",
  title:
    "Exhaustion of effective operators, $S_d$-Haar three-port saturation, and absence of unmodeled terms",
  interprets: "thm:operator-multipole-and-port-completeness",
  lean: {
    ref: "qou:QOU.Nuclear.S3HaarUniformThreePortPlacement.card_mul_occupancy_haarThreePortWeight_factorial",
    validation: "leanok",
  },
  uses: ["thm:operator-multipole-and-port-completeness"],
  cites: ["humphreys1990", "macdonald1995", "stanley2011-ec1", "wigner1937"],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py",
    witness:
      "computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "mass-theory",
    "operator-completeness",
    "port-cap",
    "haar-averaging",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Backs the Wave-8 (`w8a3`) synthesis connecting `QOU/Core/OperatorAndMultipoleCompleteness.lean` and `QOU/Nuclear/S3HaarUniformThreePortPlacement.lean` (`haarThreePortWeight`, `card_mul_occupancy_haarThreePortWeight_factorial`, `haarSeed_symmetricSaturatedStrandPlacement`) with 85-dps exact cross-checks in `computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json` (`max_residual_below_1e_85 = true`, `det(H_4) = -16`, exact integer `d * occ_i = min(3, d) * d!` across `d = 1..6`).",
    },
  ],
});
