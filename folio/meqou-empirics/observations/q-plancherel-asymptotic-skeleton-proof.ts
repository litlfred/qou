import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-plancherel-asymptotic-skeleton",
  of: "thm:q-plancherel-asymptotic-skeleton",
  title: "Proof of the limit shape",
  uses: ["thm:q-plancherel-asymptotic-skeleton", "meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration"],
  lean: { ref: "qou:QOU.QPlancherelProcess.limit_shape" },
});
