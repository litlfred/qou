import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-bidoublet-vacuum",
  title: "Higgs bidoublet vacuum $X_H = A^{(H)} \\otimes A^{(H)*}$",
  tags: ["categorical-higgs", "bidoublet", "custodial", "vacuum", "rigid-monoidal"],
  defines: ["higgs-bidoublet-vacuum"],
  lean: { ref: "qou:QOU.Gravity.HiggsBidoublet.bidoubletVacuum", validation: "not_checked" },
  uses: ["prop:higgs-vacuum-residual-idempotent", "conj:g-action-on-aether"],
});
