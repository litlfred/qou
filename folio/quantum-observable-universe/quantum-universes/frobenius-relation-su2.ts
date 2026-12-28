import { example } from "../../schema/builders";

export default example({
  interprets: "prop:frobenius-relation",
  label: "ex:frobenius-relation-su2",
  lean: { ref: "qou:QOU.BraidKnot.SU2PeterWeyl.frobenius_relation_every_item" },
  title: "The Frobenius relation in $\\mathrm{SU}(2)$",
  tags: ["su2", "frobenius"],
  uses: ["ex:quantum-universe-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxi. Lean: QOU/Transcendental/BraidKnotOctonion/FrobeniusRelationSU2.lean, with the Haar integral on the unit quaternions; the algebra (MathlibExt/DiagonalComultiplication.lean) holds for every commutative algebra with a linear functional. The page now gives the normalisation for a finite group." },
  ],
});
