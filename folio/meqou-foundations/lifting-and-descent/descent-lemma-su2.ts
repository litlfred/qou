import { example } from "../../schema/builders";

export default example({
  interprets: "lem:descent",
  label: "ex:descent-lemma-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.descent_every_item" },
  title: "Descent lemma for $\\mathrm{SU}(2)$",
  tags: ["su2", "descent", "surjectivity"],
  uses: ["lem:descent", "ex:recursive-brane-tower-su2", "ex:descent-involution-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxh. Lean: MathlibExt/TangentDerivations.lean (every commutative Hopf algebra over every commutative ring) and BraidKnotOctonion/SL2CoordinateDerivations.lean, SL2TangentForms.lean, SL2TangentDescent.lean (the coordinate ring of SL_2 over every commutative ring; over the complex numbers it is the coordinate ring of SU(2)). The same theorem as for the descent projection." },
  ],
});
