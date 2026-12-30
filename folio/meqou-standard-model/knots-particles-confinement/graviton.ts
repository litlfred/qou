import { definition } from "../../schema/builders";

export default definition({
  label: "def:graviton",
  title: "Graviton (conjectural)",
  tags: ["graviton", "conjecture", "idempotent", "open-problem"],
  defines: ["graviton"],
  lean: { ref: "qou:QOU.StandardModel.Particles.IsGraviton", validation: "not_checked" },
  uses: ["prop:higgs-vacuum-residual-idempotent", "rem:higgs-vacuum-residual-graviton"],
});
