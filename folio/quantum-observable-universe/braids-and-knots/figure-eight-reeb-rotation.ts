import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-reeb-rotation",
  title:
    "The figure-eight knot operator acts unitarily on $V_{(2,1)}$",
  lean: { ref: "qou:QOU.BraidsAndKnots.figureEightOp_eigenvalue_unit_modulus" },
  uses: [
    "prop:hoefsmit-binding-amplitude",
    "def:categorical-q-reeb-flow",
  ],
  cites: [
    "jones1987",
    "wenzl1988c",
    "kashaev1997",
  ],
  tags: [
    "figure-eight",
    "4_1",
    "reeb-flow",
    "unitary",
    "knot-operator",
    "volume-conjecture",
    "lepton-channel-rotation",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-07",
      body:
        "The Lean module builds Hoefsmit's seminormal matrices for $\\sigma_1, \\sigma_2$ on $V_{(2,1)}$, " +
        "proves the braid and Hecke relations, $\\det M_{4_1} = 1$ and $\\mathrm{tr}\\,M_{4_1} = q^4 - 2q^2 + 1 - 2q^{-2} + q^{-4}$, " +
        "and concludes that every eigenvalue of $M_{4_1}$ has modulus $1$ on $\\varphi^{-1} < q < \\varphi$ " +
        "(figureEightOp_eigenvalue_unit_modulus). The real non-unit eigenvalues outside the window are proved in the narrative only.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`braids-and-knots/figure-eight-reeb-rotation.lean` uses " +
        "`Complex.*`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
