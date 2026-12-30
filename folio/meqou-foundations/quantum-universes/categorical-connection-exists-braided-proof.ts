import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-connection-exists-braided",
  title: "Proof of existence and universality of the universal first-order calculus",
  lean: { ref: "qou:QOU.CategoricalConnection.UniversalCalculus.universal_calculus_every_item" },
  uses: ["prop:categorical-connection-exists-braided", "def:categorical-connection"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Explains the Lean proof QOU.CategoricalConnection.UniversalCalculus.universal_calculus (isDerivation_d, ι_retraction, unit_comp_eq_zero, lift, exists_universal, d_eq_zero_iff) in categorical-connection-exists-braided.lean." },
  ],
});
