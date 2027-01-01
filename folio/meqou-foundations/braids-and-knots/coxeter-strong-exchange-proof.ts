import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coxeter-strong-exchange",
  of: "prop:coxeter-strong-exchange",
  title: "Proof of the strong exchange property",
  uses: ["prop:coxeter-strong-exchange"],
  cites: ["bjorner-brenti2005", "humphreys1990"],
  lean: { ref: "qou:QOU.Machinery.CoxeterParabolic.strong_exchange" },
});
