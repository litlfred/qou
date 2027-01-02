import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-kashaev-habiro-reading",
  title:
    "The figure-eight Kashaev invariant is the value at $\\zeta_N$ of one Habiro element, and $\\langle 4_1 \\rangle_N \\ge 1$",
  tags: [
    "kashaev",
    "habiro",
    "volume-conjecture",
    "figure-eight",
    "root-of-unity",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.kashaev_eq_sum",
    validation: "leanok",
  },
  uses: ["def:habiro-ring", "thm:coloured-jones-twist-knots", "thm:borromean-n-dim-jones"],
  cites: ["kashaev1997", "murakami-murakami2001"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"that identification is cited, not formalised.\"" },
  ],
});
