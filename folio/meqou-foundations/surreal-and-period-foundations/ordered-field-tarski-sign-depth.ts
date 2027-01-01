import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ordered-field-tarski-sign-depth",
  renamedFrom: ["prop:tarski-sign-decision-depth"],
  title: "Finite-birthday sign decision depth for algebraic roots in an ordered field",
  lean: {
    ref: "qou:QOU.Core.TarskiSign.tarski_sign_decision_depth",
    validation: "leanok",
  },
  proofs: ["prf:ordered-field-tarski-sign-depth"],
  uses: ["def:surreal-birthday-grading", "def:braid-hecke-sign-sequence"],
  cites: ["conway1976", "gonshor1986", "kashaev1997", "murakami-murakami2001"],
  tags: ["surreal-numbers", "sign-sequence", "gonshor", "birthday", "constructive", "real-algebraic"],
});
