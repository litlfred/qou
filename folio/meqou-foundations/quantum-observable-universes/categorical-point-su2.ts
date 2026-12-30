import { example } from "../../schema/builders";

export default example({
  interprets: "def:categorical-point",
  label: "ex:categorical-point-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.identity_every_item" },
  title: "Categorical points and germs on $\\mathcal{O}(\\mathrm{SU}(2))$",
  uses: ["def:categorical-point", "ex:quantum-universe-su2"],
  tags: ["su2", "point", "categorical"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxw. Lean: BraidKnotOctonion/SL2IdentityCotangent.lean, over every commutative ring." },
  ],
});
