import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kashaev-standard-part",
  title: "The volume conjecture at infinite indices",
  tags: ["surreal-numbers", "kashaev", "volume-conjecture", "hyperbolic-volume", "standard-part", "asymptotics"],
  uses: ["meqou-standard-model:conj:kashaev-volume-conjecture", "meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture", "prop:surreal-limit-transfer"],
  cites: ["kashaev1997", "murakami-murakami2001"],
  lean: { ref: "qou:QOU.Knot.FigureEightVolume.kashaev_infinite_index" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-28",
      body: "Replaces the former conj:kashaev-surreal, whose premise (the coloured Jones polynomial J_K(q, n) is polynomial in n, so that it can be evaluated at n = omega) contradicts part 3. Lean: QOU.Transcendental.BraidKnotOctonion.KashaevInfiniteIndex (all parts), MathlibExt.HyperrealInfiniteIndex (part 1), MathlibExt.HyperrealSingleIndex (part 2), MathlibExt.SuperpolynomialOfLogRate (part 3). Literature: part 1 is Robinson's nonstandard characterisation of limits (Robinson 1966); the volume conjecture for 4_1 is in Andersen-Hansen 2006.",
    },
  ],
});
