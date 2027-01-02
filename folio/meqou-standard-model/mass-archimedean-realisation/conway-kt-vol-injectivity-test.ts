import { remark } from "../../schema/builders";

export default remark({
  label: "rem:conway-kt-vol-injectivity-test",
  title:
    "Conway--Kinoshita--Terasaka mutant pair: a volume-injectivity check for the depth correspondence",
  interprets: "meqou-annexes:rem:transcendental-accounting",
  uses: [
    "meqou-annexes:rem:transcendental-accounting",
    "prop:knot-indexed-convolution-grid",
  ],
  cites: ["thurston1978", "dimofte-gaiotto-gukov2013", "livingston-moore-knotinfo"],
  tags: [
    "mutant-pair",
    "conway-knot",
    "kinoshita-terasaka",
    "vol-injectivity",
    "ruberman-theorem",
    "sanity-check",
    "graded-mikusinski",
  ],
  authorNotes: [
    {
      kind: "status",
      body: "The volumes above are quoted from SnapPy 3.3.2 (Conway:\n$11.31951569027316\\ldots$, KT: $11.31951569027316\\ldots$). High-\nprecision computation at 50 dps would require porting SnapPy's\nhyperbolic-structure routines to mpmath; deferred. The 14-digit\nagreement here is already at machine precision and confirms\nRuberman's theorem.",
    },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Restated by owner card 2026-12-31, option \"A All colours (Recommended)\": the statement is equal coloured Jones polynomials for every colour, conditional on the volume conjecture; 5_1 and 10_132 are the reason one colour is not enough. The earlier text said no non-mutant Jones-coincident pair was known in the Bring-embeddable class; 5_1 / 10_132 and 8_8 / 10_129 are such pairs (Jones polynomials recomputed by a Kauffman-bracket state sum on SnapPy 3.3.2 PD codes, volumes from SnapPy; census in docs/audits/2026-12-31-jones-coincident-volume-pairs.md).",
    },
  ],
});
