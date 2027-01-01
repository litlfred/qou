import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:coloured-jones-connected-sum-volume",
  title: "Coloured Jones polynomials and the volume conjecture for connected sums",
  tags: ["volume-conjecture", "kashaev", "coloured-jones", "connected-sum", "hyperbolic-volume"],
  lean: {
    ref: "qou:QOU.LinkCarrier.KashaevJones.volume_conjecture_connectedSums",
    validation: "leanok",
  },
  uses: [
    "conj:kashaev-volume-conjecture",
    "meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture",
    "meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero",
    "thm:volume-conjecture-five-two",
    "thm:coloured-jones-five-two-braid",
    "prop:connected-sum-multiplicativity",
    "prop:closed-braid-connected-sum",
  ],
  cites: ["murakami-murakami2001"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: `QOU.LinkCarrier.KashaevJones.volume_conjecture_connectedSums` proves both parts for links in $\\mathbb{R}^3$ with no citation. Part 1 is `colouredJonesR3_connectedSum` (every commutative ring, every unit), the existence of connected sums is `exists_connectedSum`, and the limit is by induction on `VolumeSum`. The remark that a composite knot is not hyperbolic is classical and is not part of the Lean statement.",
    },
    {
      kind: "note",
      date: "2026-12-28",
      body: "The preprint arXiv 2611.09063 (November 2026) states that the limit does not exist for some cables of $4_1 \\# 4_1$, so that the version of the conjecture for all knots, with the simplicial volume, is false. It has not been checked here and is not used.",
    },
  ],
});
