import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-charge-sums-sector",
  title: "The squared charges and the pair charges of a nucleon depend only on its sector",
  lean: { ref: "qou:QOU.Nuclear.NucleonChargeSumsSectorOnly.sumSq_eq" },
  proofs: ["prf:nucleon-charge-sums-sector"],
  uses: ["def:down-quark", "def:up-quark"],
  tags: ["nucleon", "electric-charge", "coulomb"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free: `NucleonChargeSumsSectorOnly.sumSq_eq`, `pairSum_eq`, `proton_values`, `neutron_values`. The remark on opposite charges is `NucleonChargeTerms.mirror_charges` and `mirror_even_energy_cancels`." },
  ],
});
