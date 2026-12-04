import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-associator-gamma-relations",
  title: "The two standard relations among values of $\\Gamma$ come from braid data",
  lean: {
    ref: "qou:QOU.MathlibExt.AssociatorGamma.reflection_iff",
    validation: "leanok",
  },
  uses: ["conj:classical-riemann-hypothesis"],
  cites: ["drinfeld1991", "enriquez2006", "enriquez2007", "deligne-mostow1986"],
  tags: ["riemann-hypothesis", "associator", "gamma-function", "transcendental-strangulation"],
});
