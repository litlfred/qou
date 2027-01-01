import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quark-charge-pairs-isobaric-line",
  title: "The Coulomb sum over quark charges is quadratic in the isospin projection",
  lean: { ref: "qou:QOU.Nuclear.CoulombIsospinChannel.chargePairs_imme" },
  proofs: ["prf:quark-charge-pairs-isobaric-line"],
  uses: ["prop:nucleon-charge-sums-sector"],
  tags: ["coulomb", "isospin", "isobaric-multiplet", "quark-charge"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, Coulomb and isospin cluster). Lean, sorry-free, in `CoulombIsospinChannel`: `quark_pairSum_split`, `pairSum_of_idem`, `proton_internal`, `neutron_internal` (a, as sums over ordered pairs), `chargePairs_imme` (b), `rank_one_multiplet_sum`, `rank_two_multiplet_sum` (c), `emB_eq`, `emA_eq`, `emEnergy_mirror`, `em_rank_zero` (the reading). The assembly of (a) from the four statements is on paper only. `CoulombRingLedger.reading_ledger` gives the same coefficients when the mass is a product with one factor per pair of protons and the energy is any map that turns products into sums. `CoulombPairCountRho` has the combination of four masses that isolates c." },
  ],
});
