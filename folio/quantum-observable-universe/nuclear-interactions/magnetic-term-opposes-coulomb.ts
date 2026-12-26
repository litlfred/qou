import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:magnetic-term-opposes-coulomb",
  title: "For three quarks in one spatial state the magnetic and the Coulomb change from proton to neutron have opposite signs",
  lean: { ref: "qou:QOU.Nuclear.NucleonEMMagneticSign.magnetic_opposes_coulomb" },
  proofs: ["prf:magnetic-term-opposes-coulomb"],
  uses: ["prop:nucleon-charge-sums-sector"],
  tags: ["nucleon", "coulomb", "magnetic-moment", "mass-split"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free: `NucleonEMMagneticSign.coulomb_change`, `magnetic_change`, `magnetic_opposes_coulomb`; the values at the quark charges are `sm_factors`. The two energy forms and the spin values are premises of the model, not derived." },
  ],
});
