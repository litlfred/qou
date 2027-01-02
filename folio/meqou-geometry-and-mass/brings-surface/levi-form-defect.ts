import { definition } from "../../schema/builders";

export default definition({
  label: "def:levi-form-defect",
  defines: ["levi-form-defect"],
  title: "Matter as Frobenius failure via the Levi form",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.LeviFormDefect",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:frobenius-hopf-aether"],
  tags: ["levi-form", "frobenius-failure", "matter", "defect"],
});
