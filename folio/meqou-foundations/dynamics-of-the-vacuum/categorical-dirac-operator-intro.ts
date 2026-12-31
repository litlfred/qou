import { prose } from "../../schema/builders";

export default prose({
  label: "sec:categorical-dirac-operator-intro",
  cites: [
    "chakraborty-pal2003",
    "dabrowski-landi-sitarz-vansuijlekom-varilly2005",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21969 (QOU.StandardModel.OpenFTableBridgesAlgebraicClosureAndObstructions; " +
        "witness open-ftable-bridges-algebraic-closure-and-obstructions.witness.json): exact 16D " +
        "cleared Clifford algebra Cl(W_4, 4G) over any [CommRing R] upgrading the 12,560-walk L <= 7 " +
        "scan to a conceptual 15-orbit S_5 x Z_2 x C_L proof (57.5x dominance over the L = 8 flip " +
        "+75/256), plus algebraic transfers/obstructions across F41, F42, F44, F45, F33, F38, F49 " +
        "(kept strictly particle-free in Vol 1 prose).",
    },
  ],
});
