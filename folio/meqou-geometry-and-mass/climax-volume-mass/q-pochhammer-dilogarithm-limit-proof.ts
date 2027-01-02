import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-pochhammer-dilogarithm-limit",
  renamedFrom: ["prf:dilogarithm-archimedean-limit"],
  of: "thm:q-pochhammer-dilogarithm-limit",
  title: "Proof of the dilogarithm limit",
  uses: ["thm:q-pochhammer-dilogarithm-limit"],
  lean: { ref: "qou:QOU.Archimedean.dilogarithm_limit" },
});
