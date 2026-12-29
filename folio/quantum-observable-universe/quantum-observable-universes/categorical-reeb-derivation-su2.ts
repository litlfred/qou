import { example } from "../../schema/builders";

export default example({
  interprets: "def:categorical-reeb-derivation",
  label: "ex:categorical-reeb-derivation-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.contact_every_item" },
  title: "Hopf-fibration Reeb derivation on $\\mathcal{O}(\\mathrm{SU}(2))$",
  uses: ["def:categorical-reeb-derivation", "ex:quantum-universe-su2"],
  tags: ["su2", "reeb", "derivation", "contact-geometry"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxw. Lean: BraidKnotOctonion/SL2ContactForm.lean, over every commutative ring, with the exterior derivative of MathlibExt/AlgebraicDeRham.lean." },
  ],
});
