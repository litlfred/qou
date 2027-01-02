import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-pochhammer-dilogarithm-error",
  renamedFrom: ["prf:dilogarithm-limit-error"],
  of: "thm:q-pochhammer-dilogarithm-error",
  title: "Proof of the explicit dilogarithm limit error",
  uses: ["thm:q-pochhammer-dilogarithm-error"],
  lean: { ref: "qou:QOU.Archimedean.dilogarithm_limit_error" },
});
