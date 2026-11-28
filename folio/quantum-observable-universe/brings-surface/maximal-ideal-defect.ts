import { definition } from "../../schema/builders";

export default definition({
  label: "def:maximal-ideal-defect",
  defines: ["maximal-ideal-defect"],
  title: "Maximal ideal at the unit coordinate",
  lean: { ref: "qou:QOU.Core.AlgebraicSubstrate.MaximalIdealDefect",
    validation: "not_checked",
  },
  uses: ["def:levi-form-defect"],
  tags: ["maximal-ideal", "unit-coordinate", "defect", "singularity"],
});
