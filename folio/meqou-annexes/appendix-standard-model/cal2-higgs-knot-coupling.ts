import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-empirics:rem:epistemic-status-of-calibrations",
  label: "rem:cal2-higgs-knot-coupling",
  title: "The muon-ratio aether proxy as a mass-mechanism volume coupling",
  tags: ["appendix", "standard-model", "higgs", "calibration", "mass"],
  uses: ["meqou-empirics:rem:epistemic-status-of-calibrations", "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: title \"The muon-ratio aether proxy as a Higgs-knot volume coupling\"; \"assigns the figure-eight knot $4_1$ to the Higgs field, the mass mechanism through which $\\mathrm{Cal}_q$ enters; the Higgs boson is the torus link $T(2,8)$ of [the electroweak triplet](#ident:electroweak-higgs-torus-link-triplet).\"; \"dressed by the *Higgs knot's* hyperbolic volume\"; \"evaluates the volume of the Higgs knot\"\"." },
    {
      kind: "note",
      date: "2026-08-01",
      body:
        "Bean qou-u9lt (tau-knot discussion review, " +
        "docs/audits/2026-08-01-tau-knot-discussion-review.md). Purely " +
        "interpretive: links the canonical table identity (4_1 = Higgs) " +
        "to the CAL-2 anchor formula. No new mathematical claim.",
    },
  ],
});
