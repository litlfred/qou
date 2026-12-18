import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pion-half-figure-eight",
  title:
    "The braid $(\\sigma_1\\sigma_2)^2\\sigma_2\\sigma_1$ and $\\sigma_1\\sigma_2^{-1}$ act by the same matrix on $V_{(2,1)}$",
  lean: { ref: "qou:QOU.BraidsAndKnots.pion_half_figure_eight" },
  uses: ["prop:figure-eight-reeb-rotation"],
  cites: [
    "wenzl1988c",
    "jones1987",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4). The statement now asserts the matrix equality rho(beta_6) = rho(sigma_1 sigma_2^{-1}) on V_(2,1), with the common characteristic polynomial and the equality of squares as consequences; all are proved by the new lean.ref QOU.BraidsAndKnots.pion_half_figure_eight (was pion_half_figure_eight_traces, which proved only equal trace and determinant). The new theorem is ring-first: CommRing R with unit witnesses q * qi = 1 and (q^2 + 1) * t = 1, explicit seminormal matrices pionS1R / pionS2R / pionS2invR, every entry by linear_combination. It proves the braid relation, sigma_2 sigma_2^{-1} = 1, (sigma_1 sigma_2)^3 = 1, the matrix equality, the equality of squares, trace -(h^2+1) and determinant 1. Axioms: propext, Classical.choice, Quot.sound. The vacuous decls figure_eight_is_square_of_half, pion_det_one, half_41_det_one were removed from the .lean (no consumers). The real-q phase analysis and the meson note moved to rem:pion-half-figure-eight-phases.",
    },
  ],
  tags: [
    "pion",
    "figure-eight",
    "half-rotation",
    "reeb-flow",
    "eigenvalue-phase",
    "lepton-meson-bridge",
  ],
});
