import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:coloured-jones-connected-sum-volume",
  title: "Coloured Jones polynomials and the volume conjecture for connected sums of figure-eight knots",
  tags: ["volume-conjecture", "kashaev", "coloured-jones", "connected-sum", "hyperbolic-volume"],
  lean: {
    ref: "qou:QOU.LinkCarrier.KashaevJones.connectedSum_figureEight",
    validation: "leanok",
  },
  uses: [
    "conj:kashaev-volume-conjecture",
    "thm:volume-conjecture-figure-eight-borromean",
    "prop:connected-sum-multiplicativity",
    "prop:closed-braid-connected-sum",
  ],
  cites: ["murakami-murakami2001"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: `QOU.LinkCarrier.KashaevJones.connectedSum_figureEight` proves both parts for links in $\\mathbb{R}^3$ with no citation and no hypothesis on the links. Part 1 is `colouredJonesR3_connectedSum` (every commutative ring, every unit), part 2 uses `volume_conjecture_figureEightBraid`; the connected sums exist by `exists_connectedPower`. The remark that a composite knot is not hyperbolic is classical and is not part of the Lean statement.",
    },
    {
      kind: "note",
      date: "2026-12-28",
      body: "The preprint arXiv 2611.09063 (November 2026) states that the limit does not exist for some cables of $4_1 \\# 4_1$, so that the version of the conjecture for all knots, with the simplicial volume, is false. It has not been checked here and is not used.",
    },
  ],
});
