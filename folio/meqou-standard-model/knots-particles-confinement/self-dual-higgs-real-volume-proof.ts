import { proof } from "../../schema/builders";

export default proof({
  label: "prf:self-dual-higgs-real-volume",
  title: "Proof that the Higgs mass mechanism ($4_1$) has a real complex volume",
  of: "prop:self-dual-higgs-real-volume",
  uses: ["prop:self-dual-higgs-real-volume", "meqou-geometry-and-mass:thm:figure-eight-complement", "meqou-geometry-and-mass:prop:shape-field-is-invariant-trace-field", "meqou-geometry-and-mass:prop:figure-eight-cs-vanishing", "meqou-geometry-and-mass:prop:hyperbolic-cs-orientation-sign"],
  cites: [
    "masbaum2003",
    "neumann-reid",
  ],
  lean: {
    ref: "qou:QOU.Knot.SelfDuality.cs_mod_period_zero_or_half",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Item 2 now follows from prop:figure-eight-chern-simons-zero, proved in Lean (`QOU.HyperbolicVolume.Neumann.figureEight_chernSimons`). The citations of Mostow, Prasad, Neumann–Zagier and Neumann for it are gone. The lean ref is the separate statement on what the symmetry gives." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: title \"Proof that the self-dual Higgs ($4_1$) has a real complex volume\"." },
    { kind: "note", date: "2026-12-14", body: "The cited inputs (mirror formula, Neumann-Reid; until 2026-12-27 also Mostow-Prasad, the CS sign change and Neumann CS(4_1)=0) are not formalised (moved from prose)." },
  ],
  citedSteps: [
    { cite: "murakami-murakami2001" },
    { cite: "mostow1968" },
    { cite: "prasad1973" },
    { cite: "neumann-zagier1985" },
    { cite: "neumann2004" },
    { cite: "neumann-reid", locator: "§3.2, Prop. 3.4" },
  ],
});
