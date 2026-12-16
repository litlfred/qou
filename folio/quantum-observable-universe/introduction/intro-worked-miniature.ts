import { prose } from "../../schema/builders";

// Promoted to top-level Section 0.4 (sec:introduction-worked-miniature) and
// upgraded from the 2-crossing Hopf calibration braid to the 4-crossing
// positive Solomon link T(2,4) (\beta = \sigma_1^4 \in B_2, W^\pm boson /
// \mu^- via negative Markov stabilisation \sigma_1^4 \sigma_2^{-1} \in B_3)
// with side-by-side open braid -> closed link caps/cups diagram (owner
// decision 2026-12-16; original miniature bean qou-vayp, 2026-12-04).
export default prose({
  label: "prose:intro-worked-miniature",
  title: "A worked miniature: the Solomon link from braid word to number",
  tags: ["introduction", "plain-voice", "worked-example", "solomon-link", "markov-trace"],
  uses: [
    "thm:jones-markov-trace",
  ],
  lean: {
    ref: "qou:QOU.QBeta.SolomonLinkWorkedMiniature.cleared_trace_sigma_fourth_conventionD",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Promoted to Section 0.4 (`sec:introduction-worked-miniature`) and upgraded from the 2-crossing Hopf link " +
        "(which sits inside the CAL-1/CAL-3 calibration sector) to the 4-crossing positive Solomon link $T(2,4)$ " +
        "($\\beta = \\sigma_1^4 \\in B_2$, $W^\\pm$ boson on two strands and $\\mu^-$ under $\\sigma_1^4\\sigma_2^{-1} \\in B_3$). " +
        "The side-by-side figure is generated directly from the braid word by " +
        "`python3 scripts/braid-word-tikz.py 2 \"1 1 1 1\" --open-and-closed`; re-run it rather than editing the TikZ by hand. " +
        "All algebraic steps are Stage-T2 ring-checked over `[CommRing R]` in " +
        "`QOU/QBeta/SolomonLinkWorkedMiniature.lean` (`sigma_fourth_hecke_normal_form`, " +
        "`cleared_trace_sigma_fourth_conventionD`, `cleared_jones_solomon_link_conventionD`).",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/intro-worked-miniature-0.svg", blockIndex: 0, hash: "18e6f8ca6529" },
  ],
});
