import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hypercharge-fermat-cubic",
  title: "Proof that the gauge anomalies give Fermat's cubic",
  lean: { ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic" },
  uses: ["prop:hypercharge-fermat-cubic"],
});
