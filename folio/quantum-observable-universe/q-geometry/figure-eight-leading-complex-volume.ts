import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-leading-complex-volume",
  title:
    "The leading Neumann–Zagier form of the deformed $4_1$ complex volume: even, with $\\operatorname{Im}$ a harmonic quadratic form vanishing on the diagonals",
  tags: [
    "complex-volume",
    "neumann-zagier",
    "figure-eight",
    "cusp-modulus",
    "deformed-volume",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightComplexVolume.leading_complex_volume",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-kashaev-habiro-reading"],
  cites: ["neumann-zagier1985", "murakami2006", "murakami2004", "murakami-murakami2001"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "The identification of tau from the A-polynomial is not formalised (moved from prose)." },
  ],
});
