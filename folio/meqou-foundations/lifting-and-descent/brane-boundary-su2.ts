import { example } from "../../schema/builders";

export default example({
  interprets: "def:brane-boundary",
  label: "ex:brane-boundary-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.boundary_every_item" },
  title: "Brane boundary for $\\mathrm{SU}(2)$",
  tags: ["su2", "brane-boundary", "subobjects"],
  uses: ["def:brane-boundary", "ex:recursive-brane-tower-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxx. Lean: BraidKnotOctonion/SL2BraneBoundary.lean, over every non-zero commutative ring, with MathlibExt/SplitKernelGraphs.lean for the graphs." },
  ],
});
