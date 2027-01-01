import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ordered-field-tarski-sign-depth",
  title: "Finite-birthday sign decision depth for algebraic roots in an ordered field",
  lean: {
    ref: "qou:QOU.Core.TarskiSign.tarski_sign_decision_depth",
    validation: "leanok",
  },
  uses: ["def:surreal-birthday-grading", "def:braid-hecke-sign-sequence"],
  cites: ["conway1976", "gonshor1986", "kashaev1997", "murakami-murakami2001"],
  tags: ["surreal-numbers", "sign-sequence", "gonshor", "birthday", "constructive", "real-algebraic"],
});
