import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutron-excess-raises-q-sensitivity",
  title: "Neutron excess raises the sensitivity of the asymmetry energy to q",
  lean: { ref: "qou:QOU.EightfoldWay.rprocess_qbeta_and_s2n_neutron_excess_q_sensitivity" },
  proofs: ["prf:neutron-excess-raises-q-sensitivity"],
  uses: ["prop:beta-stability", "prop:coulomb-asymmetry-factors-not-hook-products"],
  tags: ["nuclear", "beta-decay", "separation-energy", "q-dependence"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 2 of LightNucleusChargeRadiusShapeAndRProcessIsotopeSensitivity (qou-ihtw; the isotope remark is qou-fu7d, elemental_kernel_vs_isotopic_hyperfine_discriminator_and_non_transfer). In Lean the two derivatives are given as closed expressions; the narrative proof differentiates. Lean compares only the numerators for two isotopes; the step with different A is in the narrative proof. Items 2 and 3 need an ordered ring. Sorry-free." },
  ],
});
