import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-reeb-rotation",
  title:
    "The figure-eight knot operator acts unitarily on $V_{(2,1)}$",
  lean: { ref: "qou:QOU.BraidsAndKnots.figure_eight_unit_modulus_on_golden_window" },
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
      date: "2026-11-29",
      body:
        "The Lean declaration figure_eight_unit_modulus_on_golden_window proves that for " +
        "$\\varphi^{-1} < q < \\varphi$ every root of $\\lambda^2 - t\\lambda + 1$ with $t$ the " +
        "closed-form Laurent trace of $M_{4_1}$ has modulus $1$; that this Laurent polynomial is " +
        "the trace of the seminormal matrix of $(\\sigma_1\\sigma_2^{-1})^2$ on $V_{(2,1)}$, and " +
        "the real non-unit eigenvalues outside the window, are not formalised.",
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
