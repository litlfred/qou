import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-word-sector-trace",
  of: "prop:nucleon-word-sector-trace",
  title: "Proof: The trace of the nucleon word on each nucleon sector is $3 - (q - q^{-1})^4\\,[3]_q$",
  uses: ["prop:nucleon-word-sector-trace"],
  lean: { ref: "qou:QOU.Nuclear.NucleonSectorCount.three_sub_trace" },
});
