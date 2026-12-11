import { definition } from "../../schema/builders";

export default definition({
  label: "def:habiro-ring",
  defines: ["habiro-ring"],
  title: "Habiro ring $\\widehat{\\mathbb{Z}[q]}$",
  lean: { ref: "qou:QOU.MassTheory.MarkovTracePoleStructure.habiroRing",
    validation: "not_checked",
  },
  uses: ["def:algebraic-quantum-volume"],
});
