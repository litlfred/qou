import { proof } from "../../schema/builders";

export default proof({
  label: "prf:levi-grading-fermat-cubic",
  renamedFrom: ["prf:hypercharge-fermat-cubic"],
  of: "prop:levi-grading-fermat-cubic",
  title: "Proof: rational cubic balance on a $(3, 2)$ split exterior module reduces to Fermat's cubic",
  lean: {
    ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic",
  },
  uses: ["prop:levi-grading-fermat-cubic"],
});
