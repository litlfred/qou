import { example } from "../../schema/builders";

export default example({
  interprets: "prop:descent-eigenspaces",
  label: "ex:descent-eigenspaces-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.eigenspaces_every_item" },
  title: "Descent eigenspaces for $\\mathrm{SU}(2)$",
  tags: ["su2", "descent", "eigenspaces", "involution"],
  uses: ["prop:descent-eigenspaces", "ex:descent-involution-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxh. Lean: MathlibExt/TangentDerivations.lean (every commutative Hopf algebra over every commutative ring) and BraidKnotOctonion/SL2CoordinateDerivations.lean, SL2TangentForms.lean, SL2TangentDescent.lean (the coordinate ring of SL_2 over every commutative ring; over the complex numbers it is the coordinate ring of SU(2)). The spin-one representation is the space of binary quadratic forms." },
  ],
});
