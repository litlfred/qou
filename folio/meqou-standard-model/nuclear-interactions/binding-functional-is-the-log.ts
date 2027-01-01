import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-functional-is-the-log",
  proofs: ["prf:binding-functional-is-the-log"],
  title:
    "Only the logarithmic binding functional is extensive; the linear rival fails by $-\\alpha(1-x)(1-y)$ and carries a ceiling",
  lean: {
    ref: "qou:QOU.QBeta.InterfaceScalar.binding_functional_is_the_log_package",
    validation: "not_checked",
  },
  uses: ["prop:markov-stabilisation-needs-a-fresh-generator", "meqou-geometry-and-mass:def:mass-identity", "prop:cauchy-log-uniqueness"],
  tags: ["binding-functional", "extensivity", "markov-trace", "deuteron"],
});
